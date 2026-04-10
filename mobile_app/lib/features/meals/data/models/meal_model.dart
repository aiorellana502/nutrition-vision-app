import 'package:freezed_annotation/freezed_annotation.dart';
import 'meal_item_model.dart';

part 'meal_model.freezed.dart';
part 'meal_model.g.dart';

@freezed
class MealModel with _$MealModel {
  const factory MealModel({
    required String id,
    required String category,
    @JsonKey(name: 'category_display') required String categoryDisplay,
    @JsonKey(name: 'meal_date') required String mealDate,
    @JsonKey(name: 'meal_time') required String mealTime,
    String? name,
    String? notes,
    @JsonKey(name: 'total_calories') required double totalCalories,
    @JsonKey(name: 'total_protein', defaultValue: 0.0) required double totalProtein,
    @JsonKey(name: 'total_carbs', defaultValue: 0.0) required double totalCarbs,
    @JsonKey(name: 'total_fat', defaultValue: 0.0) required double totalFat,
    @JsonKey(name: 'total_fiber', defaultValue: 0.0) required double totalFiber,
    @JsonKey(name: 'is_analyzed') required bool isAnalyzed,
    @JsonKey(name: 'is_manually_corrected') required bool isManuallyCorrected,
    @Default(<MealItemModel>[]) List<MealItemModel> items,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _MealModel;

  factory MealModel.fromJson(Map<String, dynamic> json) =>
      _$MealModelFromJson(json);
}
