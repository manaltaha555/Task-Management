
import 'package:task_manager/core/constants/app_constants.dart';
import 'package:task_manager/services/hive_service.dart';
import 'package:task_manager/services/secure_storage_service.dart';

import '../models/user_model.dart';

class AuthLocalDatasource {
  final HiveService hiveService;
  final SecureStorageService secureStorageService;

  AuthLocalDatasource({
    required this.hiveService,
    required this.secureStorageService,
  });

  Future<void> cacheUser(UserModel user) async {
    await hiveService.put<UserModel>(AppConstants.userBox, AppConstants.userKey, user);
  }

  Future<UserModel?> getCachedUser()async {
    return  await hiveService.get<UserModel>(AppConstants.userBox, AppConstants.userKey);
  }

  Future<void> cacheToken(String token) async {
    await secureStorageService.saveToken(token);
  }

  Future<void> clear() async {
    await hiveService.clearAllBoxes();
    await secureStorageService.deleteToken();
  }
}