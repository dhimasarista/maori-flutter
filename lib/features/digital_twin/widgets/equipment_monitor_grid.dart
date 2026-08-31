import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';
import '../../../data/models/equipment_monitor.dart';

class EquipmentMonitorGrid extends StatelessWidget {
  const EquipmentMonitorGrid({super.key, required this.items});

  final List<EquipmentMonitor> items;

  Color _colorFor(EquipmentStatus status) {
    switch (status) {
      case EquipmentStatus.online:
        return AppColors.accentSuccess;
      case EquipmentStatus.warning:
        return AppColors.accentWarning;
      case EquipmentStatus.alarm:
        return AppColors.accentAlarm;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          mainAxisExtent: 34,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          final isAttention = item.status != EquipmentStatus.online;
          final color = _colorFor(item.status);
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: isAttention ? color.withValues(alpha: 0.1) : AppColors.surfaceOverlay,
              borderRadius: BorderRadius.circular(AppConstants.radiusButton - 2),
              border: Border.all(color: isAttention ? color.withValues(alpha: 0.4) : AppColors.borderBase),
            ),
            child: Row(
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    item.label,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall.copyWith(fontSize: 11.5),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
