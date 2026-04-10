import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException(this.message, {this.statusCode});

  factory NetworkException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException('Connection timeout', statusCode: 408);
      
      case DioExceptionType.badResponse:
        return NetworkException(
          _handleError(error.response?.statusCode, error.response?.data),
          statusCode: error.response?.statusCode,
        );
      
      case DioExceptionType.cancel:
        return NetworkException('Request cancelled');
      
      case DioExceptionType.connectionError:
        return NetworkException('No internet connection');
      
      default:
        return NetworkException('Unexpected error occurred');
    }
  }

  static String _handleError(int? statusCode, dynamic error) {
    switch (statusCode) {
      case 400:
        return _extractErrorMessage(error) ?? 'Bad request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not found';
      case 500:
        return 'Internal server error';
      case 503:
        return 'Service unavailable';
      default:
        return 'Something went wrong';
    }
  }

  static String? _extractErrorMessage(dynamic error) {
    if (error is Map<String, dynamic>) {
      if (error.containsKey('error')) {
        final errorData = error['error'];
        if (errorData is Map<String, dynamic> && errorData.containsKey('detail')) {
          return errorData['detail'].toString();
        }
        return errorData.toString();
      }
      if (error.containsKey('detail')) {
        return error['detail'].toString();
      }
      if (error.containsKey('message')) {
        return error['message'].toString();
      }
    }
    return null;
  }

  @override
  String toString() => message;
}