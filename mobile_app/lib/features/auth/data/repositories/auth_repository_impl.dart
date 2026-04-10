import '../../../../core/storage/secure_storage.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorage _secureStorage;

  AuthRepositoryImpl(this._remoteDataSource, this._secureStorage);

  @override
  Future<User> login(String email, String password) async {
    final request = LoginRequest(email: email, password: password);
    final response = await _remoteDataSource.login(request);

    // Save tokens
    await _secureStorage.saveAccessToken(response.tokens.access);
    await _secureStorage.saveRefreshToken(response.tokens.refresh);
    await _secureStorage.saveUserId(response.user.id);

    return response.user.toEntity();
  }

  @override
  Future<User> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    final request = RegisterRequest(
      email: email,
      password: password,
      passwordConfirm: password,
      firstName: firstName,
      lastName: lastName,
    );

    final response = await _remoteDataSource.register(request);

    // Save tokens
    await _secureStorage.saveAccessToken(response.tokens.access);
    await _secureStorage.saveRefreshToken(response.tokens.refresh);
    await _secureStorage.saveUserId(response.user.id);

    return response.user.toEntity();
  }

  @override
  Future<User> getCurrentUser() async {
    final userModel = await _remoteDataSource.getCurrentUser();
    return userModel.toEntity();
  }

  @override
  Future<void> logout() async {
    await _remoteDataSource.logout();
    await _secureStorage.clearAll();
  }

  @override
  Future<bool> isAuthenticated() async {
    return await _secureStorage.isAuthenticated();
  }
}
