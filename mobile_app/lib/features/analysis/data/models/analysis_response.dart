import 'package:freezed_annotation/freezed_annotation.dart';
import 'detected_food.dart';

part 'analysis_response.freezed.dart';
part 'analysis_response.g.dart';

@freezed
class AnalysisResponse with _$AnalysisResponse {
  const factory AnalysisResponse({
    @JsonKey(name: 'job_id') required String jobId,
    required String status,
    int? progress,
    AnalysisResult? result,
    @JsonKey(name: 'error_message') String? errorMessage,
  }) = _AnalysisResponse;

  factory AnalysisResponse.fromJson(Map<String, dynamic> json) =>
      _$AnalysisResponseFromJson(json);
}

@freezed
class AnalysisResult with _$AnalysisResult {
  const factory AnalysisResult({
    required String id,
    required String job,
    @JsonKey(name: 'detected_items') required List<DetectedFood> detectedItems,
    @JsonKey(name: 'overall_confidence') required double overallConfidence,
    @JsonKey(name: 'image_quality_score') required double imageQualityScore,
    @JsonKey(name: 'total_calories') required double totalCalories,
    @JsonKey(name: 'item_count') required int itemCount,
    @JsonKey(name: 'pipeline_metadata') required Map<String, dynamic> pipelineMetadata,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _AnalysisResult;

  factory AnalysisResult.fromJson(Map<String, dynamic> json) =>
      _$AnalysisResultFromJson(json);
}