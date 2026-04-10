import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
class ProfileModel with _$ProfileModel {
  const factory ProfileModel({
    required String id,
    @JsonKey(name: 'date_of_birth') String? dateOfBirth,
    String? gender,
    double? height,
    double? weight,
    @JsonKey(name: 'activity_level') String? activityLevel,
    String? goal,
    @JsonKey(name: 'target_calories') int? targetCalories,
    double? bmr,
    double? tdee,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);
}