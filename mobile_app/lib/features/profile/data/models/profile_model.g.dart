// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileModelImpl _$$ProfileModelImplFromJson(Map<String, dynamic> json) =>
    _$ProfileModelImpl(
      id: json['id'] as String,
      dateOfBirth: json['date_of_birth'] as String?,
      gender: json['gender'] as String?,
      height: (json['height'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
      activityLevel: json['activity_level'] as String?,
      goal: json['goal'] as String?,
      targetCalories: (json['target_calories'] as num?)?.toInt(),
      bmr: (json['bmr'] as num?)?.toDouble(),
      tdee: (json['tdee'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$ProfileModelImplToJson(_$ProfileModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date_of_birth': instance.dateOfBirth,
      'gender': instance.gender,
      'height': instance.height,
      'weight': instance.weight,
      'activity_level': instance.activityLevel,
      'goal': instance.goal,
      'target_calories': instance.targetCalories,
      'bmr': instance.bmr,
      'tdee': instance.tdee,
    };
