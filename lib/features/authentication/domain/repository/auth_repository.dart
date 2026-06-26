import 'package:task_manager/features/authentication/domain/entity/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> register(String username, String email, String password);
  Future<void> logout();
  Future<UserEntity?> getCurrentUser();
}
