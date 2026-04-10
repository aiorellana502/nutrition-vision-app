class ApiEndpoints {
  // Base
  static const String baseUrl = '/api';
  static const String authBaseUrl = '/api/v1/auth';
  static const String mealsBaseUrl = '/api/v1/meals';

  // Auth
  static const String register = '$authBaseUrl/register/';
  static const String login = '$authBaseUrl/login/';
  static const String refreshToken = '$authBaseUrl/refresh/';
  static const String me = '$authBaseUrl/me/';

  // Profile
  static const String profile = '$authBaseUrl/profile/';
  static const String changePassword = '$authBaseUrl/change-password/';
  
  // Meals
  static const String meals = '$mealsBaseUrl/';
  static String mealDetail(String id) => '$mealsBaseUrl/$id/';
  static String mealItems(String mealId) => '$mealsBaseUrl/$mealId/items/';
  static const String mealsByDate = '$mealsBaseUrl/by_date/';
  static const String dailySummary = '$mealsBaseUrl/daily_summary/';
  
  // Analysis
  static const String analysis = '/api/v1/analysis/';
  static String analysisStatus(String jobId) => '/api/v1/analysis/$jobId/';
  static String confirmAnalysis(String jobId) => '/api/v1/analysis/$jobId/confirm/';
  static String manualCorrection(String jobId) => '/api/v1/analysis/$jobId/manual-correction/';
  static String reprocessAnalysis(String jobId) => '/api/v1/analysis/$jobId/reprocess/';
  
  // Nutrition
  static const String foodCatalog = '$baseUrl/nutrition/foods/';
  static const String searchFood = '$baseUrl/nutrition/foods/search/';
}
