import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_state.dart';
import 'package:task_manager/features/authentication/presentation/page/login_page.dart';
import 'package:task_manager/features/authentication/presentation/page/signup_page.dart';
import 'package:task_manager/features/mainNavigation/presentation/cubit/bottom_nav_bar_cubit.dart';
import 'package:task_manager/features/mainNavigation/presentation/page/main_navigation.dart';
import 'package:task_manager/features/tasks/domain/entities/project_entity.dart';
import 'package:task_manager/features/tasks/presentation/cubits/project_cubit.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_cubit.dart';
import 'package:task_manager/features/tasks/presentation/pages/add_edit_task_page.dart';
import 'package:task_manager/features/tasks/presentation/pages/create_project_page.dart';
import 'package:task_manager/features/tasks/presentation/pages/project_details_page.dart';
import 'package:task_manager/splash_screen.dart';

class AppRouter {
  final AuthCubit authCubit;

  AppRouter(this.authCubit);

  late final ProjectCubit _projectCubit = sl<ProjectCubit>();
  late final TaskCubit _taskCubit = sl<TaskCubit>();

  static CustomTransitionPage<void> _slideAnimation(Widget child) {
    return CustomTransitionPage<void>(
      child: child,
      transitionsBuilder: (context, animation, _, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      },
    );
  }

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    navigatorKey: AppConstants.navigatorKey,
    refreshListenable: GoRouterRefreshStream(authCubit.stream),
    redirect: (context, state) {
      final authState = authCubit.state;

      final isSplash = state.matchedLocation == AppRoutes.splash;
      final isLogin = state.matchedLocation == AppRoutes.login;
      final isSignup = state.matchedLocation == AppRoutes.signup;

      final isChecking = authState is AuthChecking;
      final isLoggedIn = authState is AuthSuccess;
      final isLoggedOut = authState is AuthFailure || authState is AuthLogout;

      if (isChecking) {
        return AppRoutes.splash;
      }

      if (isLoggedOut) {
        if (!isLogin && !isSignup) {
          return AppRoutes.login;
        }
      }

      if (isLoggedIn) {
        if (isLogin || isSignup || isSplash) {
          return AppRoutes.mainNavigation;
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) {
          return _slideAnimation(const SplashScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) {
          return _slideAnimation(const LoginPage());
        },
      ),

      GoRoute(
        path: AppRoutes.signup,
        pageBuilder: (context, state) {
          return _slideAnimation(const SignupPage());
        },
      ),

      GoRoute(
        path: AppRoutes.mainNavigation,
        pageBuilder: (context, state) {
          return _slideAnimation(
            MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => BottomNavBarCubit()),
                BlocProvider.value(value: _taskCubit),
                BlocProvider.value(value: _projectCubit),
              ],
              child: const MainNavigation(),
            ),
          );
        },
        routes: [
          GoRoute(
            path: AppRoutes.createProject,
            pageBuilder: (context, state) {
              return _slideAnimation(
                BlocProvider.value(
                  value: _projectCubit,
                  child: const CreateProjectPage(),
                ),
              );
            },
          ),

          GoRoute(
            path: AppRoutes.projectDetail,
            pageBuilder: (context, state) {
              final project = state.extra as ProjectEntity;

              return _slideAnimation(
                MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: _projectCubit),
                    BlocProvider.value(value: _taskCubit),
                  ],
                  child: ProjectDetailScreen(project: project),
                ),
              );
            },
          ),

          GoRoute(
            path: AppRoutes.addTask,
            pageBuilder: (context, state) {
              final projectId = state.extra as int;

              return _slideAnimation(
                BlocProvider.value(
                  value: _taskCubit,
                  child: AddTaskScreen(projectId: projectId),
                ),
              );
            },
          ),
        ],
      ),
    ],
  );
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream stream) {
    _subscription = stream.listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
