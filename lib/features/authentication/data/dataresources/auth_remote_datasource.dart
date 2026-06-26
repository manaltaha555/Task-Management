import 'package:dio/dio.dart';
import 'package:task_manager/core/constants/api_constants.dart';
import 'package:task_manager/core/utils/logger.dart';

class AuthRemoteDatasource {
  final Dio dio;

  AuthRemoteDatasource(this.dio);

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final res = await dio.post(
        "${ApiConstants.baseUrl}/auth/login",
        data: {"email": email, "password": password},
      );

      return res.data;
    } catch (e, stackTrace) {
      LoggerService.logError("failed to login", e, stackTrace);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final res = await dio.post(
        "${ApiConstants.baseUrl}/auth/register",
        data: {"name": name, "email": email, "password": password},
      );

      return res.data;
    } catch (e, stackTrace) {
      LoggerService.logError("failed to register", e, stackTrace);
      rethrow;
    }
  }
}
