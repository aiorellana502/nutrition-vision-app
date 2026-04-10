import 'package:freezed_annotation/freezed_annotation.dart';
import 'nutrition_info.dart';

part 'detected_food.freezed.dart';
part 'detected_food.g.dart';

@freezed
class DetectedFood with _$DetectedFood {
  const factory DetectedFood({
    @JsonKey(name: 'food_name') required String foodName,
    @JsonKey(name: 'food_name_normalized') required String foodNameNormalized,
    @JsonKey(name: 'portion_grams') required double portionGrams,
    @JsonKey(name: 'portion_description') String? portionDescription,
    required double calories,
    required double protein,
    required double carbohydrates,
    required double fat,
    required double fiber,
    @JsonKey(name: 'calories_per_100g') required double caloriesPer100g,
    @JsonKey(name: 'protein_per_100g') required double proteinPer100g,
    @JsonKey(name: 'carbohydrates_per_100g') required double carbohydratesPer100g,
    @JsonKey(name: 'fat_per_100g') required double fatPer100g,
    @JsonKey(name: 'fiber_per_100g') required double fiberPer100g,
    @JsonKey(name: 'confidence_score') required double confidenceScore,
    @JsonKey(name: 'bounding_box') Map<String, dynamic>? boundingBox,
    Map<String, dynamic>? metadata,
  }) = _DetectedFood;

  factory DetectedFood.fromJson(Map<String, dynamic> json) =>
      _$DetectedFoodFromJson(json);
}

extension DetectedFoodX on DetectedFood {
  NutritionInfo toNutritionInfo() {
    return NutritionInfo(
      calories: calories,
      protein: protein,
      carbohydrates: carbohydrates,
      fat: fat,
      fiber: fiber,
    );
  }
}