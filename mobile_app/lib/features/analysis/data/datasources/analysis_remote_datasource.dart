import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/network_exceptions.dart';
import '../models/analysis_response.dart';

abstract class AnalysisRemoteDataSource {
  Future<AnalysisResponse> getAnalysisStatus(String jobId);
  Future<Map<String, dynamic>> confirmAnalysis(String jobId);
  Future<Map<String, dynamic>> applyManualCorrection(
    String jobId,
    List<Map<String, dynamic>> items,
  );
}

class AnalysisRemoteDataSourceImpl implements AnalysisRemoteDataSource {
  final ApiClient _apiClient;

  AnalysisRemoteDataSourceImpl(this._apiClient);

  Map<String, dynamic> _normalizeAnalysisStatusResponse(dynamic data) {
    final payload = Map<String, dynamic>.from(data as Map);
    final result = payload['result'];

    if (result is! Map) {
      return payload;
    }

    final normalizedResult = Map<String, dynamic>.from(result);
    final detectedItems = normalizedResult['detected_items'];

    if (detectedItems is List) {
      normalizedResult['detected_items'] = detectedItems
          .map((item) {
            final detectedItem = Map<String, dynamic>.from(item as Map);

            detectedItem.putIfAbsent(
              'food_name_normalized',
              () => detectedItem['food_name'] ?? '',
            );
            detectedItem.putIfAbsent('calories_per_100g', () => 0.0);
            detectedItem.putIfAbsent('protein_per_100g', () => 0.0);
            detectedItem.putIfAbsent('carbohydrates_per_100g', () => 0.0);
            detectedItem.putIfAbsent('fat_per_100g', () => 0.0);
            detectedItem.putIfAbsent('fiber_per_100g', () => 0.0);

            return detectedItem;
          })
          .toList();
    }

    payload['result'] = normalizedResult;
    return payload;
  }

  @override
  Future<AnalysisResponse> getAnalysisStatus(String jobId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.analysisStatus(jobId),
      );

      return AnalysisResponse.fromJson(
        _normalizeAnalysisStatusResponse(response.data),
      );
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> confirmAnalysis(String jobId) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.confirmAnalysis(jobId),
      );

      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> applyManualCorrection(
    String jobId,
    List<Map<String, dynamic>> items,
  ) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.manualCorrection(jobId),
        data: {'items': items},
      );

      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }
}
