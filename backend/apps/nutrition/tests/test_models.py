import pytest
from apps.nutrition.models import FoodCatalog, NutritionSource, NutritionSnapshot


@pytest.mark.django_db
class TestFoodCatalogModel:
    def test_create_food(self):
        source = NutritionSource.objects.create(
            name='USDA',
            source_type='usda'
        )
        
        food = FoodCatalog.objects.create(
            food_name='Apple',
            calories_per_100g=52,
            protein_per_100g=0.3,
            carbohydrates_per_100g=14,
            fat_per_100g=0.2,
            fiber_per_100g=2.4,
            nutrition_source=source
        )
        
        assert food.food_name == 'Apple'
        assert food.food_name_normalized == 'apple'
        assert food.calories_per_100g == 52

    def test_calculate_nutrition(self):
        food = FoodCatalog.objects.create(
            food_name='Banana',
            calories_per_100g=89,
            protein_per_100g=1.1,
            carbohydrates_per_100g=23,
            fat_per_100g=0.3,
            fiber_per_100g=2.6
        )
        
        nutrition = food.calculate_nutrition(200)
        
        assert nutrition['calories'] == 178
        assert nutrition['protein'] == 2.2
        assert nutrition['carbohydrates'] == 46


@pytest.mark.django_db
class TestNutritionSnapshot:
    def test_create_snapshot_from_catalog(self):
        food = FoodCatalog.objects.create(
            food_name='Orange',
            calories_per_100g=47,
            protein_per_100g=0.9,
            carbohydrates_per_100g=12,
            fat_per_100g=0.1,
            fiber_per_100g=2.4
        )
        
        snapshot = NutritionSnapshot.create_from_catalog(food)
        
        assert snapshot.food_name == food.food_name
        assert snapshot.calories_per_100g == food.calories_per_100g
        assert snapshot.food_catalog == food