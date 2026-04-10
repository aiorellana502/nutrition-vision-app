import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'app.dart';
import 'core/config/env_config.dart';

final logger = Logger(
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 5,
    lineLength: 50,
    colors: true,
    printEmojis: true,
  ),
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize environment config
  await EnvConfig.init();

  logger.i('Env API_BASE_URL: ${EnvConfig.apiBaseUrl}');
  logger.i('Env AI_SERVICE_URL: ${EnvConfig.aiServiceUrl}');
  logger.i('Env ENVIRONMENT: ${EnvConfig.environment}');

  // Run app
  runApp(
    const ProviderScope(
      child: NutritionVisionApp(),
    ),
  );
}
