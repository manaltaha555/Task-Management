import 'package:task_manager/features/authentication/presentation/cubit/auth_state.dart';
import 'package:task_manager/features/authentication/domain/repository/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(AuthInitial());

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());

    try {
      final user = await repository.login(email, password);

      emit(AuthSuccess(user));
    } catch (e) {
      emit(const AuthError("Login failed"));
    }
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());

    try {
      final user = await repository.register(username, email, password);

      emit(AuthSuccess(user));
    } catch (e) {
      emit(const AuthError("Login failed"));
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());
    await Future.delayed(Duration(seconds: 2));

    try {
      await repository.logout();
      emit(AuthLogout());
    } catch (e) {
      emit(const AuthError("Logout failed"));
    }
  }

  Future<void> checkAuth() async {
    emit(AuthChecking());

    try {
      final user = await repository.getCurrentUser();

      if (user != null) {
        emit(AuthSuccess(user));
      } else {
        emit(AuthFailure());
      }
    } catch (e) {
      emit(AuthFailure());
    }
  }
}
