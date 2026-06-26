import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/constants/app_constants.dart';

class AppLoadingOverlay {
  AppLoadingOverlay._internal();
  static final AppLoadingOverlay instance = AppLoadingOverlay._internal();

  void show() {
    final context = AppConstants.navigatorKey.currentContext;
    if (context == null) return;
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "Loading",
      barrierColor: Color(0xCC0F0C29).withValues(alpha: 0.2),
      pageBuilder: (_, _, _) {
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  void hide() {
    final context = AppConstants.navigatorKey.currentContext;
    if (context == null) return;
    context.pop();
  }
}
