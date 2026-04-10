import pytest
from django.utils import timezone
from apps.meals.models import Meal, MealItem
from apps.meals.serializers import MealSerializer, MealItemSerializer
from apps.meals.enums import MealCategoryEnum


@pytest.mark.django_db
class TestMealSerializer:
    def test_meal_serialization(self, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.BREAKFAST,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time(),
            name='Morning Breakfast'
        )
        
        serializer = MealSerializer(meal)
        data = serializer.data
        
        assert data['category'] == MealCategoryEnum.BREAKFAST
        assert data['name'] == 'Morning Breakfast'
        assert 'items' in data
        assert 'photos' in data


@pytest.mark.django_db
class TestMealItemSerializer:
    def test_meal_item_serialization(self, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.LUNCH,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        
        item = MealItem.objects.create(
            meal=meal,
            food_name='Pasta',
            portion_grams=200,
            calories=314,
            protein=11,
            carbohydrates=58,
            fat=3
        )
        
        serializer = MealItemSerializer(item)
        data = serializer.data
        
        assert data['food_name'] == 'Pasta'
        assert data['portion_grams'] == 200
        assert data['calories'] == 314