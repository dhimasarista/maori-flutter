import 'package:flutter/material.dart';

/// Color tokens — mirrors assets/designs/design_token.md exactly
/// (dark glassmorphism industrial-monitoring palette).
class AppColors {
  const AppColors._();

  // Background
  static const Color backgroundBase = Color(0xFF1E1E1E);

  // Surface
  static const Color surfaceBase = Color(0xFF2A2A2A);
  static const Color surfaceOverlay = Color(0x0DFFFFFF); // rgba(255,255,255,0.05)

  // Text
  static const Color onSurfacePrimary = Color(0xFFFFFFFF);
  static const Color onSurfaceSecondary = Color(0xFFAAAAAA);
  static const Color onInverse = Color(0xFF000000);

  // Accent
  static const Color accentBase = Color(0xFFFF8C00);
  static const Color accentSuccess = Color(0xFF4CAF50);
  static const Color accentWarning = Color(0xFFFFB300);
  static const Color accentAlarm = Color(0xFFE53935);
  static const Color accentAlarmSurface = Color(0x1AE53935); // rgba(229,57,53,0.1)

  // Border
  static const Color borderBase = Color(0x1AFFFFFF); // rgba(255,255,255,0.1)
}
