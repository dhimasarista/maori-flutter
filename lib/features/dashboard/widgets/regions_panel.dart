import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';
import '../../../data/models/region_cell.dart';
import 'dashboard_panel_shell.dart';

class RegionsPanel extends StatelessWidget {
  const RegionsPanel({
    super.key,
    required this.grid,
    required this.floors,
    required this.currentLoadKw,
    required this.currentLoadCost,
    this.selectedFloor,
    this.onFloorTap,
  });

  final List<RegionCell> grid;
  final List<FloorOption> floors;
  final double currentLoadKw;
  final String currentLoadCost;
  final String? selectedFloor;
  final ValueChanged<String>? onFloorTap;

  Color _colorFor(RegionStatus status) {
    switch (status) {
      case RegionStatus.good:
        return AppColors.accentSuccess;
      case RegionStatus.warning:
        return AppColors.accentWarning;
      case RegionStatus.critical:
        return AppColors.accentAlarm;
      case RegionStatus.selected:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DashboardPanelShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PanelHeader(title: 'Regions', trailing: DropdownPill(label: 'All')),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: grid.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 8,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final cell = grid[index];
              final isSelected = cell.status == RegionStatus.selected;
              return DecoratedBox(
                decoration: BoxDecoration(
                  color: _colorFor(cell.status),
                  borderRadius: BorderRadius.circular(3),
                  border: isSelected
                      ? Border.all(color: Colors.white.withValues(alpha: 0.5), width: 1.5)
                      : null,
                ),
              );
            },
          ),
          const SizedBox(height: AppConstants.gapInternal),
          RichText(
            text: TextSpan(
              style: AppTextStyles.label,
              children: [
                const TextSpan(text: 'Current Load '),
                TextSpan(
                  text: '${currentLoadKw.toStringAsFixed(0)} kW',
                  style: const TextStyle(color: AppColors.onSurfacePrimary, fontWeight: FontWeight.w600),
                ),
                const TextSpan(text: ', '),
                TextSpan(
                  text: currentLoadCost,
                  style: const TextStyle(color: AppColors.onSurfacePrimary, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.gapInternal + 2),
          Column(
            children: [
              for (final floor in floors) ...[
                _FloorRow(
                  label: floor.label,
                  selected: floor.label == selectedFloor,
                  onTap: () => onFloorTap?.call(floor.label),
                ),
                if (floor != floors.last) const SizedBox(height: 6),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _FloorRow extends StatelessWidget {
  const _FloorRow({required this.label, required this.selected, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusButton - 2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? AppColors.surfaceOverlay : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusButton - 2),
          border: Border.all(color: AppColors.borderBase),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyles.bodySmall),
            const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.onSurfaceSecondary),
          ],
        ),
      ),
    );
  }
}
