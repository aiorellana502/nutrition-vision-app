import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/welcome_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/home_screen.dart';
import '../../features/capture/presentation/screens/capture_screen.dart';
import '../../features/capture/presentation/screens/processing_screen.dart';
import '../../features/analysis/presentation/screens/analysis_result_screen.dart';
import '../../features/analysis/presentation/screens/manual_correction_screen.dart';
import '../../features/meals/presentation/screens/meals_history_screen.dart';
import '../../features/meals/presentation/screens/meal_detail_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../storage/secure_storage.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) async {
      final isAuthenticated = await secureStorage.isAuthenticated();
      final isAuthRoute = state.matchedLocation.startsWith('/auth');

      if (!isAuthenticated && !isAuthRoute && state.matchedLocation != '/') {
        return '/auth/welcome';
      }

      if (isAuthenticated && isAuthRoute) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/auth/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/auth/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/capture',
        builder: (context, state) => const CaptureScreen(),
      ),
      GoRoute(
        path: '/processing',
        builder: (context, state) {
          final jobId = state.extra as String;
          return ProcessingScreen(jobId: jobId);
        },
      ),
      GoRoute(
        path: '/result/:jobId',
        builder: (context, state) {
          final jobId = state.pathParameters['jobId']!;
          return AnalysisResultScreen(jobId: jobId);
        },
      ),
      GoRoute(
        path: '/correction/:jobId',
        builder: (context, state) {
          final jobId = state.pathParameters['jobId']!;
          return ManualCorrectionScreen(jobId: jobId);
        },
      ),
      GoRoute(
        path: '/history',
        builder: (context, state) => const MealsHistoryScreen(),
      ),
      GoRoute(
        path: '/meal/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return MealDetailScreen(mealId: id);
        },
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
