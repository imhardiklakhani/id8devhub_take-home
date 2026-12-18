import '../repositories/visits_repository.dart';
import '../entities/visit.dart';

import 'package:uuid/uuid.dart';

class AddVisit {
  final VisitsRepository repo;
  AddVisit(this.repo);
  Future<void> call(String name, String outcome, String note) {
    if (name.trim().runes.length < 2 ||
        !Visit.outcomes.contains(outcome) ||
        note.runes.length > 500) {
      throw ArgumentError();
    }
    return repo.add(
      Visit(
        id: const Uuid().v4(),
        shopName: name.trim(),
        outcome: outcome,
        note: note.trim().isEmpty ? null : note.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
