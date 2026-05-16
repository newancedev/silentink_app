import 'package:flutter/material.dart';

class AppColors {
  static const Color accent = Color(0xFF9982FF);

  static const Color lightBackground = Color(0xFFFCFDFC);
  static const Color lightSurface    = Color(0xFFFFFFFF);
  static const Color lightBorder     = Color(0xFFEEEEEE);
  static const Color lightIcon       = Color(0xFFAAAAAA);

  static const Color darkBackground  = Color(0xFF121826);
  static const Color darkSurface     = Color(0xFF1E2636);
  static const Color darkBorder      = Color(0xFF2A3347);
  static const Color darkIcon        = Color(0xFF6B7A99);
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    colorScheme: const ColorScheme.light(
      primary: AppColors.accent,
      surface: AppColors.lightSurface,
      outline: AppColors.lightBorder,
      onSurface: AppColors.lightIcon,
    ),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      surface: AppColors.darkSurface,
      outline: AppColors.darkBorder,
      onSurface: AppColors.darkIcon,
    ),
  );
}