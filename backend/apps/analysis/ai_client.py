import logging
import mimetypes
import os

import requests
from django.conf import settings
from core.exceptions import AIServiceError

logger = logging.getLogger(__name__)


class AIServiceClient:
    def __init__(self):
        self.base_url = settings.AI_SERVICE_URL
        self.timeout = settings.AI_SERVICE_TIMEOUT

    def analyze_image(self, image_file, image_name=None):
        """
        Send image to AI service for analysis
        """
        try:
            url = f"{self.base_url}/api/v1/analyze"

            if hasattr(image_file, 'seek'):
                image_file.seek(0)

            upload_name = image_name or getattr(image_file, 'name', 'image.jpg')
            content_type = getattr(image_file, 'content_type', None)
            if not content_type:
                content_type = mimetypes.guess_type(upload_name)[0] or 'image/jpeg'

            files = {
                'file': (os.path.basename(upload_name), image_file, content_type)
            }

            response = requests.post(
                url,
                files=files,
                timeout=self.timeout
            )
            
            response.raise_for_status()
            
            result = response.json()
            logger.info(f"AI service analysis completed for image: {upload_name}")
            
            return result
            
        except requests.exceptions.Timeout:
            error_msg = "AI service request timed out"
            logger.error(error_msg)
            raise AIServiceError(error_msg)
            
        except requests.exceptions.ConnectionError:
            error_msg = "Could not connect to AI service"
            logger.error(error_msg)
            raise AIServiceError(error_msg)
            
        except requests.exceptions.HTTPError as e:
            error_msg = f"AI service returned error: {e.response.status_code}"
            logger.error(error_msg)
            raise AIServiceError(error_msg)
            
        except Exception as e:
            error_msg = f"Unexpected error calling AI service: {str(e)}"
            logger.error(error_msg, exc_info=True)
            raise AIServiceError(error_msg)

    def health_check(self):
        """
        Check if AI service is healthy
        """
        try:
            url = f"{self.base_url}/health"
            response = requests.get(url, timeout=5)
            response.raise_for_status()
            return True
        except Exception as e:
            logger.error(f"AI service health check failed: {str(e)}")
            return False
