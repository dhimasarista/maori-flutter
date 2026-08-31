import 'dart:ui';

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';

/// Shared glass-card chrome for every panel: a translucent surface over a
/// blurred backdrop, a hairline border, and the card elevation shadow —
/// the glassmorphism look defined by design_token.md.
class DashboardPanelShell extends StatelessWidget {
  const DashboardPanelShell({
    super.key,
    required this.child,
    this.expand = false,
    this.radius = AppConstants.radiusCard,
    this.padding = AppConstants.cardPaddingSmall,
    this.extraShadow,
    this.borderColor,
  });

  final Widget child;
  final bool expand;
  final double radius;
  final double padding;
  final List<BoxShadow>? extraShadow;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final content = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: AppShadows.blurGlass, sigmaY: AppShadows.blurGlass),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(padding),
          decoration: BoxDecoration(
            color: AppColors.surfaceOverlay,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: borderColor ?? AppColors.borderBase),
            boxShadow: [...AppShadows.card, ...?extraShadow],
          ),
          child: child,
        ),
      ),
    );
    return expand ? Expanded(child: content) : content;
  }
}

class PanelHeader extends StatelessWidget {
  const PanelHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.gapInternal),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.headingMedium),
          ?trailing,
        ],
      ),
    );
  }
}

class DropdownPill extends StatelessWidget {
  const DropdownPill({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 4, 8, 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceOverlay,
        borderRadius: BorderRadius.circular(AppConstants.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: AppTextStyles.label),
          const SizedBox(width: 5),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.onSurfaceSecondary),
        ],
      ),
    );
  }
}

class ViewAllButton extends StatelessWidget {
  const ViewAllButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppConstants.gapInternal),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusButton),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 9),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceOverlay,
            borderRadius: BorderRadius.circular(AppConstants.radiusButton),
            border: Border.all(color: AppColors.borderBase),
          ),
          child: const Text('View All', style: AppTextStyles.bodySmall),
        ),
      ),
    );
  }
}
