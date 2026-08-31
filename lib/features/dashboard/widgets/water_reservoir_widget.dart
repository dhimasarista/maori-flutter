import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';
import '../../../data/models/fluid_level.dart';
import 'dashboard_panel_shell.dart';

/// Sphere/orb widget: a circular glass shell with a fluid fill clipped to
/// [FluidLevel.percent] of the height, a highlight at the waterline, and a
/// few static "bubble" dots for texture.
class WaterReservoirWidget extends StatelessWidget {
  const WaterReservoirWidget({super.key, required this.level});

  final FluidLevel level;

  @override
  Widget build(BuildContext context) {
    return DashboardPanelShell(
      radius: AppConstants.radiusWidget,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Water Reservoir', style: AppTextStyles.headingMedium),
          const SizedBox(height: AppConstants.gapInternal + 2),
          Row(
            children: [
              _Orb(percent: level.percent),
              const SizedBox(width: AppConstants.gapInternal + 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      level.statusLabel,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.accentSuccess),
                    ),
                    const SizedBox(height: 2),
                    Text(level.subtitle, style: AppTextStyles.label),
                    Text(level.detail, style: AppTextStyles.label),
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

class _Orb extends StatelessWidget {
  const _Orb({required this.percent});

  final double percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.onSurfacePrimary.withValues(alpha: 0.04),
        border: Border.all(color: AppColors.borderBase),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          FractionallySizedBox(
            heightFactor: percent.clamp(0.0, 1.0),
            widthFactor: 1,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF38BDF8).withValues(alpha: 0.55),
                        const Color(0xFF0E74CC).withValues(alpha: 0.9),
                      ],
                    ),
                  ),
                  child: const SizedBox.expand(),
                ),
                Positioned(
                  top: -4,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const Positioned(left: 26, bottom: 20, child: _Bubble(size: 6)),
                const Positioned(left: 62, bottom: 38, child: _Bubble(size: 4)),
                const Positioned(left: 46, bottom: 12, child: _Bubble(size: 5)),
              ],
            ),
          ),
          Center(
            child: Text(
              '${(percent * 100).round()}%',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                shadows: [Shadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 2))],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.5),
      ),
    );
  }
}
