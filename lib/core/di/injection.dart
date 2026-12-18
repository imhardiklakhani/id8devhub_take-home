import '../../features/visits/presentation/cubit/sync_cubit.dart';
import '../../features/visits/presentation/cubit/visits_cubit.dart';
import '../../features/visits/domain/usecases/sync_pending_visits.dart';
import '../../features/visits/domain/usecases/retry_failed_visits.dart';
import '../../features/visits/domain/usecases/get_today_visits.dart';
import '../../features/visits/domain/usecases/add_visit.dart';
import '../../features/visits/domain/repositories/visits_repository.dart';
import '../../features/visits/data/repositories/visits_repository_impl.dart';
import '../../features/visits/data/datasources/visits_remote_data_source.dart';
import '../../features/visits/data/datasources/visits_local_data_source.dart';

import 'package:get_it/get_it.dart';

import '../database/app_database.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';

final sl = GetIt.instance;
void configure() {
  sl.registerLazySingleton(AppDatabase.new);
  sl.registerLazySingleton(createClient);
  sl.registerLazySingleton(NetworkInfo.new);

  sl.registerLazySingleton(() => VisitsLocalDataSource(sl()));
  sl.registerLazySingleton(() => VisitsRemoteDataSource(sl()));
  sl.registerLazySingleton<VisitsRepository>(
    () => VisitsRepositoryImpl(sl(), sl(), sl()),
  );
  sl.registerLazySingleton(() => AddVisit(sl()));
  sl.registerLazySingleton(() => GetTodayVisits(sl()));
  sl.registerLazySingleton(() => SyncPendingVisits(sl()));
  sl.registerLazySingleton(() => RetryFailedVisits(sl()));
  sl.registerFactory(() => VisitsCubit(sl(), sl()));
  sl.registerFactory(() => SyncCubit(sl(), sl(), sl()));
}
