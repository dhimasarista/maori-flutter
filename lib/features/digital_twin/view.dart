import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:signals/signals_flutter.dart';

import '../../core/di/locator.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/constants.dart';
import '../../data/models/dashboard_snapshot.dart';
import '../../data/repositories/dashboard_repository.dart';
import '../dashboard/widgets/alerts_panel.dart';
import '../dashboard/widgets/nav_rail.dart';
import '../dashboard/widgets/regions_panel.dart';
import '../dashboard/widgets/smart_automation_panel.dart';
import '../dashboard/widgets/water_reservoir_widget.dart';
import '../dashboard/widgets/zone_temperature_widget.dart';
import 'digital_twin_state.dart';
import 'widgets/building_canvas.dart';
import 'widgets/top_bar.dart';

/// Main Smart BMS screen: a left nav rail, the digital twin (3D building)
/// centered, flanked by the regions/alerts panels and the gauge/automation
/// widgets from the dashboard feature.
class DigitalTwinView extends HookWidget {
  const DigitalTwinView({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = useMemoized(() => getIt<DashboardRepository>());
    final snapshot = useFuture(useMemoized(() => repository.getSnapshot()));
    final twinState = useMemoized(() => DigitalTwinState());

    return Scaffold(
      backgroundColor: AppColors.backgroundBase,
      body: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const NavRail(),
              Expanded(
                child: !snapshot.hasData
                    ? const Center(
                        child: CircularProgressIndicator(color: AppColors.accentBase),
                      )
                    : _DashboardBody(data: snapshot.data!, twinState: twinState),
              ),
            ],
          ),
          const Positioned(
            left: AppConstants.navRailWidth + 16,
            bottom: 12,
            child: Text(
              'SmartBMS · Core',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.4, color: Color(0x59FFFFFF)),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({required this.data, required this.twinState});

  final DashboardSnapshot data;
  final DigitalTwinState twinState;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TopBar(userName: data.userName),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.gapLayout),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: AppConstants.leftColumnWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SignalBuilder(
                          builder: (context) => RegionsPanel(
                            grid: data.regionGrid,
                            floors: data.floors,
                            currentLoadKw: data.currentLoadKw,
                            currentLoadCost: data.currentLoadCost,
                            selectedFloor: twinState.selectedFloor.value,
                            onFloorTap: twinState.selectFloor,
                          ),
                        ),
                        const SizedBox(height: AppConstants.gapLayout),
                        AlertsPanel(alerts: data.alerts),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppConstants.gapLayout),
                  Expanded(
                    child: BuildingCanvas(
                      state: twinState,
                      badges: data.buildingAlerts,
                      equipment: data.equipmentMonitors,
                    ),
                  ),
                  const SizedBox(width: AppConstants.gapLayout),
                  SizedBox(
                    width: AppConstants.rightColumnWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ZoneTemperatureWidget(metric: data.zoneTemperature),
                        const SizedBox(height: AppConstants.gapLayout),
                        WaterReservoirWidget(level: data.waterReservoir),
                        const SizedBox(height: AppConstants.gapLayout),
                        SmartAutomationPanel(toggles: data.automationToggles),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
