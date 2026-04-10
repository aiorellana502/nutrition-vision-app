import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/meals_remote_datasource.dart';
import '../../data/repositories/meals_repository_impl.dart';
import '../../domain/entities/meal.dart';
import '../../domain/repositories/meals_repository.dart';

final mealsRemoteDataSourceProvider = Provider<MealsRemoteDataSource>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return MealsRemoteDataSourceImpl(apiClient);
});

final mealsRepositoryProvider = Provider<MealsRepository>((ref) {
  final remoteDataSource = ref.watch(mealsRemoteDataSourceProvider);
  return MealsRepositoryImpl(remoteDataSource);
});

class MealsState {
  final List<Meal> meals;
  final bool isLoading;
  final String? error;
  final DateTime? selectedDate;
  final String? selectedCategory;

  MealsState({
    this.meals = const [],
    this.isLoading = false,
    this.error,
    this.selectedDate,
    this.selectedCategory,
  });

  MealsState copyWith({
    List<Meal>? meals,
    bool? isLoading,
    String? error,
    DateTime? selectedDate,
    String? selectedCategory,
  }) {
    return MealsState(
      meals: meals ?? this.meals,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class MealsNotifier extends StateNotifier<MealsState> {
  final MealsRepository _repository;

  MealsNotifier(this._repository) : super(MealsState());

  Future<void> loadMeals({DateTime? date, String? category}) async {
    state = state.copyWith(
      isLoading: true,
      error: null,
      selectedDate: date,
      selectedCategory: category,
    );

    try {
      final meals = await _repository.getMeals(
        date: date,
        category: category,
      );
      state = state.copyWith(meals: meals, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> deleteMeal(String id) async {
    try {
      await _repository.deleteMeal(id);
      
      // Reload meals
      await loadMeals(
        date: state.selectedDate,
        category: state.selectedCategory,
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  void setDate(DateTime date) {
    loadMeals(date: date, category: state.selectedCategory);
  }

  void setCategory(String? category) {
    loadMeals(date: state.selectedDate, category: category);
  }
}

final mealsProvider = StateNotifierProvider<MealsNotifier, MealsState>((ref) {
  final repository = ref.watch(mealsRepositoryProvider);
  return MealsNotifier(repository);
});