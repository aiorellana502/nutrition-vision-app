import 'package:equatable/equatable.dart';
import 'food_item.dart';

class AnalysisResult extends Equatable {
  final String jobId;
  final String status;
  final int? progress;
  final List<FoodItem> detectedItems;
  final double overallConfidence;
  final double totalCalories;
  final String? errorMessage;

  const AnalysisResult({
    required this.jobId,
    required this.status,
    this.progress,
    required this.detectedItems,
    required this.overallConfidence,
    required this.totalCalories,
    this.errorMessage,
  });

  bool get isCompleted => status == 'completed';
  bool get isFailed => status == 'failed';
  bool get isPending => status == 'pending';
  bool get isProcessing => status == 'processing';

  @override
  List<Object?> get props => [
        jobId,
        status,
        progress,
        detectedItems,
        overallConfidence,
        totalCalories,
        errorMessage,
      ];
}