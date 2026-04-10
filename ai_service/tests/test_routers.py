import pytest
from fastapi import status
import io
from PIL import Image


class TestHealthRouter:
    def test_health_check(self, client):
        response = client.get("/health")
        
        assert response.status_code == status.HTTP_200_OK
        data = response.json()
        assert data['status'] == 'healthy'
        assert 'version' in data
        assert 'model_version' in data


class TestAnalysisRouter:
    def test_analyze_image_success(self, client, sample_image_bytes):
        files = {'file': ('test.jpg', sample_image_bytes, 'image/jpeg')}
        response = client.post("/api/v1/analyze", files=files)
        
        assert response.status_code == status.HTTP_200_OK
        data = response.json()
        
        assert 'detected_items' in data
        assert 'overall_confidence' in data
        assert 'image_quality_score' in data
        assert 'total_items' in data
        assert 'total_calories' in data
        assert 'model_version' in data
        assert 'processing_time_seconds' in data
        
        assert isinstance(data['detected_items'], list)
        assert data['total_items'] >= 0
        assert 0.0 <= data['overall_confidence'] <= 1.0
        assert 0.0 <= data['image_quality_score'] <= 1.0

    def test_analyze_image_invalid_format(self, client):
        # Create a text file
        text_file = io.BytesIO(b"This is not an image")
        files = {'file': ('test.txt', text_file, 'text/plain')}
        
        response = client.post("/api/v1/analyze", files=files)
        
        assert response.status_code == status.HTTP_400_BAD_REQUEST

    def test_analyze_image_no_file(self, client):
        response = client.post("/api/v1/analyze")
        
        assert response.status_code == status.HTTP_422_UNPROCESSABLE_ENTITY

    def test_analyze_image_with_detected_items(self, client, sample_image_bytes):
        files = {'file': ('test.jpg', sample_image_bytes, 'image/jpeg')}
        response = client.post("/api/v1/analyze", files=files)
        
        assert response.status_code == status.HTTP_200_OK
        data = response.json()
        
        if data['total_items'] > 0:
            item = data['detected_items'][0]
            
            assert 'food_name' in item
            assert 'portion_grams' in item
            assert 'calories' in item
            assert 'protein' in item
            assert 'carbohydrates' in item
            assert 'fat' in item
            assert 'fiber' in item
            assert 'confidence_score' in item
            
            assert item['portion_grams'] > 0
            assert item['calories'] >= 0
            assert 0.0 <= item['confidence_score'] <= 1.0