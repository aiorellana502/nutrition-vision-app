import '../entities/analysis_result.dart';
import '../entities/food_item.dart';

abstract class AnalysisRepository {
  Future<AnalysisResult> getAnalysisStatus(String jobId);
  Future<void> confirmAnalysis(String jobId);
  Future<void> applyManualCorrection(String jobId, List<FoodItem> items);
}