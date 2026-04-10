import logging
from django.db import transaction
from django.utils import timezone
from .models import Meal, MealItem, MealPhoto
from .enums import MealItemSourceEnum

logger = logging.getLogger(__name__)


class MealService:
    @staticmethod
    def create_meal_from_analysis(user, category, meal_date, meal_time, analysis_result, photo_file=None):
        """
        Create a meal with items from analysis result
        """
        with transaction.atomic():
            meal = Meal.objects.create(
                user=user,
                category=category,
                meal_date=meal_date,
                meal_time=meal_time,
                is_analyzed=True
            )

            if photo_file:
                MealPhoto.objects.create(
                    meal=meal,
                    image=photo_file,
                    original_filename=photo_file.name,
                    file_size=photo_file.size,
                    is_primary=True
                )

            for idx, item_data in enumerate(analysis_result.get('detected_items', [])):
                MealItem.objects.create(
                    meal=meal,
                    food_name=item_data.get('food_name'),
                    portion_grams=item_data.get('portion_grams', 0),
                    calories=item_data.get('calories', 0),
                    protein=item_data.get('protein', 0),
                    carbohydrates=item_data.get('carbohydrates', 0),
                    fat=item_data.get('fat', 0),
                    fiber=item_data.get('fiber', 0),
                    source=MealItemSourceEnum.AI_DETECTED,
                    confidence_score=item_data.get('confidence_score'),
                    metadata=item_data.get('metadata', {}),
                    order=idx
                )

            meal.recalculate_totals()
            
            logger.info(f"Created meal {meal.id} with {meal.items.count()} items for user {user.email}")
            
            return meal

    @staticmethod
    def update_meal_items(meal, items_data):
        """
        Update meal items and recalculate totals
        """
        with transaction.atomic():
            existing_item_ids = [item.get('id') for item in items_data if item.get('id')]
            
            meal.items.exclude(id__in=existing_item_ids).update(is_deleted=True)
            
            for item_data in items_data:
                item_id = item_data.get('id')
                if item_id:
                    MealItem.objects.filter(id=item_id, meal=meal).update(**item_data)
                else:
                    MealItem.objects.create(meal=meal, **item_data)
            
            meal.recalculate_totals()
            
            logger.info(f"Updated meal {meal.id} items")
            
            return meal

    @staticmethod
    def delete_meal(meal):
        """
        Soft delete a meal and its items
        """
        with transaction.atomic():
            meal.soft_delete()
            meal.items.update(is_deleted=True)
            
            logger.info(f"Soft deleted meal {meal.id}")
            
            return meal

    @staticmethod
    def get_user_meals_by_date_range(user, start_date, end_date, category=None):
        """
        Get user meals within date range
        """
        queryset = Meal.objects.filter(
            user=user,
            meal_date__gte=start_date,
            meal_date__lte=end_date,
            is_deleted=False
        )
        
        if category:
            queryset = queryset.filter(category=category)
        
        return queryset.select_related('user').prefetch_related('items', 'photos')

    @staticmethod
    def get_daily_summary(user, date):
        """
        Get daily nutrition summary
        """
        meals = Meal.objects.filter(
            user=user,
            meal_date=date,
            is_deleted=False
        )
        
        summary = {
            'date': date,
            'total_meals': meals.count(),
            'total_calories': sum(meal.total_calories for meal in meals),
            'total_protein': sum(meal.total_protein for meal in meals),
            'total_carbs': sum(meal.total_carbs for meal in meals),
            'total_fat': sum(meal.total_fat for meal in meals),
            'total_fiber': sum(meal.total_fiber for meal in meals),
            'meals_by_category': {}
        }
        
        for meal in meals:
            category = meal.category
            if category not in summary['meals_by_category']:
                summary['meals_by_category'][category] = {
                    'count': 0,
                    'calories': 0
                }
            summary['meals_by_category'][category]['count'] += 1
            summary['meals_by_category'][category]['calories'] += meal.total_calories
        
        return summary