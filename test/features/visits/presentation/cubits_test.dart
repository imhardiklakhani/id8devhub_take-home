import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:field_visit_app/core/network/network_info.dart';
import 'package:field_visit_app/features/visits/domain/repositories/visits_repository.dart';
import 'package:field_visit_app/features/visits/domain/usecases/add_visit.dart';
import 'package:field_visit_app/features/visits/domain/usecases/get_today_visits.dart';
import 'package:field_visit_app/features/visits/domain/usecases/retry_failed_visits.dart';
import 'package:field_visit_app/features/visits/domain/usecases/sync_pending_visits.dart';
import 'package:field_visit_app/features/visits/presentation/cubit/visits_cubit.dart';
import 'package:field_visit_app/features/visits/presentation/cubit/visits_state.dart';
import 'package:field_visit_app/features/visits/presentation/cubit/sync_cubit.dart';
import 'package:field_visit_app/features/visits/presentation/cubit/sync_state.dart';

class Repo extends Mock implements VisitsRepository {}

class Network extends Mock implements NetworkInfo {}

void main() {
  test('offline check leaves the queue untouched', () async {
    final repo = Repo();
    final network = Network();
    when(() => network.online()).thenAnswer((_) async => false);
    final cubit = SyncCubit(
      SyncPendingVisits(repo),
      RetryFailedVisits(repo),
      network,
    );
    await cubit.run();
    expect(cubit.state, isA<SyncError>());
    verifyZeroInteractions(repo);
    await cubit.close();
  });
  test('a local read error can be retried', () async {
    final repo = Repo();
    final cubit = VisitsCubit(AddVisit(repo), GetTodayVisits(repo));
    when(repo.today).thenThrow(StateError('read failed'));
    await cubit.load();
    expect(cubit.state, isA<VisitsError>());
    when(repo.today).thenAnswer((_) async => []);
    await cubit.load();
    expect((cubit.state as VisitsLoaded).items, isEmpty);
    await cubit.close();
  });
}
