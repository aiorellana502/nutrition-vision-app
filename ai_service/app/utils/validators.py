from PIL import Image
from fastapi import UploadFile, HTTPException
from app.config import settings
import logging

logger = logging.getLogger(__name__)


def validate_image_file(file: UploadFile) -> bool:
    """Validate uploaded image file"""
    
    # Check file extension
    file_ext = file.filename.split('.')[-1].lower()
    if file_ext not in settings.SUPPORTED_FORMATS:
        raise HTTPException(
            status_code=400,
            detail=f"Unsupported format. Allowed: {', '.join(settings.SUPPORTED_FORMATS)}"
        )
    
    # Check content type
    if not file.content_type or not file.content_type.startswith('image/'):
        raise HTTPException(
            status_code=400,
            detail="File must be an image"
        )
    
    return True


def validate_image_quality(image: Image.Image) -> dict:
    """Validate image dimensions and quality"""
    
    width, height = image.size
    
    if width < settings.MIN_IMAGE_SIZE or height < settings.MIN_IMAGE_SIZE:
        return {
            'is_valid': False,
            'reason': f'Image too small. Minimum size: {settings.MIN_IMAGE_SIZE}x{settings.MIN_IMAGE_SIZE}',
            'width': width,
            'height': height
        }
    
    if width > settings.MAX_IMAGE_SIZE or height > settings.MAX_IMAGE_SIZE:
        return {
            'is_valid': False,
            'reason': f'Image too large. Maximum size: {settings.MAX_IMAGE_SIZE}x{settings.MAX_IMAGE_SIZE}',
            'width': width,
            'height': height
        }
    
    # Check if image is blurry or too dark (placeholder for actual implementation)
    quality_score = _estimate_image_quality(image)
    
    return {
        'is_valid': quality_score > 0.3,
        'quality_score': quality_score,
        'width': width,
        'height': height
    }


def _estimate_image_quality(image: Image.Image) -> float:
    """
    Estimate image quality (MOCK implementation)
    In production, this would use actual quality metrics like:
    - Laplacian variance for blur detection
    - Histogram analysis for exposure
    - etc.
    """
    # MOCK: Return a high quality score
    return 0.85