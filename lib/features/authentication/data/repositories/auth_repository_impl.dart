import 'package:task_manager/core/utils/logger.dart';
import 'package:task_manager/features/authentication/data/models/user_model.dart';
import 'package:task_manager/features/authentication/data/dataresources/auth_local_datasource.dart';
import 'package:task_manager/features/authentication/data/dataresources/auth_remote_datasource.dart';
import 'package:task_manager/features/authentication/domain/entity/user_entity.dart';
import 'package:task_manager/features/authentication/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remote;
  final AuthLocalDatasource local;

  AuthRepositoryImpl({
    required this.remote,
    required this.local,
  });

  @override
  Future<UserEntity> login(String email, String password) async {
    LoggerService.logInfo('Attempting login for email: $email');

    try {
      final response = await remote.login(email, password);
      final authData = _extractAuthData(response);

      final userJson = authData['user'] as Map<String, dynamic>;
      final token = authData['token'] as String;

      final user = UserModel.fromJson(userJson);

      await local.cacheUser(user);
      await local.cacheToken(token);

      LoggerService.logInfo('Login successful for user ${user.username}');

      return UserEntity(
        id: user.id,
        username: user.username,
        email: user.email,
      );
    } catch (error, stackTrace) {
      LoggerService.logError(
        'Login failed for email: $email',
        error,
        stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<UserEntity> register(
    String name,
    String email,
    String password,
  ) async {
    LoggerService.logInfo('Attempting registration for email: $email');

    try {
      final response = await remote.register(name, email, password);
      final authData = _extractAuthData(response);

      final userJson = authData['user'] as Map<String, dynamic>;
      final token = authData['token'] as String;

      final user = UserModel.fromJson(userJson);

      await local.cacheUser(user);
      await local.cacheToken(token);

      LoggerService.logInfo(
        'Registration successful for user ${user.username}',
      );

      return UserEntity(
        id: user.id,
        username: user.username,
        email: user.email,
      );
    } catch (error, stackTrace) {
      LoggerService.logError(
        'Registration failed for email: $email',
        error,
        stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    LoggerService.logInfo('Logging out current user');

    try {
      await local.clear();
      LoggerService.logInfo('Logout successful');
    } catch (error, stackTrace) {
      LoggerService.logError('Logout failed', error, stackTrace);
      rethrow;
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    LoggerService.logInfo('Fetching current cached user');

    try {
      final user = await local.getCachedUser();

      if (user == null) {
        LoggerService.logInfo('No cached user found');
        return null;
      }

      LoggerService.logInfo('Cached user found: ${user.username}');

      return UserEntity(
        id: user.id,
        username: user.username,
        email: user.email,
      );
    } catch (error, stackTrace) {
      LoggerService.logError(
        'Failed to fetch current cached user',
        error,
        stackTrace,
      );
      rethrow;
    }
  }

  Map<String, dynamic> _extractAuthData(Map<String, dynamic> response) {
    final data = response['data'];

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid auth response: missing data object');
    }

    final user = data['user'];
    final token = data['token'];

    if (user == null || user is! Map<String, dynamic>) {
      throw Exception('Invalid auth response: missing user object');
    }

    if (token == null || token is! String) {
      throw Exception('Invalid auth response: missing token');
    }

    return data;
  }
}