// widgets/app_snack_bar.dart

import 'package:flutter/material.dart';
import 'package:task_manager/core/constants/app_constants.dart';

class CustomSnackBar {
  static void show(String message, {Color? color}) {
    final context = AppConstants.navigatorKey.currentContext;
    if (context == null) return;
    final scheme = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        margin: EdgeInsets.symmetric(horizontal : 12),
        content: Text(
          message,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: scheme.onInverseSurface,
          ),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: color ?? scheme.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
