import 'package:image_picker/image_picker.dart';
import 'capture_repository.dart';
import '../../data/datasources/capture_remote_datasource.dart';

class CaptureRepositoryImpl implements CaptureRepository {
  final CaptureRemoteDataSource _remoteDataSource;

  CaptureRepositoryImpl(this._remoteDataSource);

  @override
  Future<String> uploadImageForAnalysis({
    required XFile image,
    required String category,
    required DateTime mealDate,
    required String mealTime,
    String? name,
    String? notes,
  }) async {
    final response = await _remoteDataSource.uploadImage(
      image: image,
      category: category,
      mealDate: mealDate.toIso8601String().split('T')[0],
      mealTime: mealTime,
      name: name,
      notes: notes,
    );

    return response['job_id'] as String;
  }
}
