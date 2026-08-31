import 'package:flutter/material.dart';

/// Elevation tokens — mirrors assets/designs/design_token.md's shadow tokens.
class AppShadows {
  const AppShadows._();

  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x4D000000), blurRadius: 30, offset: Offset(0, 10)),
  ];

  /// Inset amber glow for an "Attention!" / high-alert widget state.
  static const List<BoxShadow> innerWarning = [
    BoxShadow(
      color: Color(0x80FF8C00),
      blurRadius: 10,
      spreadRadius: -2,
      offset: Offset(0, 0),
      blurStyle: BlurStyle.inner,
    ),
  ];

  static const double blurGlass = 10;
}
