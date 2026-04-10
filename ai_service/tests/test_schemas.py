import pytest
from app.schemas.analysis import DetectedItem, AnalysisResponse
from app.schemas.common import BoundingBox


class TestBoundingBox:
    def test_valid_bounding_box(self):
        bbox = BoundingBox(
            x_min=0.1,
            y_min=0.2,
            x_max=0.8,
            y_max=0.9,
            confidence=0.95
        )
        
        assert bbox.x_min == 0.1
        assert bbox.x_max == 0.8
        assert bbox.confidence == 0.95

    def test_bounding_box_without_confidence(self):
        bbox = BoundingBox(
            x_min=0.0,
            y_min=0.0,
            x_max=1.0,
            y_max=1.0
        )
        
        assert bbox.confidence is None


class TestDetectedItem:
    def test_valid_detected_item(self):
        item = DetectedItem(
            food_name="Apple",
            food_name_normalized="apple",
            portion_grams=150.0,
            calories=78.0,
            protein=0.4,
            carbohydrates=21.0,
            fat=0.3,
            fiber=3.6,
            calories_per_100g=52.0,
            protein_per_100g=0.3,
            carbohydrates_per_100g=14.0,
            fat_per_100g=0.2,
            fiber_per_100g=2.4,
            confidence_score=0.92
        )
        
        assert item.food_name == "Apple"
        assert item.portion_grams == 150.0
        assert item.calories == 78.0
        assert item.confidence_score == 0.92

    def test_detected_item_with_bounding_box(self):
        bbox = BoundingBox(x_min=0.1, y_min=0.1, x_max=0.5, y_max=0.5)
        
        item = DetectedItem(
            food_name="Banana",
            food_name_normalized="banana",
            portion_grams=118.0,
            calories=105.0,
            protein=1.3,
            carbohydrates=27.0,
            fat=0.4,
            fiber=3.1,
            calories_per_100g=89.0,
            protein_per_100g=1.1,
            carbohydrates_per_100g=23.0,
            fat_per_100g=0.3,
            fiber_per_100g=2.6,
            confidence_score=0.88,
            bounding_box=bbox
        )
        
        assert item.bounding_box is not None
        assert item.bounding_box.x_min == 0.1


class TestAnalysisResponse:
    def test_valid_analysis_response(self):
        items = [
            DetectedItem(
                food_name="Rice",
                food_name_normalized="rice",
                portion_grams=150.0,
                calories=195.0,
                protein=4.0,
                carbohydrates=42.0,
                fat=0.4,
                fiber=0.6,
                calories_per_100g=130.0,
                protein_per_100g=2.7,
                carbohydrates_per_100g=28.0,
                fat_per_100g=0.3,
                fiber_per_100g=0.4,
                confidence_score=0.90
            )
        ]
        
        response = AnalysisResponse(
            detected_items=items,
            overall_confidence=0.90,
            image_quality_score=0.85,
            total_items=1,
            total_calories=195.0,
            pipeline_metadata={},
            model_version="v1.0.0",
            processing_time_seconds=2.5
        )
        
        assert len(response.detected_items) == 1
        assert response.total_items == 1
        assert response.total_calories == 195.0
        assert response.overall_confidence == 0.90