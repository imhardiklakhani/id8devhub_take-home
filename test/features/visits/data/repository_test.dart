import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:field_visit_app/core/network/network_info.dart';
import 'package:field_visit_app/features/visits/domain/entities/visit.dart';
import 'package:field_visit_app/features/visits/domain/usecases/add_visit.dart';
import 'package:field_visit_app/features/visits/data/datasources/visits_local_data_source.dart';
import 'package:field_visit_app/features/visits/data/datasources/visits_remote_data_source.dart';
import 'package:field_visit_app/features/visits/data/repositories/visits_repository_impl.dart';
import 'package:field_visit_app/features/visits/data/models/visit_model.dart';

class Remote extends Mock implements VisitsRemoteDataSource {}

class Network extends Mock implements NetworkInfo {}

class Local extends Mock implements VisitsLocalDataSource {}

void main() {
  final v = VisitModel(
    id: 'id',
    shopName: 'Store',
    outcome: 'Successful',
    createdAt: DateTime.utc(2026),
    syncStatus: 'pending',
    retryCount: 0,
  );
  registerFallbackValue(v);
  late Local local;
  late Remote remote;
  late Network network;
  late VisitsRepositoryImpl repo;
  void progress(int i, int total) {}
  setUp(() {
    local = Local();
    remote = Remote();
    network = Network();
    repo = VisitsRepositoryImpl(local, remote, network);
    when(() => network.online()).thenAnswer((_) async => true);
    when(() => local.queue(any())).thenAnswer((_) async => [v]);
    when(() => local.record(any(), any())).thenAnswer((_) async {});
  });
  test('add commits a pending visit without contacting API', () async {
    when(() => local.insert(any())).thenAnswer((_) async {});
    await AddVisit(repo)(' Store ', 'Successful', '');
    final visit =
        verify(() => local.insert(captureAny())).captured.single as Visit;
    expect(visit.shopName, 'Store');
    expect(visit.id, isNotEmpty);
    expect(visit.syncStatus, 'pending');
    verifyZeroInteractions(remote);
  });
  test('failed POST records failure on the same local visit', () async {
    when(() => remote.send(v)).thenAnswer((_) async => false);
    expect(await repo.sync(false, progress), 1);
    verify(() => local.record(v, false)).called(1);
  });
  test('successful retry records synced', () async {
    final failed = VisitModel.fromJson({
      ...v.payload(),
      'syncStatus': 'failed',
      'retryCount': 1,
    });
    when(() => local.queue(true)).thenAnswer((_) async => [failed]);
    when(() => remote.send(failed)).thenAnswer((_) async => true);
    expect(await repo.sync(true, progress), 0);
    verify(() => local.record(failed, true)).called(1);
  });
  test('concurrent sync requests share a single POST', () async {
    when(() => remote.send(v)).thenAnswer((_) async => true);
    await Future.wait([repo.sync(false, progress), repo.sync(false, progress)]);
    verify(() => remote.send(v)).called(1);
  });
}
