from typing import List, Dict
from app.schemas.analysis import AnalysisResponse, DetectedItem
from app.schemas.common import BoundingBox
import logging

logger = logging.getLogger(__name__)


class ResponseBuilder:
    """
    Stage 7: Response Building
    
    Builds the final API response from scored items
    """
    
    def build(self, scored_items: List[Dict], pipeline_stages: List[Dict],
              model_version: str, processing_time: float) -> AnalysisResponse:
        """
        Build the final response object
        """
        logger.info(f"Building response with {len(scored_items)} items")
        
        # Convert scored items to DetectedItem schemas
        detected_items = []
        
        for item in scored_items:
            detected_item = DetectedItem(
                food_name=item['food_name'],
                food_name_normalized=item['food_name_normalized'],
                portion_grams=item['portion_grams'],
                portion_description=item.get('portion_description', ''),
                calories=item['calories'],
                protein=item['protein'],
                carbohydrates=item['carbohydrates'],
                fat=item['fat'],
                fiber=item['fiber'],
                calories_per_100g=item['calories_per_100g'],
                protein_per_100g=item['protein_per_100g'],
                carbohydrates_per_100g=item['carbohydrates_per_100g'],
                fat_per_100g=item['fat_per_100g'],
                fiber_per_100g=item['fiber_per_100g'],
                confidence_score=item['confidence_score'],
                bounding_box=BoundingBox(**item['bounding_box']) if item.get('bounding_box') else None,
                metadata=item.get('metadata', {})
            )
            detected_items.append(detected_item)
        
        # Calculate overall metrics
        total_calories = sum(item.calories for item in detected_items)
        
        # Calculate overall confidence (average of all items)
        overall_confidence = sum(item.confidence_score for item in detected_items) / len(detected_items) if detected_items else 0.0
        
        # Get image quality score from pipeline metadata
        quality_stage = next((s for s in pipeline_stages if s['stage_name'] == 'image_quality_check'), None)
        image_quality_score = quality_stage['details'].get('quality_score', 0.85) if quality_stage else 0.85
        
        # Build pipeline metadata
        pipeline_metadata = {
            'stages': pipeline_stages,
            'total_stages': len(pipeline_stages),
            'all_stages_successful': all(s['success'] for s in pipeline_stages)
        }
        
        response = AnalysisResponse(
            detected_items=detected_items,
            overall_confidence=round(overall_confidence, 2),
            image_quality_score=round(image_quality_score, 2),
            total_items=len(detected_items),
            total_calories=round(total_calories, 1),
            pipeline_metadata=pipeline_metadata,
            model_version=model_version,
            processing_time_seconds=round(processing_time, 2)
        )
        
        return response