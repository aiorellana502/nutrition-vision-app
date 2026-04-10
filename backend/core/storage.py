from django.core.files.storage import Storage
from django.conf import settings
from minio import Minio
from minio.error import S3Error
from io import BytesIO
import logging

logger = logging.getLogger(__name__)


class MinIOStorage(Storage):
    def __init__(self):
        self.client = Minio(
            settings.MINIO_ENDPOINT,
            access_key=settings.MINIO_ACCESS_KEY,
            secret_key=settings.MINIO_SECRET_KEY,
            secure=settings.MINIO_USE_SSL
        )
        self.bucket_name = settings.MINIO_BUCKET_NAME
        self._ensure_bucket_exists()

    def _ensure_bucket_exists(self):
        try:
            if not self.client.bucket_exists(self.bucket_name):
                self.client.make_bucket(self.bucket_name)
                logger.info(f"Created bucket: {self.bucket_name}")
        except S3Error as e:
            logger.error(f"Error ensuring bucket exists: {e}")
            raise

    def _save(self, name, content):
        try:
            content.seek(0)
            file_size = content.size
            
            self.client.put_object(
                self.bucket_name,
                name,
                content,
                file_size,
                content_type=getattr(content, 'content_type', 'application/octet-stream')
            )
            return name
        except S3Error as e:
            logger.error(f"Error saving file to MinIO: {e}")
            raise

    def _open(self, name, mode='rb'):
        try:
            response = self.client.get_object(self.bucket_name, name)
            file_data = BytesIO(response.read())
            response.close()
            response.release_conn()
            return file_data
        except S3Error as e:
            logger.error(f"Error opening file from MinIO: {e}")
            raise

    def delete(self, name):
        try:
            self.client.remove_object(self.bucket_name, name)
        except S3Error as e:
            logger.error(f"Error deleting file from MinIO: {e}")
            raise

    def exists(self, name):
        try:
            self.client.stat_object(self.bucket_name, name)
            return True
        except S3Error:
            return False

    def url(self, name):
        try:
            if settings.MINIO_USE_SSL:
                protocol = 'https'
            else:
                protocol = 'http'
            return f"{protocol}://{settings.MINIO_ENDPOINT}/{self.bucket_name}/{name}"
        except Exception as e:
            logger.error(f"Error generating URL: {e}")
            return None

    def size(self, name):
        try:
            stat = self.client.stat_object(self.bucket_name, name)
            return stat.size
        except S3Error as e:
            logger.error(f"Error getting file size: {e}")
            return 0