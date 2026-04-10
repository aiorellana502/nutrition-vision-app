import pytest
from django.utils import timezone
from apps.meals.models import Meal, MealItem, MealPhoto
from apps.meals.enums import MealCategoryEnum, MealItemSourceEnum


@pytest.mark.django_db
class TestMealModel:
    def test_create_meal(self, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.BREAKFAST,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        assert meal.user == user
        assert meal.category == MealCategoryEnum.BREAKFAST
        assert meal.total_calories == 0.0

    def test_meal_string_representation(self, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.LUNCH,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        assert user.email in str(meal)

    def test_recalculate_totals(self, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.DINNER,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        
        MealItem.objects.create(
            meal=meal,
            food_name='Rice',
            portion_grams=100,
            calories=130,
            protein=2.7,
            carbohydrates=28,
            fat=0.3
        )
        
        MealItem.objects.create(
            meal=meal,
            food_name='Chicken',
            portion_grams=150,
            calories=165,
            protein=31,
            carbohydrates=0,
            fat=3.6
        )
        
        meal.recalculate_totals()
        
        assert meal.total_calories == 295
        assert meal.total_protein == 33.7
        assert meal.total_carbs == 28


@pytest.mark.django_db
class TestMealItemModel:
    def test_create_meal_item(self, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.BREAKFAST,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        
        item = MealItem.objects.create(
            meal=meal,
            food_name='Oatmeal',
            portion_grams=50,
            calories=190,
            protein=5,
            carbohydrates=33,
            fat=3.5
        )
        
        assert item.food_name == 'Oatmeal'
        assert item.food_name_normalized == 'oatmeal'
        assert item.source == MealItemSourceEnum.AI_DETECTED

    def test_meal_item_auto_normalize_name(self, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.LUNCH,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        
        item = MealItem.objects.create(
            meal=meal,
            food_name='  APPLE  ',
            portion_grams=150,
            calories=78
        )
        
        assert item.food_name_normalized == 'apple'