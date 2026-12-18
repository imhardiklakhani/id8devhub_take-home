import '../../../../core/network/network_info.dart';
import '../../domain/entities/visit.dart';
import '../../domain/repositories/visits_repository.dart';
import '../datasources/visits_local_data_source.dart';
import '../datasources/visits_remote_data_source.dart';

class VisitsRepositoryImpl implements VisitsRepository {
  final VisitsLocalDataSource local;
  final VisitsRemoteDataSource remote;
  final NetworkInfo network;
  VisitsRepositoryImpl(this.local, this.remote, this.network);
  @override
  Future<List<Visit>> today() => local.today();
  @override
  Future<void> add(Visit visit) => local.insert(visit);
  Future<int>? _active;
  @override
  Future<int> sync(bool failedOnly, Progress progress) =>
      _active ??= _drain(failedOnly, progress).whenComplete(() {
        _active = null;
      });

  Future<int> _drain(bool failedOnly, Progress progress) async {
    final visits = await local.queue(failedOnly);
    int failures = 0, done = 0;
    for (final visit in visits) {
      if (!await network.online()) throw const Offline();
      final ok = await remote.send(visit);
      await local.record(visit, ok);
      if (!ok) failures++;
      progress(++done, visits.length);
    }
    return failures;
  }
}
