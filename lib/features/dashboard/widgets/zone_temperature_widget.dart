import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';
import '../../../data/models/gauge_metric.dart';
import 'dashboard_panel_shell.dart';

/// Radial gauge widget — the ring is a SweepGradient (Flutter's equivalent
/// of a CSS conic-gradient) amber-to-red up to [GaugeMetric.percent], with
/// a subtle track for the remainder.
class ZoneTemperatureWidget extends StatelessWidget {
  const ZoneTemperatureWidget({super.key, required this.metric});

  final GaugeMetric metric;

  @override
  Widget build(BuildContext context) {
    return DashboardPanelShell(
      radius: AppConstants.radiusWidget,
      borderColor: AppColors.accentBase.withValues(alpha: 0.3),
      extraShadow: AppShadows.innerWarning,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Zone Temperature', style: AppTextStyles.headingMedium),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.accentWarning.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppConstants.radiusPill),
                ),
                child: const Text(
                  'Attention!',
                  style: TextStyle(
                    fontSize: AppTextStyles.sizeLabel,
                    fontWeight: FontWeight.w600,
                    color: AppColors.accentWarning,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.gapInternal + 2),
          Row(
            children: [
              _Gauge(percent: metric.percent, value: metric.value),
              const SizedBox(width: AppConstants.gapInternal + 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      metric.statusLabel,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accentAlarm,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(metric.subtitle, style: AppTextStyles.label),
                    Text(metric.detail, style: AppTextStyles.label),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Gauge extends StatelessWidget {
  const _Gauge({required this.percent, required this.value});

  final double percent;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 112,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          colors: [
            AppColors.accentBase,
            AppColors.accentWarning,
            AppColors.accentAlarm,
            AppColors.onSurfaceSecondary.withValues(alpha: 0.15),
            AppColors.onSurfaceSecondary.withValues(alpha: 0.15),
          ],
          stops: [0, percent * 0.55, percent, percent, 1.0],
        ),
      ),
      padding: const EdgeInsets.all(15),
      child: Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF242424)),
        alignment: Alignment.center,
        child: Text(
          value,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.onSurfacePrimary),
        ),
      ),
    );
  }
}
