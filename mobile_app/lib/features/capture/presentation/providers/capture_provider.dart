import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/capture_remote_datasource.dart';
import '../../domain/repositories/capture_repository_impl.dart';
import '../../domain/entities/meal_category.dart';
import '../../domain/repositories/capture_repository.dart';

final captureRemoteDataSourceProvider = Provider<CaptureRemoteDataSource>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return CaptureRemoteDataSourceImpl(apiClient);
});

final captureRepositoryProvider = Provider<CaptureRepository>((ref) {
  final remoteDataSource = ref.watch(captureRemoteDataSourceProvider);
  return CaptureRepositoryImpl(remoteDataSource);
});

class CaptureState {
  static const Object _unset = Object();

  final XFile? selectedImage;
  final MealCategory selectedCategory;
  final DateTime selectedDate;
  final String selectedTime;
  final bool isUploading;
  final String? error;

  CaptureState({
    this.selectedImage,
    this.selectedCategory = MealCategory.lunch,
    DateTime? selectedDate,
    String? selectedTime,
    this.isUploading = false,
    this.error,
  })  : selectedDate = selectedDate ?? DateTime.now(),
        selectedTime = selectedTime ?? _formatTime(DateTime.now());

  static String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}:00';
  }

  CaptureState copyWith({
    Object? selectedImage = _unset,
    MealCategory? selectedCategory,
    DateTime? selectedDate,
    String? selectedTime,
    bool? isUploading,
    String? error,
  }) {
    return CaptureState(
      selectedImage: identical(selectedImage, _unset)
          ? this.selectedImage
           : selectedImage as XFile?,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      isUploading: isUploading ?? this.isUploading,
      error: error,
    );
  }
}

class CaptureNotifier extends StateNotifier<CaptureState> {
  final CaptureRepository _repository;

  CaptureNotifier(this._repository) : super(CaptureState());

  void setImage(XFile image) {
    state = state.copyWith(selectedImage: image, error: null);
  }

  void clearImage() {
    state = state.copyWith(selectedImage: null, error: null);
  }

  void setCategory(MealCategory category) {
    state = state.copyWith(selectedCategory: category);
  }

  void setDate(DateTime date) {
    state = state.copyWith(selectedDate: date);
  }

  void setTime(String time) {
    state = state.copyWith(selectedTime: time);
  }

  Future<String> uploadImage() async {
    if (state.selectedImage == null) {
      throw Exception('No image selected');
    }

    state = state.copyWith(isUploading: true, error: null);

    try {
      final jobId = await _repository.uploadImageForAnalysis(
        image: state.selectedImage!,
        category: state.selectedCategory.value,
        mealDate: state.selectedDate,
        mealTime: state.selectedTime,
      );

      state = state.copyWith(isUploading: false);
      return jobId;
    } catch (e) {
      state = state.copyWith(
        isUploading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  void reset() {
    state = CaptureState();
  }
}

final captureProvider = StateNotifierProvider<CaptureNotifier, CaptureState>((ref) {
  final repository = ref.watch(captureRepositoryProvider);
  return CaptureNotifier(repository);
});
