import 'package:flutter/material.dart';
import 'package:supabase_test_app/core/theme/app_colors.dart';

extension ColorSchemeExtension on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
}

extension ColorExtension on ColorScheme {
  Color get stroke => AppColors.brightGray;
}

final class AppTheme {
  static get themeData => ThemeData(colorScheme: _colorScheme);

  static const ColorScheme _colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.vegasGold,
    onPrimary: AppColors.vampireBlack,
    secondary: AppColors.cultured,
    onSecondary: AppColors.black,
    error: AppColors.error,
    onError: AppColors.vampireBlack,
    surface: Colors.white,
    onSurface: AppColors.dimGray,
  );
}
