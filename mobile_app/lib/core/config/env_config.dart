import 'package:flutter/foundation.dart';

class EnvConfig {
  static late String apiBaseUrl;
  static late String aiServiceUrl;
  static late String environment;

  static const String _productionApiBaseUrl = 'https://api.nutritionvision.com';
  static const String _productionAiServiceUrl = 'https://ai.nutritionvision.com';
  static const String _developmentEnvironment = 'development';
  static const String _productionEnvironment = 'production';

  static const String _apiBaseUrlFromDefine =
      String.fromEnvironment('API_BASE_URL', defaultValue: '');
  static const String _aiServiceUrlFromDefine =
      String.fromEnvironment('AI_SERVICE_URL', defaultValue: '');
  static const String _environmentFromDefine =
      String.fromEnvironment('ENVIRONMENT', defaultValue: '');

  static Future<void> init() async {
    apiBaseUrl = _apiBaseUrlFromDefine.isNotEmpty
        ? _apiBaseUrlFromDefine
        : _defaultApiBaseUrl;
    aiServiceUrl = _aiServiceUrlFromDefine.isNotEmpty
        ? _aiServiceUrlFromDefine
        : _defaultAiServiceUrl;
    environment = _environmentFromDefine.isNotEmpty
        ? _environmentFromDefine
        : _defaultEnvironment;
  }

  static String get _defaultApiBaseUrl {
    if (_usesLocalDefaults) {
      return 'http://$_defaultDevHost:18000';
    }

    return _productionApiBaseUrl;
  }

  static String get _defaultAiServiceUrl {
    if (_usesLocalDefaults) {
      return 'http://$_defaultDevHost:18001';
    }

    return _productionAiServiceUrl;
  }

  static String get _defaultEnvironment {
    return _usesLocalDefaults ? _developmentEnvironment : _productionEnvironment;
  }

  static bool get _usesLocalDefaults => !kReleaseMode;

  static String get _defaultDevHost {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return '10.0.2.2';
    }

    return '127.0.0.1';
  }
}
