import '../../domain/entities/analysis_result.dart';
import '../../domain/entities/food_item.dart';
import '../../domain/repositories/analysis_repository.dart';
import '../datasources/analysis_remote_datasource.dart';

class AnalysisRepositoryImpl implements AnalysisRepository {
  final AnalysisRemoteDataSource _remoteDataSource;

  AnalysisRepositoryImpl(this._remoteDataSource);

  @override
  Future<AnalysisResult> getAnalysisStatus(String jobId) async {
    final response = await _remoteDataSource.getAnalysisStatus(jobId);

    if (response.result == null) {
      return AnalysisResult(
        jobId: response.jobId,
        status: response.status,
        progress: response.progress,
        detectedItems: const [],
        overallConfidence: 0.0,
        totalCalories: 0.0,
        errorMessage: response.errorMessage,
      );
    }

    return AnalysisResult(
      jobId: response.jobId,
      status: response.status,
      progress: response.progress,
      detectedItems: response.result!.detectedItems
          .map((item) => FoodItem(
                foodName: item.foodName,
                portionGrams: item.portionGrams,
                portionDescription: item.portionDescription,
                calories: item.calories,
                protein: item.protein,
                carbohydrates: item.carbohydrates,
                fat: item.fat,
                fiber: item.fiber,
                confidenceScore: item.confidenceScore,
              ))
          .toList(),
      overallConfidence: response.result!.overallConfidence,
      totalCalories: response.result!.totalCalories,
      errorMessage: response.errorMessage,
    );
  }

  @override
  Future<void> confirmAnalysis(String jobId) async {
    await _remoteDataSource.confirmAnalysis(jobId);
  }

  @override
  Future<void> applyManualCorrection(
    String jobId,
    List<FoodItem> items,
  ) async {
    final itemsData = items
        .map((item) => {
              'food_name': item.foodName,
              'portion_grams': item.portionGrams,
              'calories': item.calories,
              'protein': item.protein,
              'carbohydrates': item.carbohydrates,
              'fat': item.fat,
              'fiber': item.fiber,
            })
        .toList();

    await _remoteDataSource.applyManualCorrection(jobId, itemsData);
  }
}
