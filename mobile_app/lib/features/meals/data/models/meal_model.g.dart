// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MealModelImpl _$$MealModelImplFromJson(Map<String, dynamic> json) =>
    _$MealModelImpl(
      id: json['id'] as String,
      category: json['category'] as String,
      categoryDisplay: json['category_display'] as String,
      mealDate: json['meal_date'] as String,
      mealTime: json['meal_time'] as String,
      name: json['name'] as String?,
      notes: json['notes'] as String?,
      totalCalories: (json['total_calories'] as num).toDouble(),
      totalProtein: (json['total_protein'] as num?)?.toDouble() ?? 0.0,
      totalCarbs: (json['total_carbs'] as num?)?.toDouble() ?? 0.0,
      totalFat: (json['total_fat'] as num?)?.toDouble() ?? 0.0,
      totalFiber: (json['total_fiber'] as num?)?.toDouble() ?? 0.0,
      isAnalyzed: json['is_analyzed'] as bool,
      isManuallyCorrected: json['is_manually_corrected'] as bool,
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => MealItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MealItemModel>[],
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$$MealModelImplToJson(_$MealModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'category_display': instance.categoryDisplay,
      'meal_date': instance.mealDate,
      'meal_time': instance.mealTime,
      'name': instance.name,
      'notes': instance.notes,
      'total_calories': instance.totalCalories,
      'total_protein': instance.totalProtein,
      'total_carbs': instance.totalCarbs,
      'total_fat': instance.totalFat,
      'total_fiber': instance.totalFiber,
      'is_analyzed': instance.isAnalyzed,
      'is_manually_corrected': instance.isManuallyCorrected,
      'items': instance.items,
      'created_at': instance.createdAt,
    };
