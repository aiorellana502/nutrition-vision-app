import 'package:freezed_annotation/freezed_annotation.dart';

part 'analysis_request.freezed.dart';
part 'analysis_request.g.dart';

@freezed
class AnalysisRequest with _$AnalysisRequest {
  const factory AnalysisRequest({
    required String category,
    @JsonKey(name: 'meal_date') required String mealDate,
    @JsonKey(name: 'meal_time') required String mealTime,
    String? name,
    String? notes,
  }) = _AnalysisRequest;

  factory AnalysisRequest.fromJson(Map<String, dynamic> json) =>
      _$AnalysisRequestFromJson(json);
}