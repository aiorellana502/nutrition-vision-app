// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analysis_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalysisRequestImpl _$$AnalysisRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$AnalysisRequestImpl(
      category: json['category'] as String,
      mealDate: json['meal_date'] as String,
      mealTime: json['meal_time'] as String,
      name: json['name'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$AnalysisRequestImplToJson(
        _$AnalysisRequestImpl instance) =>
    <String, dynamic>{
      'category': instance.category,
      'meal_date': instance.mealDate,
      'meal_time': instance.mealTime,
      'name': instance.name,
      'notes': instance.notes,
    };
