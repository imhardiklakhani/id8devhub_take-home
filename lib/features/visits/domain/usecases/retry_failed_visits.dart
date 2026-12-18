import '../repositories/visits_repository.dart';

class RetryFailedVisits {
  final VisitsRepository repo;
  RetryFailedVisits(this.repo);
  Future<int> call(Progress progress) => repo.sync(true, progress);
}
