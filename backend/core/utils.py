import os
import uuid
from django.utils.text import slugify


def generate_upload_path(instance, filename):
    ext = filename.split('.')[-1]
    filename = f"{uuid.uuid4()}.{ext}"
    
    model_name = instance.__class__.__name__.lower()
    
    if hasattr(instance, 'user'):
        user_id = instance.user.id
        return os.path.join(model_name, str(user_id), filename)
    
    return os.path.join(model_name, filename)


def validate_image_file(file):
    valid_extensions = ['.jpg', '.jpeg', '.png', '.webp', '.heic', '.heif']
    ext = os.path.splitext(file.name)[1].lower()
    
    if ext not in valid_extensions:
        raise ValueError(
            f"Invalid file extension '{ext}'. Allowed: {', '.join(valid_extensions)}"
        )
    
    max_size = 10 * 1024 * 1024
    if file.size > max_size:
        raise ValueError(f"File too large. Maximum size: 10MB")
    
    return True
