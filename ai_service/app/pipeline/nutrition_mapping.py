from typing import List, Dict
from app.config import settings
import logging
import time

logger = logging.getLogger(__name__)


class NutritionMapper:
    """
    Stage 5: Nutrition Mapping
    
    MOCK IMPLEMENTATION - Ready for real database integration
    
    Real implementation would use:
    - USDA FoodData Central API
    - Local nutrition database
    - Custom food database with regional foods
    """
    
    # MOCK nutrition database (per 100g)
    NUTRITION_DB = {
        'grilled chicken breast': {
            'calories': 165,
            'protein': 31.0,
            'carbohydrates': 0.0,
            'fat': 3.6,
            'fiber': 0.0
        },
        'brown rice': {
            'calories': 112,
            'protein': 2.3,
            'carbohydrates': 24.0,
            'fat': 0.9,
            'fiber': 1.8
        },
        'steamed broccoli': {
            'calories': 35,
            'protein': 2.4,
            'carbohydrates': 7.2,
            'fat': 0.4,
            'fiber': 3.3
        },
        'mixed green salad': {
            'calories': 15,
            'protein': 1.4,
            'carbohydrates': 2.9,
            'fat': 0.2,
            'fiber': 1.5
        },
        'apple': {
            'calories': 52,
            'protein': 0.3,
            'carbohydrates': 14.0,
            'fat': 0.2,
            'fiber': 2.4
        },
        'banana': {
            'calories': 89,
            'protein': 1.1,
            'carbohydrates': 23.0,
            'fat': 0.3,
            'fiber': 2.6
        },
    }
    
    def map(self, classifications: List[Dict], portions: List[Dict]) -> List[Dict]:
        """
        Map food items to nutrition data and calculate for portions
        """
        logger.info(f"Running nutrition mapping on {len(classifications)} items (MOCK)")
        
        if settings.USE_MOCK_MODELS:
            time.sleep(settings.MOCK_PROCESSING_DELAY * 0.2)
        
        nutrition_data = []
        
        for portion in portions:
            nutrition = self._map_nutrition(portion)
            nutrition_data.append(nutrition)
        
        return nutrition_data
    
    def _map_nutrition(self, portion: Dict) -> Dict:
        """
        MOCK: Map nutrition data for a single portion
        """
        food_name_normalized = portion['food_name'].lower()
        portion_grams = portion['portion_grams']
        
        # Get nutrition per 100g
        nutrition_per_100g = self.NUTRITION_DB.get(
            food_name_normalized,
            {
                'calories': 100,
                'protein': 5.0,
                'carbohydrates': 15.0,
                'fat': 3.0,
                'fiber': 2.0
            }
        )
        
        # Calculate for actual portion
        multiplier = portion_grams / 100.0
        
        return {
            'segment_id': portion['segment_id'],
            'food_name': portion['food_name'],
            'food_name_normalized': food_name_normalized,
            'portion_grams': portion_grams,
            'portion_description': portion['portion_description'],
            
            # Nutrition for this portion
            'calories': round(nutrition_per_100g['calories'] * multiplier, 1),
            'protein': round(nutrition_per_100g['protein'] * multiplier, 1),
            'carbohydrates': round(nutrition_per_100g['carbohydrates'] * multiplier, 1),
            'fat': round(nutrition_per_100g['fat'] * multiplier, 1),
            'fiber': round(nutrition_per_100g['fiber'] * multiplier, 1),
            
            # Nutrition per 100g (for reference)
            'calories_per_100g': nutrition_per_100g['calories'],
            'protein_per_100g': nutrition_per_100g['protein'],
            'carbohydrates_per_100g': nutrition_per_100g['carbohydrates'],
            'fat_per_100g': nutrition_per_100g['fat'],
            'fiber_per_100g': nutrition_per_100g['fiber'],
            
            'nutrition_source': 'mock_database',
            'nutrition_confidence': 0.90
        }


"""
INTEGRATION NOTES for real nutrition database:

Replace _map_nutrition with real database lookup:

import requests
from databases import Database

class NutritionMapper:
    def __init__(self):
        self.db = Database("postgresql://...")
        self.usda_api_key = "YOUR_API_KEY"
        self.cache = {}
    
    async def _map_nutrition(self, portion: Dict) -> Dict:
        food_name = portion['food_name']
        
        # Try local database first
        nutrition = await self._lookup_local_db(food_name)
        
        # Fall back to USDA API
        if not nutrition:
            nutrition = await self._lookup_usda_api(food_name)
        
        # Calculate for portion
        multiplier = portion['portion_grams'] / 100.0
        
        return {
            'segment_id': portion['segment_id'],
            'food_name': portion['food_name'],
            'portion_grams': portion['portion_grams'],
            'calories': nutrition['calories'] * multiplier,
            'protein': nutrition['protein'] * multiplier,
            'carbohydrates': nutrition['carbs'] * multiplier,
            'fat': nutrition['fat'] * multiplier,
            'fiber': nutrition['fiber'] * multiplier,
            'nutrition_source': nutrition['source']
        }
    
    async def _lookup_usda_api(self, food_name: str) -> Dict:
        url = f"https://api.nal.usda.gov/fdc/v1/foods/search"
        params = {
            'api_key': self.usda_api_key,
            'query': food_name
        }
        response = requests.get(url, params=params)
        data = response.json()
        
        # Parse USDA response
        return parse_usda_nutrition(data)
"""