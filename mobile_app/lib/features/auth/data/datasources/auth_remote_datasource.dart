import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/network_exceptions.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponse> login(LoginRequest request);
  Future<LoginResponse> register(RegisterRequest request);
  Future<UserModel> getCurrentUser();
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl(this._apiClient);

  Future<LoginResponse> _authenticateAndBuildUser({
    required String email,
    required String password,
  }) async {
    final tokenResponse = await _apiClient.post(
      ApiEndpoints.login,
      data: {
        'email': email,
        'password': password,
      },
    );
    final tokens = tokenResponse.data['tokens'] as Map<String, dynamic>;
    final accessToken = tokens['access'] as String;
    final refreshToken = tokens['refresh'] as String;

    final userResponse = await _apiClient.get(
      ApiEndpoints.me,
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      ),
    );

    return LoginResponse(
      user: UserModel.fromJson(userResponse.data as Map<String, dynamic>),
      tokens: TokensModel(
        access: accessToken,
        refresh: refreshToken,
      ),
    );
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      return await _authenticateAndBuildUser(
        email: request.email,
        password: request.password,
      );
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<LoginResponse> register(RegisterRequest request) async {
    try {
      await _apiClient.post(
        ApiEndpoints.register,
        data: {
          'email': request.email,
          'username': request.email.split('@').first,
          'password': request.password,
        },
      );

      return await _authenticateAndBuildUser(
        email: request.email,
        password: request.password,
      );
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.me);
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<void> logout() async {
    // Backend doesn't need logout endpoint with JWT
    // Just clear local storage
    return;
  }
}
