from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import FoodCatalogViewSet, NutritionSourceViewSet

router = DefaultRouter()
router.register(r'foods', FoodCatalogViewSet, basename='food')
router.register(r'sources', NutritionSourceViewSet, basename='nutrition-source')

app_name = 'nutrition'

urlpatterns = [
    path('', include(router.urls)),
]