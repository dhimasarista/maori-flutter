import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Type scale — mirrors assets/designs/design_token.md's typography tokens.
/// Family: 'SF Pro Display' / 'Inter' / -apple-system — Flutter has neither
/// bundled, so this resolves through the platform default (Segoe UI on
/// Windows), matching the fallback chain's intent.
class AppTextStyles {
  const AppTextStyles._();

  static const double sizeHeadingLarge = 32;
  static const double sizeHeadingMedium = 20;
  static const double sizeValueLarge = 40;
  static const double sizeBodyMedium = 16;
  static const double sizeBodySmall = 14;
  static const double sizeLabel = 12;

  static const FontWeight weightRegular = FontWeight.w400;
  static const FontWeight weightMedium = FontWeight.w500;
  static const FontWeight weightSemibold = FontWeight.w600;
  static const FontWeight weightBold = FontWeight.w700;

  static const TextStyle headingLarge = TextStyle(
    fontSize: sizeHeadingLarge,
    fontWeight: weightBold,
    color: AppColors.onSurfacePrimary,
  );

  static const TextStyle headingMedium = TextStyle(
    fontSize: sizeHeadingMedium,
    fontWeight: weightSemibold,
    color: AppColors.onSurfacePrimary,
  );

  static const TextStyle valueLarge = TextStyle(
    fontSize: sizeValueLarge,
    fontWeight: weightBold,
    color: AppColors.onSurfacePrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: sizeBodyMedium,
    fontWeight: weightMedium,
    height: 1.4,
    color: AppColors.onSurfacePrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: sizeBodySmall,
    height: 1.4,
    color: AppColors.onSurfacePrimary,
  );

  static const TextStyle label = TextStyle(
    fontSize: sizeLabel,
    color: AppColors.onSurfaceSecondary,
  );
}
