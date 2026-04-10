from PIL import Image
from app.schemas.analysis import AnalysisResponse
from app.pipeline.image_quality import ImageQualityChecker
from app.pipeline.segmentation import FoodSegmenter
from app.pipeline.classification import FoodClassifier
from app.pipeline.portion_estimation import PortionEstimator
from app.pipeline.nutrition_mapping import NutritionMapper
from app.pipeline.confidence_scoring import ConfidenceScorer
from app.pipeline.response_builder import ResponseBuilder
from app.config import settings
import logging
import time

logger = logging.getLogger(__name__)


class AnalysisService:
    """
    Main service that orchestrates the entire analysis pipeline
    """
    
    def __init__(self):
        self.quality_checker = ImageQualityChecker()
        self.segmenter = FoodSegmenter()
        self.classifier = FoodClassifier()
        self.portion_estimator = PortionEstimator()
        self.nutrition_mapper = NutritionMapper()
        self.confidence_scorer = ConfidenceScorer()
        self.response_builder = ResponseBuilder()
    
    async def analyze(self, image: Image.Image) -> AnalysisResponse:
        """
        Run the complete analysis pipeline on an image
        """
        start_time = time.time()
        pipeline_stages = []
        
        logger.info("Starting analysis pipeline")
        
        # Stage 1: Image Quality Check
        if settings.ENABLE_QUALITY_CHECK:
            stage_start = time.time()
            quality_result = self.quality_checker.check(image)
            stage_duration = time.time() - stage_start
            
            pipeline_stages.append({
                'stage_name': 'image_quality_check',
                'duration_seconds': stage_duration,
                'success': quality_result['is_valid'],
                'details': quality_result
            })
            
            if not quality_result['is_valid']:
                logger.warning(f"Image quality check failed: {quality_result['reason']}")
                # Continue anyway for MVP, but log the issue
        
        # Stage 2: Food Segmentation
        stage_start = time.time()
        segments = self.segmenter.segment(image)
        stage_duration = time.time() - stage_start
        
        pipeline_stages.append({
            'stage_name': 'food_segmentation',
            'duration_seconds': stage_duration,
            'success': True,
            'details': {'num_segments': len(segments)}
        })
        
        logger.info(f"Segmentation found {len(segments)} potential food items")
        
        # Stage 3: Food Classification
        stage_start = time.time()
        classifications = self.classifier.classify(image, segments)
        stage_duration = time.time() - stage_start
        
        pipeline_stages.append({
            'stage_name': 'food_classification',
            'duration_seconds': stage_duration,
            'success': True,
            'details': {'num_classified': len(classifications)}
        })
        
        logger.info(f"Classified {len(classifications)} food items")
        
        # Stage 4: Portion Estimation
        stage_start = time.time()
        portions = self.portion_estimator.estimate(image, segments, classifications)
        stage_duration = time.time() - stage_start
        
        pipeline_stages.append({
            'stage_name': 'portion_estimation',
            'duration_seconds': stage_duration,
            'success': True,
            'details': {'num_portions': len(portions)}
        })
        
        # Stage 5: Nutrition Mapping
        stage_start = time.time()
        nutrition_data = self.nutrition_mapper.map(classifications, portions)
        stage_duration = time.time() - stage_start
        
        pipeline_stages.append({
            'stage_name': 'nutrition_mapping',
            'duration_seconds': stage_duration,
            'success': True,
            'details': {'num_mapped': len(nutrition_data)}
        })
        
        # Stage 6: Confidence Scoring
        stage_start = time.time()
        scored_items = self.confidence_scorer.score(
            classifications,
            portions,
            nutrition_data,
            segments
        )
        stage_duration = time.time() - stage_start
        
        pipeline_stages.append({
            'stage_name': 'confidence_scoring',
            'duration_seconds': stage_duration,
            'success': True,
            'details': {'num_scored': len(scored_items)}
        })
        
        # Stage 7: Response Building
        total_time = time.time() - start_time
        
        response = self.response_builder.build(
            scored_items,
            pipeline_stages,
            settings.MODEL_VERSION,
            total_time
        )
        
        logger.info(f"Analysis pipeline completed in {total_time:.2f}s")
        
        return response