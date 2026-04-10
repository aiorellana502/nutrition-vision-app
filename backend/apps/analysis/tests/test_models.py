import pytest
from apps.analysis.models import InferenceJob, ModelVersion, InferenceResultRaw
from apps.analysis.enums import JobStatusEnum


@pytest.mark.django_db
class TestModelVersion:
    def test_create_model_version(self):
        model = ModelVersion.objects.create(
            name='FoodNet',
            version='1.0.0',
            model_type='classification',
            is_active=True,
            is_default=True
        )
        
        assert model.name == 'FoodNet'
        assert model.is_default is True

    def test_only_one_default_per_type(self):
        ModelVersion.objects.create(
            name='FoodNet',
            version='1.0.0',
            model_type='classification',
            is_default=True
        )
        
        model2 = ModelVersion.objects.create(
            name='FoodNet',
            version='2.0.0',
            model_type='classification',
            is_default=True
        )
        
        ModelVersion.objects.get(version='1.0.0').refresh_from_db()
        assert ModelVersion.objects.get(version='1.0.0').is_default is False
        assert model2.is_default is True


@pytest.mark.django_db
class TestInferenceJob:
    def test_create_job(self, user):
        job = InferenceJob.objects.create(
            user=user,
            image_path='test/path.jpg',
            status=JobStatusEnum.PENDING
        )
        
        assert job.user == user
        assert job.status == JobStatusEnum.PENDING

    def test_mark_processing(self, user):
        job = InferenceJob.objects.create(
            user=user,
            image_path='test/path.jpg'
        )
        
        job.mark_processing()
        
        assert job.status == JobStatusEnum.PROCESSING
        assert job.started_at is not None

    def test_mark_completed(self, user):
        job = InferenceJob.objects.create(
            user=user,
            image_path='test/path.jpg'
        )
        
        job.mark_processing()
        job.mark_completed(processing_time=2.5)
        
        assert job.status == JobStatusEnum.COMPLETED
        assert job.completed_at is not None
        assert job.processing_time_seconds == 2.5

    def test_mark_failed(self, user):
        job = InferenceJob.objects.create(
            user=user,
            image_path='test/path.jpg'
        )
        
        job.mark_failed("Test error")
        
        assert job.status == JobStatusEnum.FAILED
        assert job.error_message == "Test error"
        assert job.failed_at is not None