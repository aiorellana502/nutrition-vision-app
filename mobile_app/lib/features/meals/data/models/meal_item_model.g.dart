// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MealItemModelImpl _$$MealItemModelImplFromJson(Map<String, dynamic> json) =>
    _$MealItemModelImpl(
      id: json['id'] as String,
      foodName: json['food_name'] as String,
      portionGrams: (json['portion_grams'] as num).toDouble(),
      portionDescription: json['portion_description'] as String?,
      calories: (json['calories'] as num).toDouble(),
      protein: (json['protein'] as num).toDouble(),
      carbohydrates: (json['carbohydrates'] as num).toDouble(),
      fat: (json['fat'] as num).toDouble(),
      fiber: (json['fiber'] as num).toDouble(),
      source: json['source'] as String,
      confidenceScore: (json['confidence_score'] as num?)?.toDouble(),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$$MealItemModelImplToJson(_$MealItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'food_name': instance.foodName,
      'portion_grams': instance.portionGrams,
      'portion_description': instance.portionDescription,
      'calories': instance.calories,
      'protein': instance.protein,
      'carbohydrates': instance.carbohydrates,
      'fat': instance.fat,
      'fiber': instance.fiber,
      'source': instance.source,
      'confidence_score': instance.confidenceScore,
      'created_at': instance.createdAt,
    };
