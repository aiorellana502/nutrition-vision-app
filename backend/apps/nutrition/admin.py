from django.contrib import admin
from .models import FoodCatalog, NutritionSource, NutritionSnapshot


@admin.register(NutritionSource)
class NutritionSourceAdmin(admin.ModelAdmin):
    list_display = ['name', 'source_type', 'version', 'is_active', 'created_at']
    list_filter = ['source_type', 'is_active', 'created_at']
    search_fields = ['name', 'description']
    readonly_fields = ['created_at', 'updated_at']


@admin.register(FoodCatalog)
class FoodCatalogAdmin(admin.ModelAdmin):
    list_display = ['food_name', 'food_category', 'calories_per_100g', 'is_verified', 'is_active', 'nutrition_source']
    list_filter = ['food_category', 'is_verified', 'is_active', 'nutrition_source']
    search_fields = ['food_name', 'food_name_normalized', 'external_id']
    readonly_fields = ['created_at', 'updated_at']
    
    fieldsets = (
        ('Basic Info', {
            'fields': ('food_name', 'food_name_normalized', 'food_category', 'aliases')
        }),
        ('Nutrition (per 100g)', {
            'fields': ('calories_per_100g', 'protein_per_100g', 'carbohydrates_per_100g', 'fat_per_100g', 'fiber_per_100g')
        }),
        ('Source', {
            'fields': ('nutrition_source', 'external_id')
        }),
        ('Status', {
            'fields': ('is_verified', 'is_active')
        }),
        ('Metadata', {
            'fields': ('metadata', 'created_at', 'updated_at'),
            'classes': ('collapse',)
        }),
    )


@admin.register(NutritionSnapshot)
class NutritionSnapshotAdmin(admin.ModelAdmin):
    list_display = ['food_name', 'calories_per_100g', 'protein_per_100g', 'nutrition_source', 'created_at']
    list_filter = ['nutrition_source', 'created_at']
    search_fields = ['food_name']
    readonly_fields = ['created_at']
    
    def has_add_permission(self, request):
        return False
    
    def has_change_permission(self, request, obj=None):
        return False