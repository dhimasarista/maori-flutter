import 'dart:ui';

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';
import '../../../data/models/building_alert_badge.dart';

class AlertBadge extends StatelessWidget {
  const AlertBadge({super.key, required this.badge});

  final BuildingAlertBadge badge;

  @override
  Widget build(BuildContext context) {
    final icon = badge.kind == BuildingAlertKind.fire
        ? Icons.local_fire_department_rounded
        : Icons.warning_amber_rounded;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.radiusButton + 2),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: AppShadows.blurGlass, sigmaY: AppShadows.blurGlass),
        child: Container(
          padding: const EdgeInsets.fromLTRB(9, 9, 14, 9),
          decoration: BoxDecoration(
            color: AppColors.accentAlarm.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(AppConstants.radiusButton + 2),
            border: Border.all(color: AppColors.accentAlarm.withValues(alpha: 0.5)),
            boxShadow: AppShadows.card,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.accentAlarm),
                child: Icon(icon, size: 14, color: Colors.white),
              ),
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 180),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      badge.title,
                      style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600, height: 1.2),
                    ),
                    if (badge.subtitle != null)
                      Text(
                        badge.subtitle!,
                        style: AppTextStyles.label.copyWith(color: const Color(0xFFFFAAAA)),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
