import 'package:flutter/material.dart';
import 'package:task_manager/core/theme/app_dark_theme.dart';
import 'package:task_manager/core/theme/app_light_theme.dart';

class CustomAppTheme {
  CustomAppTheme._();

  static ThemeData get light => LightTheme.theme;
  static ThemeData get dark => DarkTheme.theme;
}
