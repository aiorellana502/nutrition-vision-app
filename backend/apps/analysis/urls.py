from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import (
    InferenceJobViewSet, ModelVersionViewSet,
    create_analysis, get_analysis_status, confirm_analysis,
    apply_manual_correction, reprocess_analysis
)

router = DefaultRouter()
router.register(r'jobs', InferenceJobViewSet, basename='inference-job')
router.register(r'models', ModelVersionViewSet, basename='model-version')

app_name = 'analysis'

urlpatterns = [
    path('', create_analysis, name='create-analysis'),
    path('<uuid:job_id>/', get_analysis_status, name='analysis-status'),
    path('<uuid:job_id>/confirm/', confirm_analysis, name='confirm-analysis'),
    path('<uuid:job_id>/manual-correction/', apply_manual_correction, name='manual-correction'),
    path('<uuid:job_id>/reprocess/', reprocess_analysis, name='reprocess-analysis'),
    path('', include(router.urls)),
]