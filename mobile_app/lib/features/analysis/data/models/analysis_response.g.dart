// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analysis_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalysisResponseImpl _$$AnalysisResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AnalysisResponseImpl(
      jobId: json['job_id'] as String,
      status: json['status'] as String,
      progress: (json['progress'] as num?)?.toInt(),
      result: json['result'] == null
          ? null
          : AnalysisResult.fromJson(json['result'] as Map<String, dynamic>),
      errorMessage: json['error_message'] as String?,
    );

Map<String, dynamic> _$$AnalysisResponseImplToJson(
        _$AnalysisResponseImpl instance) =>
    <String, dynamic>{
      'job_id': instance.jobId,
      'status': instance.status,
      'progress': instance.progress,
      'result': instance.result,
      'error_message': instance.errorMessage,
    };

_$AnalysisResultImpl _$$AnalysisResultImplFromJson(Map<String, dynamic> json) =>
    _$AnalysisResultImpl(
      id: json['id'] as String,
      job: json['job'] as String,
      detectedItems: (json['detected_items'] as List<dynamic>)
          .map((e) => DetectedFood.fromJson(e as Map<String, dynamic>))
          .toList(),
      overallConfidence: (json['overall_confidence'] as num).toDouble(),
      imageQualityScore: (json['image_quality_score'] as num).toDouble(),
      totalCalories: (json['total_calories'] as num).toDouble(),
      itemCount: (json['item_count'] as num).toInt(),
      pipelineMetadata: json['pipeline_metadata'] as Map<String, dynamic>,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$$AnalysisResultImplToJson(
        _$AnalysisResultImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'job': instance.job,
      'detected_items': instance.detectedItems,
      'overall_confidence': instance.overallConfidence,
      'image_quality_score': instance.imageQualityScore,
      'total_calories': instance.totalCalories,
      'item_count': instance.itemCount,
      'pipeline_metadata': instance.pipelineMetadata,
      'created_at': instance.createdAt,
    };
