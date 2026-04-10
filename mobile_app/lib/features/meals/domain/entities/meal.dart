import 'package:equatable/equatable.dart';

class Meal extends Equatable {
  final String id;
  final String category;
  final DateTime mealDate;
  final String mealTime;
  final String? name;
  final double totalCalories;
  final double totalProtein;
  final double totalCarbs;
  final double totalFat;
  final bool isAnalyzed;
  final bool isManuallyCorrected;

  const Meal({
    required this.id,
    required this.category,
    required this.mealDate,
    required this.mealTime,
    this.name,
    required this.totalCalories,
    required this.totalProtein,
    required this.totalCarbs,
    required this.totalFat,
    required this.isAnalyzed,
    required this.isManuallyCorrected,
  });

  @override
  List<Object?> get props => [
        id,
        category,
        mealDate,
        mealTime,
        name,
        totalCalories,
        totalProtein,
        totalCarbs,
        totalFat,
        isAnalyzed,
        isManuallyCorrected,
      ];
}