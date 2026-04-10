import logging
from .models import FoodCatalog, NutritionSnapshot

logger = logging.getLogger(__name__)


class NutritionService:
    @staticmethod
    def search_food(query, limit=10):
        """Search for foods in the catalog"""
        normalized_query = query.lower().strip()
        
        foods = FoodCatalog.objects.filter(
            food_name_normalized__icontains=normalized_query,
            is_active=True
        ).select_related('nutrition_source')[:limit]
        
        return foods

    @staticmethod
    def get_or_create_snapshot(food_name, nutrition_data=None):
        """
        Get existing food from catalog and create snapshot,
        or create new catalog entry and snapshot if not found
        """
        food_name_normalized = food_name.lower().strip()
        
        try:
            food_catalog = FoodCatalog.objects.get(
                food_name_normalized=food_name_normalized,
                is_active=True
            )
            snapshot = NutritionSnapshot.create_from_catalog(food_catalog)
            logger.info(f"Created snapshot from existing catalog entry: {food_name}")
            return snapshot
            
        except FoodCatalog.DoesNotExist:
            if nutrition_data:
                snapshot = NutritionSnapshot.objects.create(
                    food_name=food_name,
                    calories_per_100g=nutrition_data.get('calories_per_100g', 0),
                    protein_per_100g=nutrition_data.get('protein_per_100g', 0),
                    carbohydrates_per_100g=nutrition_data.get('carbohydrates_per_100g', 0),
                    fat_per_100g=nutrition_data.get('fat_per_100g', 0),
                    fiber_per_100g=nutrition_data.get('fiber_per_100g', 0),
                )
                logger.info(f"Created new snapshot without catalog entry: {food_name}")
                return snapshot
            
            logger.warning(f"Food not found in catalog and no nutrition data provided: {food_name}")
            return None

    @staticmethod
    def calculate_nutrition_for_portion(food_catalog, grams):
        """Calculate nutrition values for a specific portion size"""
        return food_catalog.calculate_nutrition(grams)