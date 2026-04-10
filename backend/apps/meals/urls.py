from django.urls import path, include
from rest_framework.routers import DefaultRouter
from rest_framework_nested import routers
from .views import MealViewSet, MealItemViewSet, MealCategoryViewSet

router = DefaultRouter()
router.register(r'categories', MealCategoryViewSet, basename='meal-category')
router.register(r'', MealViewSet, basename='meal')

meals_router = routers.NestedDefaultRouter(router, r'', lookup='meal')
meals_router.register(r'items', MealItemViewSet, basename='meal-items')

app_name = 'meals'

urlpatterns = [
    path('', include(router.urls)),
    path('', include(meals_router.urls)),
]