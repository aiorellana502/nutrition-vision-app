import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'date_joined') required String dateJoined,
    UserProfileModel? profile,
  }) = _UserModel;

  const UserModel._();

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final profileJson = json['profile'];

    return UserModel(
      id: (json['id'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      firstName: (json['first_name'] ?? json['username'] ?? '').toString(),
      lastName: (json['last_name'] ?? '').toString(),
      isActive: (json['is_active'] as bool?) ?? true,
      dateJoined:
          (json['date_joined'] ?? json['created_at'] ?? '').toString(),
      profile: profileJson is Map<String, dynamic>
          ? UserProfileModel.fromJson(profileJson)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'is_active': isActive,
      'date_joined': dateJoined,
      'profile': profile?.toJson(),
    };
  }
}

@freezed
class UserProfileModel with _$UserProfileModel {
  const factory UserProfileModel({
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
  }) = _UserProfileModel;

  const UserProfileModel._();

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: (json['id'] ?? '').toString(),
      dateOfBirth: json['date_of_birth']?.toString(),
      gender: json['gender']?.toString(),
      height: (json['height'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
      activityLevel: json['activity_level']?.toString(),
      goal: json['goal']?.toString(),
      targetCalories: json['target_calories'] as int?,
      bmr: (json['bmr'] as num?)?.toDouble(),
      tdee: (json['tdee'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'height': height,
      'weight': weight,
      'activity_level': activityLevel,
      'goal': goal,
      'target_calories': targetCalories,
      'bmr': bmr,
      'tdee': tdee,
    };
  }
}

extension UserModelX on UserModel {
  User toEntity() {
    return User(
      id: id,
      email: email,
      firstName: firstName,
      lastName: lastName,
      isActive: isActive,
      dateJoined: DateTime.parse(dateJoined),
    );
  }
}
