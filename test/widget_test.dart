// A widget test that pumps the whole app would drag the real `.glb` webview
// (flutter_3d_controller) into the harness, which has no platform channel
// under `flutter test`. Instead this checks the data layer that feeds the
// dashboard actually resolves to a usable snapshot.
import 'package:flutter_test/flutter_test.dart';

import 'package:maori/data/repositories/dashboard_repository.dart';
import 'package:maori/data/services/dashboard_api_client.dart';

void main() {
  test('DashboardRepository resolves a snapshot with all sections populated', () async {
    final repository = DashboardRepositoryImpl(DashboardApiClient());

    final snapshot = await repository.getSnapshot();

    expect(snapshot.userName, isNotEmpty);
    expect(snapshot.regionGrid, isNotEmpty);
    expect(snapshot.floors, isNotEmpty);
    expect(snapshot.alerts, isNotEmpty);
    expect(snapshot.buildingAlerts, isNotEmpty);
    expect(snapshot.equipmentMonitors, isNotEmpty);
    expect(snapshot.automationToggles, isNotEmpty);
    expect(snapshot.zoneTemperature.value, isNotEmpty);
    expect(snapshot.waterReservoir.statusLabel, isNotEmpty);
  });
}
