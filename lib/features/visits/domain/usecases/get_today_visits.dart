import '../repositories/visits_repository.dart';
import '../entities/visit.dart';

class GetTodayVisits {
  final VisitsRepository repo;
  GetTodayVisits(this.repo);
  Future<List<Visit>> call() => repo.today();
}
