import 'package:equatable/equatable.dart';

class FoodItem extends Equatable {
  final String foodName;
  final double portionGrams;
  final String? portionDescription;
  final double calories;
  final double protein;
  final double carbohydrates;
  final double fat;
  final double fiber;
  final double confidenceScore;

  const FoodItem({
    required this.foodName,
    required this.portionGrams,
    this.portionDescription,
    required this.calories,
    required this.protein,
    required this.carbohydrates,
    required this.fat,
    required this.fiber,
    required this.confidenceScore,
  });

  FoodItem copyWith({
    String? foodName,
    double? portionGrams,
    String? portionDescription,
    double? calories,
    double? protein,
    double? carbohydrates,
    double? fat,
    double? fiber,
    double? confidenceScore,
  }) {
    return FoodItem(
      foodName: foodName ?? this.foodName,
      portionGrams: portionGrams ?? this.portionGrams,
      portionDescription: portionDescription ?? this.portionDescription,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbohydrates: carbohydrates ?? this.carbohydrates,
      fat: fat ?? this.fat,
      fiber: fiber ?? this.fiber,
      confidenceScore: confidenceScore ?? this.confidenceScore,
    );
  }

  @override
  List<Object?> get props => [
        foodName,
        portionGrams,
        portionDescription,
        calories,
        protein,
        carbohydrates,
        fat,
        fiber,
        confidenceScore,
      ];
}