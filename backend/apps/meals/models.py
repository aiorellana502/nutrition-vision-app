from django.db import models
from django.contrib.auth import get_user_model
from core.mixins import UUIDMixin, TimestampMixin, SoftDeleteMixin
from core.utils import generate_upload_path
from .enums import MealCategoryEnum, MealItemSourceEnum

User = get_user_model()


class MealCategory(UUIDMixin, TimestampMixin):
    name = models.CharField(max_length=50, unique=True)
    display_name = models.CharField(max_length=100)
    description = models.TextField(blank=True)
    icon = models.CharField(max_length=50, blank=True)
    is_active = models.BooleanField(default=True)
    sort_order = models.IntegerField(default=0)

    class Meta:
        db_table = 'meal_categories'
        verbose_name = 'Meal Category'
        verbose_name_plural = 'Meal Categories'
        ordering = ['sort_order', 'display_name']

    def __str__(self):
        return self.display_name


class Meal(UUIDMixin, TimestampMixin, SoftDeleteMixin):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='meals')
    category = models.CharField(max_length=20, choices=MealCategoryEnum.choices)
    meal_date = models.DateField()
    meal_time = models.TimeField()
    name = models.CharField(max_length=255, blank=True)
    notes = models.TextField(blank=True)
    
    total_calories = models.FloatField(default=0.0)
    total_protein = models.FloatField(default=0.0)
    total_carbs = models.FloatField(default=0.0)
    total_fat = models.FloatField(default=0.0)
    total_fiber = models.FloatField(default=0.0)
    
    is_analyzed = models.BooleanField(default=False)
    is_manually_corrected = models.BooleanField(default=False)
    
    analysis_job = models.ForeignKey(
        'analysis.InferenceJob',
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='meals'
    )

    class Meta:
        db_table = 'meals'
        verbose_name = 'Meal'
        verbose_name_plural = 'Meals'
        ordering = ['-meal_date', '-meal_time']
        indexes = [
            models.Index(fields=['user', 'meal_date']),
            models.Index(fields=['user', 'category']),
            models.Index(fields=['-meal_date', '-meal_time']),
        ]

    def __str__(self):
        return f"{self.user.email} - {self.get_category_display()} on {self.meal_date}"

    def recalculate_totals(self):
        """Recalculate total nutrition from all meal items"""
        items = self.items.filter(is_deleted=False)
        
        self.total_calories = sum(item.calories for item in items)
        self.total_protein = sum(item.protein for item in items)
        self.total_carbs = sum(item.carbohydrates for item in items)
        self.total_fat = sum(item.fat for item in items)
        self.total_fiber = sum(item.fiber for item in items)
        
        self.save()


class MealPhoto(UUIDMixin, TimestampMixin):
    meal = models.ForeignKey(Meal, on_delete=models.CASCADE, related_name='photos')
    image = models.ImageField(upload_to=generate_upload_path)
    original_filename = models.CharField(max_length=255)
    file_size = models.IntegerField(help_text='File size in bytes')
    width = models.IntegerField(null=True, blank=True)
    height = models.IntegerField(null=True, blank=True)
    is_primary = models.BooleanField(default=False)

    class Meta:
        db_table = 'meal_photos'
        verbose_name = 'Meal Photo'
        verbose_name_plural = 'Meal Photos'
        ordering = ['-is_primary', '-created_at']

    def __str__(self):
        return f"Photo for {self.meal}"

    def save(self, *args, **kwargs):
        if self.is_primary:
            MealPhoto.objects.filter(meal=self.meal, is_primary=True).update(is_primary=False)
        super().save(*args, **kwargs)


class MealItem(UUIDMixin, TimestampMixin, SoftDeleteMixin):
    meal = models.ForeignKey(Meal, on_delete=models.CASCADE, related_name='items')
    food_name = models.CharField(max_length=255)
    food_name_normalized = models.CharField(max_length=255, blank=True)
    
    portion_grams = models.FloatField(help_text='Portion size in grams')
    portion_description = models.CharField(max_length=255, blank=True)
    
    calories = models.FloatField(default=0.0)
    protein = models.FloatField(default=0.0)
    carbohydrates = models.FloatField(default=0.0)
    fat = models.FloatField(default=0.0)
    fiber = models.FloatField(default=0.0)
    
    source = models.CharField(
        max_length=20,
        choices=MealItemSourceEnum.choices,
        default=MealItemSourceEnum.AI_DETECTED
    )
    confidence_score = models.FloatField(null=True, blank=True)
    
    nutrition_snapshot = models.ForeignKey(
        'nutrition.NutritionSnapshot',
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='meal_items'
    )
    
    metadata = models.JSONField(default=dict, blank=True)
    
    order = models.IntegerField(default=0)

    class Meta:
        db_table = 'meal_items'
        verbose_name = 'Meal Item'
        verbose_name_plural = 'Meal Items'
        ordering = ['order', 'created_at']

    def __str__(self):
        return f"{self.food_name} ({self.portion_grams}g) - {self.calories} cal"

    def save(self, *args, **kwargs):
        if not self.food_name_normalized:
            self.food_name_normalized = self.food_name.lower().strip()
        super().save(*args, **kwargs)


class UserCorrection(UUIDMixin, TimestampMixin):
    meal_item = models.ForeignKey(MealItem, on_delete=models.CASCADE, related_name='corrections')
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='corrections')
    
    field_name = models.CharField(max_length=50)
    old_value = models.CharField(max_length=500)
    new_value = models.CharField(max_length=500)
    
    reason = models.TextField(blank=True)

    class Meta:
        db_table = 'user_corrections'
        verbose_name = 'User Correction'
        verbose_name_plural = 'User Corrections'
        ordering = ['-created_at']

    def __str__(self):
        return f"Correction on {self.meal_item.food_name} by {self.user.email}"