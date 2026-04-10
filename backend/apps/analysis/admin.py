from django.contrib import admin
from .models import InferenceJob, InferenceResultRaw, ModelVersion


@admin.register(ModelVersion)
class ModelVersionAdmin(admin.ModelAdmin):
    list_display = ['name', 'version', 'model_type', 'is_active', 'is_default', 'created_at']
    list_filter = ['model_type', 'is_active', 'is_default', 'created_at']
    search_fields = ['name', 'version', 'description']
    readonly_fields = ['created_at', 'updated_at']
    
    fieldsets = (
        ('Basic Info', {
            'fields': ('name', 'version', 'model_type', 'description')
        }),
        ('Technical Details', {
            'fields': ('architecture', 'framework')
        }),
        ('Status', {
            'fields': ('is_active', 'is_default')
        }),
        ('Metrics & Metadata', {
            'fields': ('metrics', 'metadata'),
            'classes': ('collapse',)
        }),
        ('Timestamps', {
            'fields': ('created_at', 'updated_at')
        }),
    )


@admin.register(InferenceJob)
class InferenceJobAdmin(admin.ModelAdmin):
    list_display = ['id', 'user', 'status', 'model_version', 'processing_time_seconds', 'created_at']
    list_filter = ['status', 'created_at', 'model_version']
    search_fields = ['id', 'user__email', 'celery_task_id']
    readonly_fields = ['created_at', 'updated_at', 'started_at', 'completed_at', 'failed_at']
    date_hierarchy = 'created_at'
    
    fieldsets = (
        ('Basic Info', {
            'fields': ('user', 'status', 'model_version')
        }),
        ('Image', {
            'fields': ('image_path', 'image_url')
        }),
        ('Timing', {
            'fields': ('created_at', 'started_at', 'completed_at', 'failed_at', 'processing_time_seconds')
        }),
        ('Error Info', {
            'fields': ('error_message', 'error_traceback'),
            'classes': ('collapse',)
        }),
        ('Metadata', {
            'fields': ('request_metadata', 'celery_task_id'),
            'classes': ('collapse',)
        }),
    )


@admin.register(InferenceResultRaw)
class InferenceResultRawAdmin(admin.ModelAdmin):
    list_display = ['id', 'job', 'overall_confidence', 'image_quality_score', 'created_at']
    list_filter = ['created_at']
    search_fields = ['job__id', 'job__user__email']
    readonly_fields = ['created_at', 'updated_at']
    
    fieldsets = (
        ('Basic Info', {
            'fields': ('job',)
        }),
        ('Scores', {
            'fields': ('overall_confidence', 'image_quality_score')
        }),
        ('Results', {
            'fields': ('detected_items',)
        }),
        ('Metadata', {
            'fields': ('pipeline_metadata', 'raw_response'),
            'classes': ('collapse',)
        }),
        ('Timestamps', {
            'fields': ('created_at', 'updated_at')
        }),
    )