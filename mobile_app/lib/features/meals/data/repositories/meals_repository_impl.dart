import '../../domain/entities/meal.dart';
import '../../domain/repositories/meals_repository.dart';
import '../datasources/meals_remote_datasource.dart';

class MealsRepositoryImpl implements MealsRepository {
  final MealsRemoteDataSource _remoteDataSource;

  MealsRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<Meal>> getMeals({DateTime? date, String? category}) async {
    final dateStr = date?.toIso8601String().split('T')[0];
    
    final mealsData = await _remoteDataSource.getMeals(
      date: dateStr,
      category: category,
    );

    return mealsData
        .map((model) => Meal(
              id: model.id,
              category: model.category,
              mealDate: DateTime.parse(model.mealDate),
              mealTime: model.mealTime,
              name: model.name,
              totalCalories: model.totalCalories,
              totalProtein: model.totalProtein,
              totalCarbs: model.totalCarbs,
              totalFat: model.totalFat,
              isAnalyzed: model.isAnalyzed,
              isManuallyCorrected: model.isManuallyCorrected,
            ))
        .toList();
  }

  @override
  Future<Meal> getMealById(String id) async {
    final model = await _remoteDataSource.getMealById(id);

    return Meal(
      id: model.id,
      category: model.category,
      mealDate: DateTime.parse(model.mealDate),
      mealTime: model.mealTime,
      name: model.name,
      totalCalories: model.totalCalories,
      totalProtein: model.totalProtein,
      totalCarbs: model.totalCarbs,
      totalFat: model.totalFat,
      isAnalyzed: model.isAnalyzed,
      isManuallyCorrected: model.isManuallyCorrected,
    );
  }

  @override
  Future<void> deleteMeal(String id) async {
    await _remoteDataSource.deleteMeal(id);
  }
}