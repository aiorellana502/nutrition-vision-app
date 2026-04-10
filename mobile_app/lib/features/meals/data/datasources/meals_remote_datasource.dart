import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/network_exceptions.dart';
import '../models/meal_model.dart';

abstract class MealsRemoteDataSource {
  Future<List<MealModel>> getMeals({String? date, String? category});
  Future<MealModel> getMealById(String id);
  Future<void> deleteMeal(String id);
  Future<Map<String, dynamic>> getDailySummary(String date);
}

class MealsRemoteDataSourceImpl implements MealsRemoteDataSource {
  final ApiClient _apiClient;

  MealsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<List<MealModel>> getMeals({String? date, String? category}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (date != null) queryParams['date'] = date;
      if (category != null) queryParams['category'] = category;

      final response = await _apiClient.get(
        ApiEndpoints.meals,
        queryParameters: queryParams,
      );

      final results = response.data['results'] as List;
      return results.map((json) => MealModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<MealModel> getMealById(String id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.mealDetail(id));
      return MealModel.fromJson(response.data);
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<void> deleteMeal(String id) async {
    try {
      await _apiClient.delete(ApiEndpoints.mealDetail(id));
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> getDailySummary(String date) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.dailySummary,
        queryParameters: {'date': date},
      );

      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }
}