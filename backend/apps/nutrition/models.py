from django.db import models
from core.mixins import UUIDMixin, TimestampMixin


class NutritionSource(UUIDMixin, TimestampMixin):
    SOURCE_TYPE_CHOICES = [
        ('usda', 'USDA FoodData Central'),
        ('local', 'Local Database'),
        ('manual', 'Manual Entry'),
        ('api', 'Third Party API'),
        ('calculated', 'Calculated'),
    ]

    name = models.CharField(max_length=255)
    source_type = models.CharField(max_length=20, choices=SOURCE_TYPE_CHOICES)
    version = models.CharField(max_length=50, blank=True)
    url = models.URLField(blank=True)
    description = models.TextField(blank=True)
    is_active = models.BooleanField(default=True)
    metadata = models.JSONField(default=dict, blank=True)

    class Meta:
        db_table = 'nutrition_sources'
        verbose_name = 'Nutrition Source'
        verbose_name_plural = 'Nutrition Sources'
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.name} ({self.get_source_type_display()})"


class FoodCatalog(UUIDMixin, TimestampMixin):
    food_name = models.CharField(max_length=255)
    food_name_normalized = models.CharField(max_length=255, db_index=True)
    food_category = models.CharField(max_length=100, blank=True)
    
    calories_per_100g = models.FloatField()
    protein_per_100g = models.FloatField(default=0.0)
    carbohydrates_per_100g = models.FloatField(default=0.0)
    fat_per_100g = models.FloatField(default=0.0)
    fiber_per_100g = models.FloatField(default=0.0)
    
    nutrition_source = models.ForeignKey(
        NutritionSource,
        on_delete=models.SET_NULL,
        null=True,
        related_name='foods'
    )
    
    external_id = models.CharField(max_length=255, blank=True)
    aliases = models.JSONField(default=list, blank=True)
    metadata = models.JSONField(default=dict, blank=True)
    
    is_verified = models.BooleanField(default=False)
    is_active = models.BooleanField(default=True)

    class Meta:
        db_table = 'food_catalog'
        verbose_name = 'Food Catalog Entry'
        verbose_name_plural = 'Food Catalog'
        ordering = ['food_name']
        indexes = [
            models.Index(fields=['food_name_normalized']),
            models.Index(fields=['food_category']),
        ]

    def __str__(self):
        return self.food_name

    def save(self, *args, **kwargs):
        if not self.food_name_normalized:
            self.food_name_normalized = self.food_name.lower().strip()
        super().save(*args, **kwargs)

    def calculate_nutrition(self, grams):
        """Calculate nutrition for a given portion in grams"""
        multiplier = grams / 100.0
        return {
            'calories': self.calories_per_100g * multiplier,
            'protein': self.protein_per_100g * multiplier,
            'carbohydrates': self.carbohydrates_per_100g * multiplier,
            'fat': self.fat_per_100g * multiplier,
            'fiber': self.fiber_per_100g * multiplier,
        }


class NutritionSnapshot(UUIDMixin, TimestampMixin):
    """
    Immutable snapshot of nutrition data used at the time of analysis.
    This preserves historical accuracy even if the catalog is updated.
    """
    food_catalog = models.ForeignKey(
        FoodCatalog,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='snapshots'
    )
    
    food_name = models.CharField(max_length=255)
    
    calories_per_100g = models.FloatField()
    protein_per_100g = models.FloatField()
    carbohydrates_per_100g = models.FloatField()
    fat_per_100g = models.FloatField()
    fiber_per_100g = models.FloatField()
    
    nutrition_source = models.ForeignKey(
        NutritionSource,
        on_delete=models.SET_NULL,
        null=True,
        related_name='snapshots'
    )
    
    snapshot_metadata = models.JSONField(default=dict, blank=True)

    class Meta:
        db_table = 'nutrition_snapshots'
        verbose_name = 'Nutrition Snapshot'
        verbose_name_plural = 'Nutrition Snapshots'
        ordering = ['-created_at']

    def __str__(self):
        return f"Snapshot: {self.food_name}"

    @classmethod
    def create_from_catalog(cls, food_catalog):
        """Create a snapshot from a food catalog entry"""
        return cls.objects.create(
            food_catalog=food_catalog,
            food_name=food_catalog.food_name,
            calories_per_100g=food_catalog.calories_per_100g,
            protein_per_100g=food_catalog.protein_per_100g,
            carbohydrates_per_100g=food_catalog.carbohydrates_per_100g,
            fat_per_100g=food_catalog.fat_per_100g,
            fiber_per_100g=food_catalog.fiber_per_100g,
            nutrition_source=food_catalog.nutrition_source,
            snapshot_metadata={
                'catalog_id': str(food_catalog.id),
                'snapshot_date': food_catalog.updated_at.isoformat() if food_catalog.updated_at else None
            }
        )