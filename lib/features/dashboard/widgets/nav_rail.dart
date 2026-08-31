import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/constants.dart';

enum NavItem { dashboard, regions, alerts, automation, analytics, settings }

/// Persistent left icon rail. Static for now (Dashboard is always active) —
/// wire real navigation once there are other screens to go to.
class NavRail extends StatelessWidget {
  const NavRail({super.key, this.active = NavItem.dashboard, this.hasAlerts = true});

  final NavItem active;
  final bool hasAlerts;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppConstants.navRailWidth,
      color: AppColors.surfaceBase,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            margin: const EdgeInsets.only(bottom: 28),
            decoration: BoxDecoration(
              color: AppColors.accentBase,
              borderRadius: BorderRadius.circular(AppConstants.radiusIcon),
            ),
            child: const Icon(Icons.apartment_rounded, size: 20, color: AppColors.onInverse),
          ),
          _NavIcon(icon: Icons.dashboard_rounded, selected: active == NavItem.dashboard),
          const SizedBox(height: 8),
          _NavIcon(icon: Icons.location_on_outlined, selected: active == NavItem.regions),
          const SizedBox(height: 8),
          _NavIcon(
            icon: Icons.notifications_none_rounded,
            selected: active == NavItem.alerts,
            showDot: hasAlerts,
          ),
          const SizedBox(height: 8),
          _NavIcon(icon: Icons.tune_rounded, selected: active == NavItem.automation),
          const SizedBox(height: 8),
          _NavIcon(icon: Icons.bar_chart_rounded, selected: active == NavItem.analytics),
          const SizedBox(height: 8),
          _NavIcon(icon: Icons.settings_outlined, selected: active == NavItem.settings),
        ],
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({required this.icon, required this.selected, this.showDot = false});

  final IconData icon;
  final bool selected;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.accentBase.withValues(alpha: 0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(AppConstants.radiusButton),
            border: selected ? Border.all(color: AppColors.accentBase.withValues(alpha: 0.4)) : null,
          ),
          child: Icon(
            icon,
            size: 20,
            color: selected ? AppColors.accentBase : AppColors.onSurfaceSecondary,
          ),
        ),
        if (showDot)
          Positioned(
            top: 8,
            right: 10,
            child: Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: AppColors.accentAlarm,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surfaceBase, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}
