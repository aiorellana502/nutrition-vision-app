import logging
import time
from celery import shared_task
from django.core.files.storage import default_storage
from .models import InferenceJob
from .ai_client import AIServiceClient
from .services import AnalysisService
from core.exceptions import AIServiceError

logger = logging.getLogger(__name__)


@shared_task(bind=True, max_retries=3)
def process_image_analysis(self, job_id):
    """
    Celery task to process image analysis
    """
    logger.info(f"Starting image analysis for job {job_id}")
    
    try:
        job = InferenceJob.objects.get(id=job_id)
        job.mark_processing()
        job.celery_task_id = self.request.id
        job.save()
        
        start_time = time.time()
        
        # Open the stored file through Django storage so remote backends
        # like MinIO/S3 work without requiring a local filesystem path.
        with default_storage.open(job.image_path, 'rb') as image_file:
            ai_client = AIServiceClient()
            ai_result = ai_client.analyze_image(image_file, job.image_path)
        
        # Process and save result
        AnalysisService.process_ai_result(job, ai_result)
        
        processing_time = time.time() - start_time
        job.mark_completed(processing_time=processing_time)
        
        logger.info(f"Completed image analysis for job {job_id} in {processing_time:.2f}s")
        
        return {
            'job_id': str(job_id),
            'status': 'completed',
            'processing_time': processing_time
        }
        
    except InferenceJob.DoesNotExist:
        error_msg = f"Job {job_id} not found"
        logger.error(error_msg)
        raise
        
    except AIServiceError as e:
        error_msg = f"AI service error: {str(e)}"
        logger.error(error_msg)

        try:
            job = InferenceJob.objects.get(id=job_id)
            max_retries = getattr(self, 'max_retries', 3) or 3
            if self.request.retries < max_retries:
                job.status = 'pending'
                job.error_message = error_msg
                job.error_traceback = ''
                job.failed_at = None
                job.save(update_fields=['status', 'error_message', 'error_traceback', 'failed_at', 'updated_at'])
            else:
                job.mark_failed(error_msg)
        except:
            pass

        # Retry with exponential backoff
        raise self.retry(exc=e, countdown=60 * (2 ** self.request.retries))
        
    except Exception as e:
        error_msg = f"Unexpected error processing job {job_id}: {str(e)}"
        logger.error(error_msg, exc_info=True)
        
        try:
            job = InferenceJob.objects.get(id=job_id)
            job.mark_failed(error_msg, error_traceback=str(e))
        except:
            pass
        
        raise


@shared_task
def cleanup_old_jobs():
    """
    Clean up old completed or failed jobs
    """
    from django.utils import timezone
    from datetime import timedelta
    
    cutoff_date = timezone.now() - timedelta(days=30)
    
    old_jobs = InferenceJob.objects.filter(
        created_at__lt=cutoff_date,
        status__in=['completed', 'failed']
    )
    
    count = old_jobs.count()
    old_jobs.delete()
    
    logger.info(f"Cleaned up {count} old inference jobs")
    
    return {'deleted_count': count}


@shared_task
def retry_failed_jobs():
    """
    Retry failed jobs that are retryable
    """
    from django.utils import timezone
    from datetime import timedelta
    
    cutoff_date = timezone.now() - timedelta(hours=1)
    
    failed_jobs = InferenceJob.objects.filter(
        status='failed',
        failed_at__gte=cutoff_date
    )
    
    retried_count = 0
    for job in failed_jobs:
        if 'timeout' in job.error_message.lower() or 'connection' in job.error_message.lower():
            job.status = 'pending'
            job.error_message = ''
            job.error_traceback = ''
            job.failed_at = None
            job.save()
            
            process_image_analysis.delay(str(job.id))
            retried_count += 1
    
    logger.info(f"Retried {retried_count} failed jobs")
    
    return {'retried_count': retried_count}
