import logging
from django.db import transaction
from django.utils import timezone
from .models import InferenceJob, InferenceResultRaw, ModelVersion
from .enums import JobStatusEnum
from apps.nutrition.services import NutritionService
from apps.nutrition.models import NutritionSnapshot

logger = logging.getLogger(__name__)


class AnalysisService:
    @staticmethod
    def create_job(user, image_path, image_url, metadata=None):
        """
        Create a new inference job
        """
        model_version = ModelVersion.objects.filter(
            is_active=True,
            is_default=True
        ).first()
        
        job = InferenceJob.objects.create(
            user=user,
            image_path=image_path,
            image_url=image_url,
            model_version=model_version,
            request_metadata=metadata or {}
        )
        
        logger.info(f"Created inference job {job.id} for user {user.email}")
        
        return job

    @staticmethod
    def process_ai_result(job, ai_result):
        """
        Process AI service result and create InferenceResultRaw
        """
        with transaction.atomic():
            detected_items = ai_result.get('detected_items', [])
            
            # Enrich items with nutrition snapshots
            enriched_items = []
            for item in detected_items:
                food_name = item.get('food_name')
                
                # Create or get nutrition snapshot
                nutrition_data = {
                    'calories_per_100g': item.get('calories_per_100g', 0),
                    'protein_per_100g': item.get('protein_per_100g', 0),
                    'carbohydrates_per_100g': item.get('carbohydrates_per_100g', 0),
                    'fat_per_100g': item.get('fat_per_100g', 0),
                    'fiber_per_100g': item.get('fiber_per_100g', 0),
                }
                
                snapshot = NutritionService.get_or_create_snapshot(
                    food_name=food_name,
                    nutrition_data=nutrition_data
                )
                
                enriched_item = {
                    **item,
                    'nutrition_snapshot_id': str(snapshot.id) if snapshot else None
                }
                enriched_items.append(enriched_item)
            
            result = InferenceResultRaw.objects.create(
                job=job,
                detected_items=enriched_items,
                overall_confidence=ai_result.get('overall_confidence'),
                image_quality_score=ai_result.get('image_quality_score'),
                pipeline_metadata=ai_result.get('pipeline_metadata', {}),
                raw_response=ai_result
            )
            
            logger.info(f"Created inference result for job {job.id} with {len(enriched_items)} items")
            
            return result

    @staticmethod
    def get_job_status(job_id, user):
        """
        Get job status and result if available
        """
        try:
            job = InferenceJob.objects.get(id=job_id, user=user)
            
            status_data = {
                'job_id': str(job.id),
                'status': job.status,
            }
            
            if job.status == JobStatusEnum.PROCESSING:
                status_data['progress'] = 50
            elif job.status == JobStatusEnum.COMPLETED:
                status_data['progress'] = 100
                if hasattr(job, 'result'):
                    from .serializers import InferenceResultRawSerializer
                    status_data['result'] = InferenceResultRawSerializer(job.result).data
            elif job.status == JobStatusEnum.FAILED:
                status_data['error_message'] = job.error_message
            
            return status_data
            
        except InferenceJob.DoesNotExist:
            logger.error(f"Job {job_id} not found for user {user.email}")
            return None

    @staticmethod
    def confirm_result(job, meal_data):
        """
        Confirm analysis result and create meal
        """
        from apps.meals.services import MealService
        
        if job.status != JobStatusEnum.COMPLETED:
            raise ValueError("Job is not completed")
        
        if not hasattr(job, 'result'):
            raise ValueError("Job has no result")
        
        result = job.result
        
        analysis_result = {
            'detected_items': result.detected_items
        }
        
        meal = MealService.create_meal_from_analysis(
            user=job.user,
            category=meal_data['category'],
            meal_date=meal_data['meal_date'],
            meal_time=meal_data['meal_time'],
            analysis_result=analysis_result
        )
        
        meal.analysis_job = job
        meal.save()
        
        logger.info(f"Confirmed result for job {job.id}, created meal {meal.id}")
        
        return meal

    @staticmethod
    def apply_manual_correction(job, items_data):
        """
        Apply manual corrections to analysis result
        """
        if not hasattr(job, 'result'):
            raise ValueError("Job has no result")
        
        result = job.result
        result.detected_items = items_data
        result.save()
        
        logger.info(f"Applied manual corrections to job {job.id}")
        
        return result