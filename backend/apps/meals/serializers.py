from rest_framework import serializers
from .models import Meal, MealPhoto, MealItem, MealCategory, UserCorrection
from .enums import MealCategoryEnum, MealItemSourceEnum


class MealCategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = MealCategory
        fields = ['id', 'name', 'display_name', 'description', 'icon', 'sort_order']


class MealItemSerializer(serializers.ModelSerializer):
    class Meta:
        model = MealItem
        fields = [
            'id', 'food_name', 'food_name_normalized', 'portion_grams',
            'portion_description', 'calories', 'protein', 'carbohydrates',
            'fat', 'fiber', 'source', 'confidence_score', 'metadata',
            'order', 'created_at', 'updated_at'
        ]
        read_only_fields = ['id', 'food_name_normalized', 'created_at', 'updated_at']


class MealItemCreateSerializer(serializers.ModelSerializer):
    class Meta:
        model = MealItem
        fields = [
            'food_name', 'portion_grams', 'portion_description',
            'calories', 'protein', 'carbohydrates', 'fat', 'fiber', 'order'
        ]

    def create(self, validated_data):
        validated_data['source'] = MealItemSourceEnum.MANUAL_ADDED
        return super().create(validated_data)


class MealItemUpdateSerializer(serializers.ModelSerializer):
    class Meta:
        model = MealItem
        fields = [
            'food_name', 'portion_grams', 'portion_description',
            'calories', 'protein', 'carbohydrates', 'fat', 'fiber'
        ]

    def update(self, instance, validated_data):
        user = self.context['request'].user
        
        for field_name, new_value in validated_data.items():
            old_value = getattr(instance, field_name)
            if old_value != new_value:
                UserCorrection.objects.create(
                    meal_item=instance,
                    user=user,
                    field_name=field_name,
                    old_value=str(old_value),
                    new_value=str(new_value)
                )
        
        if instance.source == MealItemSourceEnum.AI_DETECTED:
            instance.source = MealItemSourceEnum.MANUAL_CORRECTED
        
        instance = super().update(instance, validated_data)
        
        instance.meal.is_manually_corrected = True
        instance.meal.recalculate_totals()
        
        return instance


class MealPhotoSerializer(serializers.ModelSerializer):
    image_url = serializers.SerializerMethodField()

    class Meta:
        model = MealPhoto
        fields = [
            'id', 'image', 'image_url', 'original_filename',
            'file_size', 'width', 'height', 'is_primary', 'created_at'
        ]
        read_only_fields = ['id', 'file_size', 'width', 'height', 'created_at']

    def get_image_url(self, obj):
        if obj.image:
            return obj.image.url
        return None


class MealSerializer(serializers.ModelSerializer):
    items = MealItemSerializer(many=True, read_only=True)
    photos = MealPhotoSerializer(many=True, read_only=True)
    category_display = serializers.CharField(source='get_category_display', read_only=True)

    class Meta:
        model = Meal
        fields = [
            'id', 'category', 'category_display', 'meal_date', 'meal_time',
            'name', 'notes', 'total_calories', 'total_protein', 'total_carbs',
            'total_fat', 'total_fiber', 'is_analyzed', 'is_manually_corrected',
            'items', 'photos', 'created_at', 'updated_at'
        ]
        read_only_fields = [
            'id', 'total_calories', 'total_protein', 'total_carbs',
            'total_fat', 'total_fiber', 'is_analyzed', 'is_manually_corrected',
            'created_at', 'updated_at'
        ]


class MealCreateSerializer(serializers.ModelSerializer):
    class Meta:
        model = Meal
        fields = ['category', 'meal_date', 'meal_time', 'name', 'notes']

    def validate_category(self, value):
        if value not in dict(MealCategoryEnum.choices):
            raise serializers.ValidationError(f"Invalid category. Choose from: {', '.join(dict(MealCategoryEnum.choices).keys())}")
        return value


class MealListSerializer(serializers.ModelSerializer):
    category_display = serializers.CharField(source='get_category_display', read_only=True)
    item_count = serializers.SerializerMethodField()
    primary_photo = serializers.SerializerMethodField()

    class Meta:
        model = Meal
        fields = [
            'id', 'category', 'category_display', 'meal_date', 'meal_time',
            'name', 'total_calories', 'is_analyzed', 'is_manually_corrected',
            'item_count', 'primary_photo', 'created_at'
        ]

    def get_item_count(self, obj):
        return obj.items.filter(is_deleted=False).count()

    def get_primary_photo(self, obj):
        primary_photo = obj.photos.filter(is_primary=True).first()
        if primary_photo:
            return MealPhotoSerializer(primary_photo).data
        first_photo = obj.photos.first()
        if first_photo:
            return MealPhotoSerializer(first_photo).data
        return None


class UserCorrectionSerializer(serializers.ModelSerializer):
    class Meta:
        model = UserCorrection
        fields = [
            'id', 'meal_item', 'field_name', 'old_value',
            'new_value', 'reason', 'created_at'
        ]
        read_only_fields = ['id', 'created_at']