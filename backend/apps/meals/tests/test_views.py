import pytest
from django.urls import reverse
from django.utils import timezone
from rest_framework import status
from apps.meals.models import Meal, MealItem
from apps.meals.enums import MealCategoryEnum


@pytest.mark.django_db
class TestMealViewSet:
    def test_create_meal(self, authenticated_client):
        url = reverse('meals:meal-list')
        data = {
            'category': MealCategoryEnum.BREAKFAST,
            'meal_date': timezone.now().date().isoformat(),
            'meal_time': timezone.now().time().isoformat(),
            'name': 'Test Breakfast'
        }
        
        response = authenticated_client.post(url, data, format='json')
        assert response.status_code == status.HTTP_201_CREATED
        assert Meal.objects.filter(name='Test Breakfast').exists()

    def test_list_meals(self, authenticated_client, user):
        Meal.objects.create(
            user=user,
            category=MealCategoryEnum.LUNCH,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        
        url = reverse('meals:meal-list')
        response = authenticated_client.get(url)
        
        assert response.status_code == status.HTTP_200_OK
        assert len(response.data['results']) >= 1

    def test_retrieve_meal(self, authenticated_client, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.DINNER,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        
        url = reverse('meals:meal-detail', kwargs={'pk': meal.id})
        response = authenticated_client.get(url)
        
        assert response.status_code == status.HTTP_200_OK
        assert response.data['id'] == str(meal.id)

    def test_delete_meal(self, authenticated_client, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.SNACK,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        
        url = reverse('meals:meal-detail', kwargs={'pk': meal.id})
        response = authenticated_client.delete(url)
        
        assert response.status_code == status.HTTP_204_NO_CONTENT
        meal.refresh_from_db()
        assert meal.is_deleted is True


@pytest.mark.django_db
class TestMealItemViewSet:
    def test_create_meal_item(self, authenticated_client, user):
        meal = Meal.objects.create(
            user=user,
            category=MealCategoryEnum.BREAKFAST,
            meal_date=timezone.now().date(),
            meal_time=timezone.now().time()
        )
        
        url = reverse('meals:meal-items-list', kwargs={'meal_id': meal.id})
        data = {
            'food_name': 'Banana',
            'portion_grams': 118,
            'calories': 105,
            'protein': 1.3,
            'carbohydrates': 27,
            'fat': 0.4,
            'fiber': 3.1
        }
        
        response = authenticated_client.post(url, data, format='json')
        assert response.status_code == status.HTTP_201_CREATED
        assert MealItem.objects.filter(food_name='Banana').exists()