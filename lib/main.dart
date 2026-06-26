import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/app_initialize.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:task_manager/features/profile/presentation/cubit/theme_cubit.dart';
import 'package:task_manager/features/profile/presentation/cubit/theme_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await InitializeApp.initialize();

  final authCubit = sl<AuthCubit>();
  final themeCubit = sl<ThemeCubit>()..loadTheme();

  final appRouter = AppRouter(authCubit);

  runApp(
    MyApp(
      authCubit: authCubit,
      themeCubit: themeCubit,
      router: appRouter.router,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthCubit authCubit;
  final ThemeCubit themeCubit;
  final GoRouter router;

  const MyApp({
    super.key,
    required this.authCubit,
    required this.router,
    required this.themeCubit,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: authCubit),
        BlocProvider.value(value: themeCubit),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp.router(
            theme: state.isDark ? CustomAppTheme.dark : CustomAppTheme.light,
            routerConfig: router,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
