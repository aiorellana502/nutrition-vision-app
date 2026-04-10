class AppConfig {
  static const String appName = 'Nutrition Vision';
  static const String appVersion = '1.0.0';
  
  // API Configuration
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration analysisTimeout = Duration(seconds: 120);
  
  // Image Configuration
  static const int maxImageSizeBytes = 10 * 1024 * 1024; // 10MB
  static const double imageQuality = 0.8;
  
  // Pagination
  static const int defaultPageSize = 20;
  
  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  
  // Routes
  static const String splashRoute = '/';
  static const String welcomeRoute = '/welcome';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String homeRoute = '/home';
  static const String captureRoute = '/capture';
  static const String processingRoute = '/processing';
  static const String resultRoute = '/result';
  static const String historyRoute = '/history';
  static const String profileRoute = '/profile';
}