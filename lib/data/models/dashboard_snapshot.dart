import 'alert_item.dart';
import 'automation_toggle.dart';
import 'building_alert_badge.dart';
import 'equipment_monitor.dart';
import 'fluid_level.dart';
import 'gauge_metric.dart';
import 'region_cell.dart';

/// Everything the Smart BMS dashboard renders in one fetch.
class DashboardSnapshot {
  const DashboardSnapshot({
    required this.userName,
    required this.currentLoadKw,
    required this.currentLoadCost,
    required this.regionGrid,
    required this.floors,
    required this.alerts,
    required this.buildingAlerts,
    required this.equipmentMonitors,
    required this.zoneTemperature,
    required this.waterReservoir,
    required this.automationToggles,
  });

  final String userName;
  final double currentLoadKw;
  final String currentLoadCost;
  final List<RegionCell> regionGrid;
  final List<FloorOption> floors;
  final List<AlertItem> alerts;
  final List<BuildingAlertBadge> buildingAlerts;
  final List<EquipmentMonitor> equipmentMonitors;
  final GaugeMetric zoneTemperature;
  final FluidLevel waterReservoir;
  final List<AutomationToggle> automationToggles;

  factory DashboardSnapshot.fromJson(Map<String, dynamic> json) {
    return DashboardSnapshot(
      userName: json['userName'] as String,
      currentLoadKw: (json['currentLoadKw'] as num).toDouble(),
      currentLoadCost: json['currentLoadCost'] as String,
      regionGrid: (json['regionGrid'] as List)
          .map((code) => RegionCell.fromCode(code as String))
          .toList(),
      floors: (json['floors'] as List)
          .map((label) => FloorOption(label as String))
          .toList(),
      alerts: (json['alerts'] as List)
          .map((e) => AlertItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      buildingAlerts: (json['buildingAlerts'] as List)
          .map((e) => BuildingAlertBadge.fromJson(e as Map<String, dynamic>))
          .toList(),
      equipmentMonitors: (json['equipmentMonitors'] as List)
          .map((e) => EquipmentMonitor.fromJson(e as Map<String, dynamic>))
          .toList(),
      zoneTemperature: GaugeMetric.fromJson(json['zoneTemperature'] as Map<String, dynamic>),
      waterReservoir: FluidLevel.fromJson(json['waterReservoir'] as Map<String, dynamic>),
      automationToggles: (json['automationToggles'] as List)
          .map((e) => AutomationToggle.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
