from django.db import models


class MealCategoryEnum(models.TextChoices):
    BREAKFAST = 'breakfast', 'Breakfast'
    LUNCH = 'lunch', 'Lunch'
    DINNER = 'dinner', 'Dinner'
    SNACK = 'snack', 'Snack'
    OTHER = 'other', 'Other'


class MealItemSourceEnum(models.TextChoices):
    AI_DETECTED = 'ai_detected', 'AI Detected'
    MANUAL_ADDED = 'manual_added', 'Manually Added'
    MANUAL_CORRECTED = 'manual_corrected', 'Manually Corrected'