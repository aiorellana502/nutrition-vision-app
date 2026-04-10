import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/network_exceptions.dart';

abstract class CaptureRemoteDataSource {
  Future<Map<String, dynamic>> uploadImage({
    required XFile image,
    required String category,
    required String mealDate,
    required String mealTime,
    String? name,
    String? notes,
  });
}

class CaptureRemoteDataSourceImpl implements CaptureRemoteDataSource {
  final ApiClient _apiClient;

  CaptureRemoteDataSourceImpl(this._apiClient);

  @override
  Future<Map<String, dynamic>> uploadImage({
    required XFile image,
    required String category,
    required String mealDate,
    required String mealTime,
    String? name,
    String? notes,
  }) async {
    try {
      final imageFilename = image.name.isNotEmpty
          ? image.name
          : image.path.split('/').last;
      final multipartImage = kIsWeb
          ? MultipartFile.fromBytes(
              await image.readAsBytes(),
              filename: imageFilename,
            )
          : await MultipartFile.fromFile(
              image.path,
              filename: imageFilename,
            );

      final formData = FormData.fromMap({
        'image': multipartImage,
        'category': category,
        'meal_date': mealDate,
        'meal_time': mealTime,
        if (name != null) 'name': name,
        if (notes != null) 'notes': notes,
      });

      final response = await _apiClient.post(
        ApiEndpoints.analysis,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          sendTimeout: AppConfig.analysisTimeout,
          receiveTimeout: AppConfig.analysisTimeout,
        ),
      );

      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }
}
