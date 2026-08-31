import '../models/dashboard_snapshot.dart';
import '../services/dashboard_api_client.dart';

abstract class DashboardRepository {
  Future<DashboardSnapshot> getSnapshot();
}

class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl(this._apiClient);

  final DashboardApiClient _apiClient;

  @override
  Future<DashboardSnapshot> getSnapshot() async {
    final json = await _apiClient.fetchSnapshot();
    return DashboardSnapshot.fromJson(json);
  }
}
