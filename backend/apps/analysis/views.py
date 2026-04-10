from rest_framework import viewsets, status
from rest_framework.decorators import api_view, action
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
from drf_spectacular.utils import extend_schema
from django.core.files.storage import default_storage
from .models import InferenceJob, InferenceResultRaw, ModelVersion
from .serializers import (
    InferenceJobSerializer, InferenceResultRawSerializer,
    AnalysisRequestSerializer, AnalysisResponseSerializer,
    AnalysisStatusSerializer, ManualCorrectionSerializer,
    ModelVersionSerializer
)
from .services import AnalysisService
from .tasks import process_image_analysis
from apps.users.permissions import IsOwner
from core.utils import validate_image_file
import logging

logger = logging.getLogger(__name__)


class ModelVersionViewSet(viewsets.ReadOnlyModelViewSet):
    queryset = ModelVersion.objects.filter(is_active=True)
    serializer_class = ModelVersionSerializer
    permission_classes = [IsAuthenticated]


class InferenceJobViewSet(viewsets.ReadOnlyModelViewSet):
    serializer_class = InferenceJobSerializer
    permission_classes = [IsAuthenticated, IsOwner]

    def get_queryset(self):
        return InferenceJob.objects.filter(user=self.request.user).select_related('model_version')


@extend_schema(
    request=AnalysisRequestSerializer,
    responses={202: AnalysisResponseSerializer},
    tags=['Analysis']
)
@api_view(['POST'])
def create_analysis(request):
    """
    Create a new image analysis job
    """
    serializer = AnalysisRequestSerializer(data=request.data)
    serializer.is_valid(raise_exception=True)
    
    image_file = serializer.validated_data['image']
    
    try:
        validate_image_file(image_file)
    except ValueError as e:
        return Response(
            {'error': {'code': 'invalid_image', 'detail': str(e)}},
            status=status.HTTP_400_BAD_REQUEST
        )
    
    # Save image to storage
    file_name = f"meal_photos/{request.user.id}/{image_file.name}"
    saved_path = default_storage.save(file_name, image_file)
    image_url = default_storage.url(saved_path)
    
    # Create job
    metadata = {
        'category': serializer.validated_data['category'],
        'meal_date': serializer.validated_data['meal_date'].isoformat(),
        'meal_time': serializer.validated_data['meal_time'].isoformat(),
        'name': serializer.validated_data.get('name', ''),
        'notes': serializer.validated_data.get('notes', ''),
    }
    
    job = AnalysisService.create_job(
        user=request.user,
        image_path=saved_path,
        image_url=image_url,
        metadata=metadata
    )
    
    # Trigger async processing
    process_image_analysis.delay(str(job.id))
    
    logger.info(f"Created analysis job {job.id} for user {request.user.email}")
    
    return Response({
        'job_id': str(job.id),
        'status': job.status,
        'message': 'Analysis started successfully'
    }, status=status.HTTP_202_ACCEPTED)


@extend_schema(
    responses={200: AnalysisStatusSerializer},
    tags=['Analysis']
)
@api_view(['GET'])
def get_analysis_status(request, job_id):
    """
    Get the status of an analysis job
    """
    status_data = AnalysisService.get_job_status(job_id, request.user)
    
    if not status_data:
        return Response(
            {'error': {'code': 'not_found', 'detail': 'Job not found'}},
            status=status.HTTP_404_NOT_FOUND
        )
    
    return Response(status_data)


@extend_schema(
    request={'application/json': {'type': 'object'}},
    responses={201: {'type': 'object'}},
    tags=['Analysis']
)
@api_view(['POST'])
def confirm_analysis(request, job_id):
    """
    Confirm analysis result and create meal
    """
    try:
        job = InferenceJob.objects.get(id=job_id, user=request.user)
    except InferenceJob.DoesNotExist:
        return Response(
            {'error': {'code': 'not_found', 'detail': 'Job not found'}},
            status=status.HTTP_404_NOT_FOUND
        )
    
    metadata = job.request_metadata
    meal_data = {
        'category': metadata.get('category'),
        'meal_date': metadata.get('meal_date'),
        'meal_time': metadata.get('meal_time'),
    }
    
    try:
        meal = AnalysisService.confirm_result(job, meal_data)
        
        from apps.meals.serializers import MealSerializer
        return Response(MealSerializer(meal).data, status=status.HTTP_201_CREATED)
        
    except ValueError as e:
        return Response(
            {'error': {'code': 'invalid_operation', 'detail': str(e)}},
            status=status.HTTP_400_BAD_REQUEST
        )


@extend_schema(
    request=ManualCorrectionSerializer,
    responses={200: InferenceResultRawSerializer},
    tags=['Analysis']
)
@api_view(['POST'])
def apply_manual_correction(request, job_id):
    """
    Apply manual corrections to analysis result
    """
    try:
        job = InferenceJob.objects.get(id=job_id, user=request.user)
    except InferenceJob.DoesNotExist:
        return Response(
            {'error': {'code': 'not_found', 'detail': 'Job not found'}},
            status=status.HTTP_404_NOT_FOUND
        )
    
    serializer = ManualCorrectionSerializer(data=request.data)
    serializer.is_valid(raise_exception=True)
    
    try:
        result = AnalysisService.apply_manual_correction(
            job,
            serializer.validated_data['items']
        )
        
        return Response(InferenceResultRawSerializer(result).data)
        
    except ValueError as e:
        return Response(
            {'error': {'code': 'invalid_operation', 'detail': str(e)}},
            status=status.HTTP_400_BAD_REQUEST
        )


@extend_schema(
    responses={200: {'type': 'object'}},
    tags=['Analysis']
)
@api_view(['POST'])
def reprocess_analysis(request, job_id):
    """
    Reprocess a failed or completed analysis
    """
    try:
        job = InferenceJob.objects.get(id=job_id, user=request.user)
    except InferenceJob.DoesNotExist:
        return Response(
            {'error': {'code': 'not_found', 'detail': 'Job not found'}},
            status=status.HTTP_404_NOT_FOUND
        )
    
    if job.status == 'processing':
        return Response(
            {'error': {'code': 'invalid_status', 'detail': 'Job is already processing'}},
            status=status.HTTP_400_BAD_REQUEST
        )
    
    job.status = 'pending'
    job.error_message = ''
    job.error_traceback = ''
    job.started_at = None
    job.completed_at = None
    job.failed_at = None
    job.save()
    
    process_image_analysis.delay(str(job.id))
    
    return Response({
        'job_id': str(job.id),
        'status': job.status,
        'message': 'Reprocessing started'
    })