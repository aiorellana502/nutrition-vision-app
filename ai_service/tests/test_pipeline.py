import pytest
from app.pipeline.image_quality import ImageQualityChecker
from app.pipeline.segmentation import FoodSegmenter
from app.pipeline.classification import FoodClassifier
from app.pipeline.portion_estimation import PortionEstimator
from app.pipeline.nutrition_mapping import NutritionMapper
from app.pipeline.confidence_scoring import ConfidenceScorer
from app.pipeline.response_builder import ResponseBuilder


class TestImageQualityChecker:
    def test_check_valid_image(self, sample_image):
        checker = ImageQualityChecker()
        result = checker.check(sample_image)
        
        assert 'is_valid' in result
        assert 'quality_score' in result
        assert 'width' in result
        assert 'height' in result
        
        assert result['width'] == 800
        assert result['height'] == 600

    def test_check_small_image(self):
        from PIL import Image
        small_image = Image.new('RGB', (100, 100), color='red')
        
        checker = ImageQualityChecker()
        result = checker.check(small_image)
        
        assert result['is_valid'] is False
        assert 'reason' in result


class TestFoodSegmenter:
    def test_segment_image(self, sample_image):
        segmenter = FoodSegmenter()
        segments = segmenter.segment(sample_image)
        
        assert isinstance(segments, list)
        assert len(segments) > 0
        
        for segment in segments:
            assert 'segment_id' in segment
            assert 'bounding_box' in segment
            assert 'area_pixels' in segment
            
            bbox = segment['bounding_box']
            assert 0.0 <= bbox['x_min'] <= 1.0
            assert 0.0 <= bbox['y_min'] <= 1.0
            assert 0.0 <= bbox['x_max'] <= 1.0
            assert 0.0 <= bbox['y_max'] <= 1.0


class TestFoodClassifier:
    def test_classify_segments(self, sample_image, mock_segment):
        classifier = FoodClassifier()
        segments = [mock_segment]
        
        classifications = classifier.classify(sample_image, segments)
        
        assert isinstance(classifications, list)
        assert len(classifications) == 1
        
        classification = classifications[0]
        assert 'food_name' in classification
        assert 'food_name_normalized' in classification
        assert 'classification_confidence' in classification
        assert 'category' in classification


class TestPortionEstimator:
    def test_estimate_portions(self, sample_image, mock_segment, mock_classification):
        estimator = PortionEstimator()
        segments = [mock_segment]
        classifications = [mock_classification]
        
        portions = estimator.estimate(sample_image, segments, classifications)
        
        assert isinstance(portions, list)
        assert len(portions) == 1
        
        portion = portions[0]
        assert 'portion_grams' in portion
        assert 'portion_description' in portion
        assert 'estimation_confidence' in portion
        assert portion['portion_grams'] > 0


class TestNutritionMapper:
    def test_map_nutrition(self, mock_classification):
        mapper = NutritionMapper()
        
        portion = {
            'segment_id': 0,
            'food_name': 'Grilled Chicken Breast',
            'portion_grams': 150.0,
            'portion_description': 'Medium portion'
        }
        
        nutrition_data = mapper.map([mock_classification], [portion])
        
        assert isinstance(nutrition_data, list)
        assert len(nutrition_data) == 1
        
        nutrition = nutrition_data[0]
        assert 'calories' in nutrition
        assert 'protein' in nutrition
        assert 'carbohydrates' in nutrition
        assert 'fat' in nutrition
        assert 'fiber' in nutrition
        assert nutrition['calories'] > 0


class TestConfidenceScorer:
    def test_score_items(self, mock_segment, mock_classification):
        scorer = ConfidenceScorer()
        
        portion = {
            'segment_id': 0,
            'food_name': 'Grilled Chicken Breast',
            'portion_grams': 150.0,
            'estimation_confidence': 0.75
        }
        
        nutrition = {
            'segment_id': 0,
            'food_name': 'Grilled Chicken Breast',
            'food_name_normalized': 'grilled chicken breast',
            'portion_grams': 150.0,
            'portion_description': 'Medium portion',
            'calories': 247.5,
            'protein': 46.5,
            'carbohydrates': 0.0,
            'fat': 5.4,
            'fiber': 0.0,
            'calories_per_100g': 165,
            'protein_per_100g': 31.0,
            'carbohydrates_per_100g': 0.0,
            'fat_per_100g': 3.6,
            'fiber_per_100g': 0.0,
            'nutrition_confidence': 0.90
        }
        
        scored_items = scorer.score(
            [mock_classification],
            [portion],
            [nutrition],
            [mock_segment]
        )
        
        assert isinstance(scored_items, list)
        assert len(scored_items) == 1
        
        scored_item = scored_items[0]
        assert 'confidence_score' in scored_item
        assert 'confidence_breakdown' in scored_item
        assert 0.0 <= scored_item['confidence_score'] <= 1.0


class TestResponseBuilder:
    def test_build_response(self):
        builder = ResponseBuilder()
        
        scored_items = [
            {
                'food_name': 'Rice',
                'food_name_normalized': 'rice',
                'portion_grams': 150.0,
                'portion_description': 'Medium portion',
                'calories': 195.0,
                'protein': 4.0,
                'carbohydrates': 42.0,
                'fat': 0.4,
                'fiber': 0.6,
                'calories_per_100g': 130.0,
                'protein_per_100g': 2.7,
                'carbohydrates_per_100g': 28.0,
                'fat_per_100g': 0.3,
                'fiber_per_100g': 0.4,
                'confidence_score': 0.90,
                'confidence_breakdown': {},
                'bounding_box': {
                    'x_min': 0.1,
                    'y_min': 0.1,
                    'x_max': 0.5,
                    'y_max': 0.5,
                    'confidence': 0.92
                },
                'metadata': {}
            }
        ]
        
        pipeline_stages = [
            {
                'stage_name': 'segmentation',
                'duration_seconds': 0.5,
                'success': True,
                'details': {}
            }
        ]
        
        response = builder.build(
            scored_items,
            pipeline_stages,
            'v1.0.0',
            2.5
        )
        
        assert response.total_items == 1
        assert response.total_calories == 195.0
        assert response.model_version == 'v1.0.0'
        assert response.processing_time_seconds == 2.5
        assert len(response.detected_items) == 1