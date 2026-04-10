import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/analysis_remote_datasource.dart';
import '../../data/repositories/analysis_repository_impl.dart';
import '../../domain/entities/analysis_result.dart';
import '../../domain/entities/food_item.dart';
import '../../domain/repositories/analysis_repository.dart';

final analysisRemoteDataSourceProvider = Provider<AnalysisRemoteDataSource>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return AnalysisRemoteDataSourceImpl(apiClient);
});

final analysisRepositoryProvider = Provider<AnalysisRepository>((ref) {
  final remoteDataSource = ref.watch(analysisRemoteDataSourceProvider);
  return AnalysisRepositoryImpl(remoteDataSource);
});

class AnalysisState {
  final AnalysisResult? result;
  final bool isLoading;
  final String? error;
  final String? status;
  final int? progress;

  AnalysisState({
    this.result,
    this.isLoading = false,
    this.error,
    this.status,
    this.progress,
  });

  AnalysisState copyWith({
    AnalysisResult? result,
    bool? isLoading,
    String? error,
    String? status,
    int? progress,
  }) {
    return AnalysisState(
      result: result ?? this.result,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      status: status ?? this.status,
      progress: progress ?? this.progress,
    );
  }
}

class AnalysisNotifier extends StateNotifier<AnalysisState> {
  final AnalysisRepository _repository;
  Timer? _pollingTimer;

  AnalysisNotifier(this._repository) : super(AnalysisState());

  Future<void> getAnalysisStatus(String jobId) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final result = await _repository.getAnalysisStatus(jobId);
      state = state.copyWith(
        result: result,
        status: result.status,
        progress: result.progress,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void startPolling(String jobId) {
    _pollingTimer?.cancel();
    
    _pollingTimer = Timer.periodic(const Duration(seconds: 2), (timer) async {
      await getAnalysisStatus(jobId);
      
      if (state.status == 'completed' || state.status == 'failed') {
        timer.cancel();
      }
    });
  }

  void stopPolling() {
    _pollingTimer?.cancel();
  }

  Future<void> confirmAnalysis(String jobId) async {
    try {
      await _repository.confirmAnalysis(jobId);
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  Future<void> applyManualCorrection(String jobId, List<FoodItem> items) async {
    try {
      await _repository.applyManualCorrection(jobId, items);
      
      // Refresh analysis status
      await getAnalysisStatus(jobId);
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    super.dispose();
  }
}

final analysisProvider = StateNotifierProvider<AnalysisNotifier, AnalysisState>((ref) {
  final repository = ref.watch(analysisRepositoryProvider);
  return AnalysisNotifier(repository);
});