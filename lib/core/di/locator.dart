import 'package:get_it/get_it.dart';

import '../../data/repositories/dashboard_repository.dart';
import '../../data/services/dashboard_api_client.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<DashboardApiClient>(() => DashboardApiClient());
  getIt.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(getIt<DashboardApiClient>()),
  );
}
