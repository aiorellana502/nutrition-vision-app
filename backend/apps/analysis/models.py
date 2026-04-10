from django.db import models
from django.contrib.auth import get_user_model
from core.mixins import UUIDMixin, TimestampMixin
from .enums import JobStatusEnum

User = get_user_model()


class ModelVersion(UUIDMixin, TimestampMixin):
    name = models.CharField(max_length=255)
    version = models.CharField(max_length=50)
    model_type = models.CharField(max_length=100)
    description = models.TextField(blank=True)
    
    architecture = models.CharField(max_length=100, blank=True)
    framework = models.CharField(max_length=50, blank=True)
    
    is_active = models.BooleanField(default=True)
    is_default = models.BooleanField(default=False)
    
    metrics = models.JSONField(default=dict, blank=True)
    metadata = models.JSONField(default=dict, blank=True)

    class Meta:
        db_table = 'model_versions'
        verbose_name = 'Model Version'
        verbose_name_plural = 'Model Versions'
        ordering = ['-created_at']
        unique_together = [['name', 'version']]

    def __str__(self):
        return f"{self.name} v{self.version}"

    def save(self, *args, **kwargs):
        if self.is_default:
            ModelVersion.objects.filter(
                model_type=self.model_type,
                is_default=True
            ).exclude(id=self.id).update(is_default=False)
        super().save(*args, **kwargs)


class InferenceJob(UUIDMixin, TimestampMixin):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='inference_jobs')
    
    status = models.CharField(
        max_length=20,
        choices=JobStatusEnum.choices,
        default=JobStatusEnum.PENDING
    )
    
    image_path = models.CharField(max_length=500)
    image_url = models.URLField(max_length=500, blank=True)
    
    model_version = models.ForeignKey(
        ModelVersion,
        on_delete=models.SET_NULL,
        null=True,
        related_name='jobs'
    )
    
    started_at = models.DateTimeField(null=True, blank=True)
    completed_at = models.DateTimeField(null=True, blank=True)
    failed_at = models.DateTimeField(null=True, blank=True)
    
    error_message = models.TextField(blank=True)
    error_traceback = models.TextField(blank=True)
    
    processing_time_seconds = models.FloatField(null=True, blank=True)
    
    request_metadata = models.JSONField(default=dict, blank=True)
    celery_task_id = models.CharField(max_length=255, blank=True)

    class Meta:
        db_table = 'inference_jobs'
        verbose_name = 'Inference Job'
        verbose_name_plural = 'Inference Jobs'
        ordering = ['-created_at']
        indexes = [
            models.Index(fields=['user', 'status']),
            models.Index(fields=['status', 'created_at']),
            models.Index(fields=['celery_task_id']),
        ]

    def __str__(self):
        return f"Job {self.id} - {self.status}"

    def mark_processing(self):
        from django.utils import timezone
        self.status = JobStatusEnum.PROCESSING
        self.started_at = timezone.now()
        self.save()

    def mark_completed(self, processing_time=None):
        from django.utils import timezone
        self.status = JobStatusEnum.COMPLETED
        self.completed_at = timezone.now()
        if processing_time:
            self.processing_time_seconds = processing_time
        elif self.started_at:
            self.processing_time_seconds = (self.completed_at - self.started_at).total_seconds()
        self.save()

    def mark_failed(self, error_message, error_traceback=''):
        from django.utils import timezone
        self.status = JobStatusEnum.FAILED
        self.failed_at = timezone.now()
        self.error_message = error_message
        self.error_traceback = error_traceback
        self.save()


class InferenceResultRaw(UUIDMixin, TimestampMixin):
    job = models.OneToOneField(
        InferenceJob,
        on_delete=models.CASCADE,
        related_name='result'
    )
    
    detected_items = models.JSONField(default=list)
    
    overall_confidence = models.FloatField(null=True, blank=True)
    image_quality_score = models.FloatField(null=True, blank=True)
    
    pipeline_metadata = models.JSONField(default=dict, blank=True)
    
    raw_response = models.JSONField(default=dict, blank=True)

    class Meta:
        db_table = 'inference_results_raw'
        verbose_name = 'Inference Result (Raw)'
        verbose_name_plural = 'Inference Results (Raw)'
        ordering = ['-created_at']

    def __str__(self):
        return f"Result for Job {self.job.id}"

    def get_total_calories(self):
        """Calculate total calories from all detected items"""
        return sum(item.get('calories', 0) for item in self.detected_items)

    def get_item_count(self):
        """Get number of detected items"""
        return len(self.detected_items)