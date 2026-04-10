from django.contrib import admin
from .models import Meal, MealItem, MealPhoto, MealCategory, UserCorrection


@admin.register(MealCategory)
class MealCategoryAdmin(admin.ModelAdmin):
    list_display = ['display_name', 'name', 'is_active', 'sort_order', 'created_at']
    list_filter = ['is_active']
    search_fields = ['name', 'display_name']
    ordering = ['sort_order', 'display_name']


class MealItemInline(admin.TabularInline):
    model = MealItem
    extra = 0
    fields = ['food_name', 'portion_grams', 'calories', 'protein', 'carbohydrates', 'fat', 'source', 'confidence_score']
    readonly_fields = ['source', 'confidence_score']


class MealPhotoInline(admin.TabularInline):
    model = MealPhoto
    extra = 0
    fields = ['image', 'is_primary', 'file_size', 'width', 'height']
    readonly_fields = ['file_size', 'width', 'height']


@admin.register(Meal)
class MealAdmin(admin.ModelAdmin):
    list_display = ['user', 'category', 'meal_date', 'meal_time', 'total_calories', 'is_analyzed', 'is_manually_corrected', 'created_at']
    list_filter = ['category', 'is_analyzed', 'is_manually_corrected', 'meal_date', 'created_at']
    search_fields = ['user__email', 'name', 'notes']
    readonly_fields = ['total_calories', 'total_protein', 'total_carbs', 'total_fat', 'total_fiber', 'created_at', 'updated_at']
    date_hierarchy = 'meal_date'
    inlines = [MealPhotoInline, MealItemInline]
    
    fieldsets = (
        ('Basic Info', {
            'fields': ('user', 'category', 'meal_date', 'meal_time', 'name', 'notes')
        }),
        ('Nutrition Totals', {
            'fields': ('total_calories', 'total_protein', 'total_carbs', 'total_fat', 'total_fiber')
        }),
        ('Analysis Info', {
            'fields': ('is_analyzed', 'is_manually_corrected', 'analysis_job')
        }),
        ('Metadata', {
            'fields': ('created_at', 'updated_at', 'is_deleted', 'deleted_at')
        }),
    )


@admin.register(MealItem)
class MealItemAdmin(admin.ModelAdmin):
    list_display = ['meal', 'food_name', 'portion_grams', 'calories', 'source', 'confidence_score', 'created_at']
    list_filter = ['source', 'created_at']
    search_fields = ['food_name', 'meal__user__email']
    readonly_fields = ['created_at', 'updated_at']


@admin.register(MealPhoto)
class MealPhotoAdmin(admin.ModelAdmin):
    list_display = ['meal', 'original_filename', 'file_size', 'is_primary', 'created_at']
    list_filter = ['is_primary', 'created_at']
    search_fields = ['meal__user__email', 'original_filename']
    readonly_fields = ['file_size', 'width', 'height', 'created_at']


@admin.register(UserCorrection)
class UserCorrectionAdmin(admin.ModelAdmin):
    list_display = ['user', 'meal_item', 'field_name', 'old_value', 'new_value', 'created_at']
    list_filter = ['field_name', 'created_at']
    search_fields = ['user__email', 'meal_item__food_name']
    readonly_fields = ['created_at']