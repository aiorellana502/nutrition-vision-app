import pytest
from fastapi.testclient import TestClient
from PIL import Image
import io


@pytest.fixture
def client():
    from main import app
    return TestClient(app)


@pytest.fixture
def sample_image():
    """Create a sample RGB image for testing"""
    image = Image.new('RGB', (800, 600), color='red')
    return image


@pytest.fixture
def sample_image_bytes():
    """Create sample image as bytes"""
    image = Image.new('RGB', (800, 600), color='red')
    img_byte_arr = io.BytesIO()
    image.save(img_byte_arr, format='JPEG')
    img_byte_arr.seek(0)
    return img_byte_arr


@pytest.fixture
def mock_segment():
    return {
        'segment_id': 0,
        'bounding_box': {
            'x_min': 0.1,
            'y_min': 0.2,
            'x_max': 0.5,
            'y_max': 0.7,
            'confidence': 0.92
        },
        'mask': None,
        'area_pixels': 100000,
    }


@pytest.fixture
def mock_classification():
    return {
        'segment_id': 0,
        'food_name': 'Grilled Chicken Breast',
        'food_name_normalized': 'grilled chicken breast',
        'category': 'protein',
        'classification_confidence': 0.89,
        'top_3_predictions': [
            {'name': 'Grilled Chicken Breast', 'confidence': 0.89},
            {'name': 'Chicken Thigh', 'confidence': 0.07},
            {'name': 'Turkey Breast', 'confidence': 0.04}
        ],
        'bounding_box': {
            'x_min': 0.1,
            'y_min': 0.2,
            'x_max': 0.5,
            'y_max': 0.7,
            'confidence': 0.92
        }
    }