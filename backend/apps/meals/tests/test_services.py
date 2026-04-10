import pytest
from django.utils import timezone
from apps.meals.services import MealService
from apps.meals.models import Meal, MealItem
from apps.meals.enums import MealCategoryEnum


@pytest.mark.django_db
class TestMealService:
    def test_create_meal_from_analysis(self, user):
        analysis_result = {
            'detected_items': [
                {
                    'food_name': 'Rice',
                    'portion_grams': 150,
                    'calories': 195,
                    'protein': 4.0,
                    'carbohydrates': 42,
                    'fat': 0.4,
                    'fiber': 0.6,
                    'confidence_score': 0.95
                },
                {
                    'food_name': 'Chicken Breast',
                    'portion_grams': 120,
                    'calories': 198,
                    'protein': 37,
                    'carbohydrates': 0,
                    'fat': 4.3,
                    'fiber': 0,
                    'confidence_score': 0.88
                }
            ]
        }
        
        meal = MealService.create_meal_from_analysis(
            user=user,
            category=MealCategoryEnum.LUNCH,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time(),
            analysis_result=analysis_result
        )
        
        assert meal.is_analyzed is True
        assert meal.items.count() == 2
        assert meal.total_calories == 393

    def test_get_daily_summary(self, user):
        date = timezone.now().date()
        
        Meal.objects.create(
            user=user,
            category=MealCategoryEnum.BREAKFAST,
            meal_date=date,
            meal_time=timezone.now().time(),
            total_calories=350
        )
        
        Meal.objects.create(
            user=user,
            category=MealCategoryEnum.LUNCH,
            meal_date=date,
            meal_time=timezone.now().time(),
            total_calories=550
        )
        
        summary = MealService.get_daily_summary(user, date)
        
        assert summary['total_meals'] == 2
        assert summary['total_calories'] == 900