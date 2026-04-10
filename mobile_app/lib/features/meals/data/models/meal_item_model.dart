import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_item_model.freezed.dart';
part 'meal_item_model.g.dart';

@freezed
class MealItemModel with _$MealItemModel {
  const factory MealItemModel({
    required String id,
    @JsonKey(name: 'food_name') required String foodName,
    @JsonKey(name: 'portion_grams') required double portionGrams,
    @JsonKey(name: 'portion_description') String? portionDescription,
    required double calories,
    required double protein,
    required double carbohydrates,
    required double fat,
    required double fiber,
    required String source,
    @JsonKey(name: 'confidence_score') double? confidenceScore,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _MealItemModel;

  factory MealItemModel.fromJson(Map<String, dynamic> json) =>
      _$MealItemModelFromJson(json);
}