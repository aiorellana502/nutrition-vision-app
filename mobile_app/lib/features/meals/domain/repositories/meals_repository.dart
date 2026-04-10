import '../entities/meal.dart';

abstract class MealsRepository {
  Future<List<Meal>> getMeals({DateTime? date, String? category});
  Future<Meal> getMealById(String id);
  Future<void> deleteMeal(String id);
}