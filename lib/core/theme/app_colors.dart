import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF6C63FF);
  static const Color secondary = Color(0xFF8B85FF);
  static const Color tertiary = Color(0xFF16A34A);
  static const Color error = Color(0xFFEF4444);

  static const Color low = Color(0xFF64748B);
  static const Color medium = Color(0xFFD97706);
  static const Color high = Color(0xFFEF4444);
  static const Color errorfg = Color(0xFFFEE2E2);
  static const Color pendingBg = Color(0xFFFEF3C7);
  static const Color pendingFg = Color(0xFFD97706);

  static const Color inProgressBg = Color(0xFFEDE9FE);
  static const Color inProgressFg = Color(0xFF7C3AED);

  static const Color doneBg = Color(0xFFDCFCE7);
  static const Color doneFg = Color(0xFF16A34A);

  static const Color lightBackground = Color(0xFFEEF2F7);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSecondContainer = Color(0xFFDCFCE7);
  static const Color lightPrimaryLight =  Color(0xFFF1F5F9);
  static const Color lightTextDark = Color(0xFF0F172A);
  static const Color lightTextMuted = Color(0xFF64748B);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightOutlineVariant = Color(0xFFE2E8F0);
  static const Color lightBaseColor = Color(0xFFE2E8F0);
  static const Color lightHighlightColor = Color(0xFFF8FAFC);

  static const Color darkBackground = Color(0xFF1A1F3A);
  static const Color darkSurface = Color(0xFF171A2B);
  static const Color darkSecondContainer = Color(0xFF1D3A2B);
  static const Color darkPrimaryLight = Color(0xFF161B2E);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextMuted = Color(0xFF94A3B8);
  static const Color darkBorder = Color(0xFF2A3145);
  static const Color darkOutlineVariant = Color(0xFF232A3B);
  static const Color darkBaseColor = Color(0xFF232A3B);
  static const Color darkHighlightColor = Color(0xFF2A3145);

  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: lightSurface,
    secondary: secondary,
    onSecondary: lightSurface,
    tertiary: tertiary,
    onTertiary: lightSurface,
    error: error,
    onError: lightSurface,
    surface: lightSurface,
    onSurface: lightTextDark,
    onSurfaceVariant: lightTextMuted,
    outline: lightBorder,
    outlineVariant: lightOutlineVariant,
    secondaryContainer: lightSecondContainer,
    onSecondaryContainer: tertiary,
    inverseSurface: lightPrimaryLight,
  );

  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primary,
    onPrimary: lightSurface,
    secondary: secondary,
    onSecondary: lightSurface,
    tertiary: tertiary,
    onTertiary: lightSurface,
    error: error,
    onError: lightSurface,
    surface: darkSurface,
    onSurface: darkTextPrimary,
    onSurfaceVariant: darkTextMuted,
    outline: darkBorder,
    outlineVariant: darkOutlineVariant,
    secondaryContainer: darkSecondContainer,
    onSecondaryContainer: Color(0xFF86EFAC),
    inverseSurface: darkPrimaryLight,
  );
}