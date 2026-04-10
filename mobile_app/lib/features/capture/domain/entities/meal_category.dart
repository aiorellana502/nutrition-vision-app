import 'package:equatable/equatable.dart';

class MealCategory extends Equatable {
  final String value;
  final String displayName;

  const MealCategory({
    required this.value,
    required this.displayName,
  });

  static const breakfast = MealCategory(
    value: 'breakfast',
    displayName: 'Breakfast',
  );

  static const lunch = MealCategory(
    value: 'lunch',
    displayName: 'Lunch',
  );

  static const dinner = MealCategory(
    value: 'dinner',
    displayName: 'Dinner',
  );

  static const snack = MealCategory(
    value: 'snack',
    displayName: 'Snack',
  );

  static const other = MealCategory(
    value: 'other',
    displayName: 'Other',
  );

  static const List<MealCategory> values = [
    breakfast,
    lunch,
    dinner,
    snack,
    other,
  ];

  @override
  List<Object?> get props => [value, displayName];
}