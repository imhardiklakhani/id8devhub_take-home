import '../repositories/visits_repository.dart';

class SyncPendingVisits {
  final VisitsRepository repo;
  SyncPendingVisits(this.repo);
  Future<int> call(Progress progress) => repo.sync(false, progress);
}
