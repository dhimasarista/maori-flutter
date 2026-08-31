import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';
import '../../../data/models/alert_item.dart';
import 'dashboard_panel_shell.dart';

class AlertsPanel extends StatelessWidget {
  const AlertsPanel({super.key, required this.alerts});

  final List<AlertItem> alerts;

  Color _severityColor(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.high:
        return AppColors.accentAlarm;
      case AlertSeverity.medium:
        return AppColors.accentWarning;
      case AlertSeverity.low:
        return AppColors.accentSuccess;
    }
  }

  // Color alone doesn't carry severity for colorblind users — pair it with
  // a distinct icon shape per level, not just a differently-colored dot.
  IconData _severityIcon(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.high:
        return Icons.keyboard_double_arrow_up_rounded;
      case AlertSeverity.medium:
        return Icons.keyboard_arrow_up_rounded;
      case AlertSeverity.low:
        return Icons.remove_rounded;
    }
  }

  String _severityLabel(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.high:
        return 'High';
      case AlertSeverity.medium:
        return 'Medium';
      case AlertSeverity.low:
        return 'Low';
    }
  }

  @override
  Widget build(BuildContext context) {
    return DashboardPanelShell(
      expand: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PanelHeader(title: 'All Alerts', trailing: DropdownPill(label: '24 Hours')),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: alerts.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppConstants.gapInternal),
              itemBuilder: (context, index) {
                final alert = alerts[index];
                final color = _severityColor(alert.severity);
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceOverlay,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.notifications_none_rounded,
                          size: 15, color: AppColors.onSurfaceSecondary),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(alert.title, style: AppTextStyles.bodySmall),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(_severityIcon(alert.severity), size: 13, color: color),
                              const SizedBox(width: 2),
                              Text(
                                _severityLabel(alert.severity),
                                style: TextStyle(
                                  fontSize: AppTextStyles.sizeLabel,
                                  fontWeight: FontWeight.w600,
                                  color: color,
                                ),
                              ),
                              const Text('  |  ', style: AppTextStyles.label),
                              Text(alert.timestamp, style: AppTextStyles.label),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const ViewAllButton(),
        ],
      ),
    );
  }
}
