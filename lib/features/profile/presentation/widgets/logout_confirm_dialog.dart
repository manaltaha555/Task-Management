import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/constants/app_constants.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_state.dart';
import 'package:task_manager/widgets/app_loading_overlay.dart';
import 'package:task_manager/widgets/custom_dialog.dart';
import 'package:task_manager/widgets/custom_snack_bar.dart';

class LogoutConfirmDialog extends StatelessWidget {
  const LogoutConfirmDialog({super.key});

  static Future<void> show() async {
    final context = AppConstants.navigatorKey.currentContext;
    if (context == null) return;
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => const LogoutConfirmDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (BuildContext context, state) {
        if (state is AuthLoading) {
          AppLoadingOverlay.instance.show();
        }
        if (state is AuthError) {
          AppLoadingOverlay.instance.hide();
          CustomSnackBar.show(state.message);
        }
        if (state is AuthLogout) {
          AppLoadingOverlay.instance.hide();
          context.pop();
        }
      },
      child: CustomDialog(
        title: "Log out?",
        describtion:
            "You'll need to sign in again to access your tasks and data",
        action: "Log out",
        onPressed: () => context.read<AuthCubit>().logout(),
      ),
    );
  }
}
