import '../entities/visit.dart';

typedef Progress = void Function(int done, int total);

abstract interface class VisitsRepository {
  Future<List<Visit>> today();
  Future<void> add(Visit visit);
  Future<int> sync(bool failedOnly, Progress progress);
}

class Offline implements Exception {
  const Offline();
}
