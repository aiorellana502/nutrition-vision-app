from rest_framework import viewsets, status, filters
from rest_framework.decorators import action
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
from django_filters.rest_framework import DjangoFilterBackend
from django.utils import timezone
from drf_spectacular.utils import extend_schema, OpenApiParameter
from .models import Meal, MealItem, MealCategory
from .serializers import (
    MealSerializer, MealCreateSerializer, MealListSerializer,
    MealItemSerializer, MealItemCreateSerializer, MealItemUpdateSerializer,
    MealCategorySerializer
)
from .services import MealService
from apps.users.permissions import IsOwner
import logging

logger = logging.getLogger(__name__)


class MealCategoryViewSet(viewsets.ReadOnlyModelViewSet):
    queryset = MealCategory.objects.filter(is_active=True)
    serializer_class = MealCategorySerializer
    permission_classes = [IsAuthenticated]


class MealViewSet(viewsets.ModelViewSet):
    permission_classes = [IsAuthenticated, IsOwner]
    filter_backends = [DjangoFilterBackend, filters.SearchFilter, filters.OrderingFilter]
    filterset_fields = ['category', 'meal_date', 'is_analyzed']
    search_fields = ['name', 'notes']
    ordering_fields = ['meal_date', 'meal_time', 'created_at']
    ordering = ['-meal_date', '-meal_time']

    def get_queryset(self):
        return Meal.objects.filter(
            user=self.request.user,
            is_deleted=False
        ).select_related('user').prefetch_related('items', 'photos')

    def get_serializer_class(self):
        if self.action == 'list':
            return MealListSerializer
        elif self.action == 'create':
            return MealCreateSerializer
        return MealSerializer

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)

    @extend_schema(
        parameters=[
            OpenApiParameter(name='date', type=str, description='Date in YYYY-MM-DD format'),
        ],
        responses={200: MealListSerializer(many=True)}
    )
    @action(detail=False, methods=['get'])
    def by_date(self, request):
        """Get meals for a specific date"""
        date_str = request.query_params.get('date')
        if not date_str:
            return Response(
                {'error': {'code': 'missing_parameter', 'detail': 'Date parameter is required'}},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        try:
            from datetime import datetime
            date = datetime.strptime(date_str, '%Y-%m-%d').date()
        except ValueError:
            return Response(
                {'error': {'code': 'invalid_date', 'detail': 'Invalid date format. Use YYYY-MM-DD'}},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        meals = self.get_queryset().filter(meal_date=date)
        serializer = self.get_serializer(meals, many=True)
        return Response(serializer.data)

    @extend_schema(
        parameters=[
            OpenApiParameter(name='date', type=str, description='Date in YYYY-MM-DD format'),
        ],
        responses={200: {
            'type': 'object',
            'properties': {
                'date': {'type': 'string'},
                'total_meals': {'type': 'integer'},
                'total_calories': {'type': 'number'},
                'total_protein': {'type': 'number'},
                'total_carbs': {'type': 'number'},
                'total_fat': {'type': 'number'},
                'total_fiber': {'type': 'number'},
            }
        }}
    )
    @action(detail=False, methods=['get'])
    def daily_summary(self, request):
        """Get daily nutrition summary"""
        date_str = request.query_params.get('date', timezone.now().date().isoformat())
        
        try:
            from datetime import datetime
            date = datetime.strptime(date_str, '%Y-%m-%d').date()
        except ValueError:
            return Response(
                {'error': {'code': 'invalid_date', 'detail': 'Invalid date format. Use YYYY-MM-DD'}},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        summary = MealService.get_daily_summary(request.user, date)
        return Response(summary)

    def destroy(self, request, *args, **kwargs):
        """Soft delete a meal"""
        meal = self.get_object()
        MealService.delete_meal(meal)
        return Response(status=status.HTTP_204_NO_CONTENT)


class MealItemViewSet(viewsets.ModelViewSet):
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        meal_id = self.kwargs.get('meal_id')
        return MealItem.objects.filter(
            meal_id=meal_id,
            meal__user=self.request.user,
            is_deleted=False
        )

    def get_serializer_class(self):
        if self.action == 'create':
            return MealItemCreateSerializer
        elif self.action in ['update', 'partial_update']:
            return MealItemUpdateSerializer
        return MealItemSerializer

    def perform_create(self, serializer):
        meal_id = self.kwargs.get('meal_id')
        try:
            meal = Meal.objects.get(id=meal_id, user=self.request.user)
        except Meal.DoesNotExist:
            raise ValueError("Meal not found")
        
        item = serializer.save(meal=meal)
        meal.recalculate_totals()

    def perform_update(self, serializer):
        item = serializer.save()
        item.meal.recalculate_totals()

    def destroy(self, request, *args, **kwargs):
        """Soft delete a meal item"""
        item = self.get_object()
        item.soft_delete()
        item.meal.recalculate_totals()
        return Response(status=status.HTTP_204_NO_CONTENT)