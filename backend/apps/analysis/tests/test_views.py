import pytest
from django.urls import reverse
from rest_framework import status
from django.core.files.uploadedfile import SimpleUploadedFile
from apps.analysis.models import InferenceJob


@pytest.mark.django_db
class TestAnalysisViews:
    def test_create_analysis(self, authenticated_client):
        url = reverse('analysis:create-analysis')
        
        image = SimpleUploadedFile(
            "test_image.jpg",
            b"fake image content",
            content_type="image/jpeg"
        )
        
        data = {
            'image': image,
            'category': 'lunch',
            'meal_date': '2024-01-15',
            'meal_time': '12:30:00'
        }
        
        response = authenticated_client.post(url, data, format='multipart')
        
        assert response.status_code == status.HTTP_202_ACCEPTED
        assert 'job_id' in response.data
        assert InferenceJob.objects.filter(id=response.data['job_id']).exists()

    def test_get_analysis_status(self, authenticated_client, user):
        job = InferenceJob.objects.create(
            user=user,
            image_path='test/image.jpg',
            status='pending'
        )
        
        url = reverse('analysis:analysis-status', kwargs={'job_id': job.id})
        response = authenticated_client.get(url)
        
        assert response.status_code == status.HTTP_200_OK
        assert response.data['job_id'] == str(job.id)
        assert response.data['status'] == 'pending'