// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detected_food.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DetectedFoodImpl _$$DetectedFoodImplFromJson(Map<String, dynamic> json) =>
    _$DetectedFoodImpl(
      foodName: json['food_name'] as String,
      foodNameNormalized: json['food_name_normalized'] as String,
      portionGrams: (json['portion_grams'] as num).toDouble(),
      portionDescription: json['portion_description'] as String?,
      calories: (json['calories'] as num).toDouble(),
      protein: (json['protein'] as num).toDouble(),
      carbohydrates: (json['carbohydrates'] as num).toDouble(),
      fat: (json['fat'] as num).toDouble(),
      fiber: (json['fiber'] as num).toDouble(),
      caloriesPer100g: (json['calories_per_100g'] as num).toDouble(),
      proteinPer100g: (json['protein_per_100g'] as num).toDouble(),
      carbohydratesPer100g: (json['carbohydrates_per_100g'] as num).toDouble(),
      fatPer100g: (json['fat_per_100g'] as num).toDouble(),
      fiberPer100g: (json['fiber_per_100g'] as num).toDouble(),
      confidenceScore: (json['confidence_score'] as num).toDouble(),
      boundingBox: json['bounding_box'] as Map<String, dynamic>?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$DetectedFoodImplToJson(_$DetectedFoodImpl instance) =>
    <String, dynamic>{
      'food_name': instance.foodName,
      'food_name_normalized': instance.foodNameNormalized,
      'portion_grams': instance.portionGrams,
      'portion_description': instance.portionDescription,
      'calories': instance.calories,
      'protein': instance.protein,
      'carbohydrates': instance.carbohydrates,
      'fat': instance.fat,
      'fiber': instance.fiber,
      'calories_per_100g': instance.caloriesPer100g,
      'protein_per_100g': instance.proteinPer100g,
      'carbohydrates_per_100g': instance.carbohydratesPer100g,
      'fat_per_100g': instance.fatPer100g,
      'fiber_per_100g': instance.fiberPer100g,
      'confidence_score': instance.confidenceScore,
      'bounding_box': instance.boundingBox,
      'metadata': instance.metadata,
    };
