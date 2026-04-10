from rest_framework import serializers
from .models import FoodCatalog, NutritionSource, NutritionSnapshot


class NutritionSourceSerializer(serializers.ModelSerializer):
    class Meta:
        model = NutritionSource
        fields = ['id', 'name', 'source_type', 'version', 'description', 'is_active']


class FoodCatalogSerializer(serializers.ModelSerializer):
    nutrition_source = NutritionSourceSerializer(read_only=True)

    class Meta:
        model = FoodCatalog
        fields = [
            'id', 'food_name', 'food_category', 'calories_per_100g',
            'protein_per_100g', 'carbohydrates_per_100g', 'fat_per_100g',
            'fiber_per_100g', 'nutrition_source', 'is_verified', 'aliases'
        ]


class NutritionSnapshotSerializer(serializers.ModelSerializer):
    class Meta:
        model = NutritionSnapshot
        fields = [
            'id', 'food_name', 'calories_per_100g', 'protein_per_100g',
            'carbohydrates_per_100g', 'fat_per_100g', 'fiber_per_100g',
            'created_at'
        ]