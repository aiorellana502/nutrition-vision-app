from rest_framework import viewsets, filters
from rest_framework.decorators import action
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
from django_filters.rest_framework import DjangoFilterBackend
from .models import FoodCatalog, NutritionSource
from .serializers import FoodCatalogSerializer, NutritionSourceSerializer
from .services import NutritionService


class FoodCatalogViewSet(viewsets.ReadOnlyModelViewSet):
    queryset = FoodCatalog.objects.filter(is_active=True).select_related('nutrition_source')
    serializer_class = FoodCatalogSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [DjangoFilterBackend, filters.SearchFilter]
    search_fields = ['food_name', 'food_name_normalized', 'food_category']
    filterset_fields = ['food_category', 'is_verified']

    @action(detail=False, methods=['get'])
    def search(self, request):
        """Search for foods by name"""
        query = request.query_params.get('q', '')
        limit = int(request.query_params.get('limit', 10))
        
        if not query:
            return Response({'results': []})
        
        foods = NutritionService.search_food(query, limit=limit)
        serializer = self.get_serializer(foods, many=True)
        
        return Response({'results': serializer.data})


class NutritionSourceViewSet(viewsets.ReadOnlyModelViewSet):
    queryset = NutritionSource.objects.filter(is_active=True)
    serializer_class = NutritionSourceSerializer
    permission_classes = [IsAuthenticated]