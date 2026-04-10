import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final DateTime? dateOfBirth;
  final String? gender;
  final double? height;
  final double? weight;
  final String? activityLevel;
  final String? goal;
  final int? targetCalories;
  final double? bmr;
  final double? tdee;

  const UserProfile({
    required this.id,
    this.dateOfBirth,
    this.gender,
    this.height,
    this.weight,
    this.activityLevel,
    this.goal,
    this.targetCalories,
    this.bmr,
    this.tdee,
  });

  @override
  List<Object?> get props => [
        id,
        dateOfBirth,
        gender,
        height,
        weight,
        activityLevel,
        goal,
        targetCalories,
        bmr,
        tdee,
      ];
}