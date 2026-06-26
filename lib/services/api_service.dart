import 'package:dio/dio.dart';
import 'package:task_manager/core/constants/api_constants.dart';
import 'package:task_manager/services/secure_storage_service.dart';
import 'package:task_manager/core/utils/logger.dart';

class ApiService {
  final Dio dio;
  final SecureStorageService secureStorageService;

  ApiService({required this.dio, required this.secureStorageService}) {
    dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      validateStatus: (status) => status != null && status < 700,
      connectTimeout: const Duration(minutes: 3),
      receiveTimeout: const Duration(minutes: 3),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.headers.addAll({
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          });
          final accessToken = await secureStorageService.getToken();
          if (accessToken != null && accessToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $accessToken';
          }
          LoggerService.logDebug('Request: ${options.method} ${options.uri}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          LoggerService.logDebug(
            'Response: ${response.statusCode} \n${response.requestOptions.uri}',
          );
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          LoggerService.logError(e.message ?? '', e, e.stackTrace);
          return handler.next(e);
        },
      ),
    );
  }
}
