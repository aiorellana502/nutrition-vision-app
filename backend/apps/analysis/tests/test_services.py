from io import BytesIO
from unittest.mock import Mock

import pytest

from apps.analysis.ai_client import AIServiceClient
from apps.analysis.services import AnalysisService
from apps.analysis.models import InferenceJob
from apps.analysis.tasks import process_image_analysis


@pytest.mark.django_db
class TestAnalysisService:
    def test_create_job(self, user):
        job = AnalysisService.create_job(
            user=user,
            image_path='test/image.jpg',
            image_url='http://example.com/image.jpg'
        )
        
        assert job.user == user
        assert job.image_path == 'test/image.jpg'
        assert job.status == 'pending'

    def test_process_ai_result(self, user):
        job = InferenceJob.objects.create(
            user=user,
            image_path='test/image.jpg'
        )
        
        ai_result = {
            'detected_items': [
                {
                    'food_name': 'Apple',
                    'portion_grams': 150,
                    'calories': 78,
                    'protein': 0.4,
                    'carbohydrates': 21,
                    'fat': 0.3,
                    'fiber': 3.6,
                    'confidence_score': 0.95,
                    'calories_per_100g': 52,
                    'protein_per_100g': 0.3,
                    'carbohydrates_per_100g': 14,
                    'fat_per_100g': 0.2,
                    'fiber_per_100g': 2.4
                }
            ],
            'overall_confidence': 0.9,
            'image_quality_score': 0.85
        }
        
        result = AnalysisService.process_ai_result(job, ai_result)
        
        assert result.job == job
        assert len(result.detected_items) == 1
        assert result.overall_confidence == 0.9


def test_ai_client_analyze_image_uses_file_like_object(monkeypatch):
    response = Mock()
    response.json.return_value = {'detected_items': []}
    response.raise_for_status.return_value = None

    post_mock = Mock(return_value=response)
    monkeypatch.setattr('apps.analysis.ai_client.requests.post', post_mock)

    image_file = BytesIO(b'image-bytes')
    result = AIServiceClient().analyze_image(image_file, 'meal_photos/test.jpg')

    assert result == {'detected_items': []}
    _, kwargs = post_mock.call_args
    assert kwargs['files']['file'][0] == 'test.jpg'
    assert kwargs['files']['file'][1] is image_file
    assert kwargs['files']['file'][2] == 'image/jpeg'


@pytest.mark.django_db
def test_process_image_analysis_opens_file_from_storage(user, monkeypatch):
    job = InferenceJob.objects.create(
        user=user,
        image_path='meal_photos/test.jpg',
        image_url='http://example.com/meal_photos/test.jpg'
    )

    opened_files = []

    def fake_open(name, mode='rb'):
        opened_files.append((name, mode))
        return BytesIO(b'image-bytes')

    analyze_mock = Mock(return_value={'detected_items': []})
    process_mock = Mock()

    monkeypatch.setattr('apps.analysis.tasks.default_storage.open', fake_open)
    monkeypatch.setattr(
        'apps.analysis.tasks.default_storage.path',
        Mock(side_effect=AssertionError('default_storage.path should not be used')),
        raising=False,
    )
    monkeypatch.setattr('apps.analysis.tasks.AIServiceClient.analyze_image', analyze_mock)
    monkeypatch.setattr('apps.analysis.tasks.AnalysisService.process_ai_result', process_mock)

    result = process_image_analysis.apply(args=[str(job.id)])

    job.refresh_from_db()

    assert result.successful()
    assert opened_files == [('meal_photos/test.jpg', 'rb')]
    analyze_mock.assert_called_once()
    assert analyze_mock.call_args[0][1] == 'meal_photos/test.jpg'
    process_mock.assert_called_once_with(job, {'detected_items': []})
    assert job.status == 'completed'
