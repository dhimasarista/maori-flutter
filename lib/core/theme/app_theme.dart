import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundBase,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accentBase,
        surface: AppColors.surfaceBase,
      ),
      textTheme: Typography.whiteMountainView.apply(
        bodyColor: AppColors.onSurfacePrimary,
        displayColor: AppColors.onSurfacePrimary,
      ),
    );
  }
}
