import '../../../../core/database/app_database.dart';
import '../../domain/entities/visit.dart';
import '../models/visit_model.dart';

class VisitsLocalDataSource {
  final AppDatabase db;
  VisitsLocalDataSource(this.db);
  Future<void> insert(Visit v) async {
    await (await db.open()).insert('visits', {
      'id': v.id,
      'shopName': v.shopName,
      'outcome': v.outcome,
      'createdAt': v.createdAt.millisecondsSinceEpoch,
      'note': v.note,
    });
  }

  Future<List<VisitModel>> today() async {
    final d = DateTime.now();
    int boundary(int offset) =>
        DateTime(d.year, d.month, d.day + offset).millisecondsSinceEpoch;
    return (await (await db.open()).query(
      'visits',
      where: 'createdAt>=? AND createdAt<?',
      whereArgs: [boundary(0), boundary(1)],
      orderBy: 'createdAt DESC',
    )).map(VisitModel.row).toList();
  }

  Future<List<VisitModel>> queue(bool failedOnly) async =>
      (await (await db.open()).query(
        'visits',
        where: failedOnly ? "syncStatus='failed'" : "syncStatus!='synced'",
        orderBy: 'createdAt',
      )).map(VisitModel.row).toList();
  Future<void> record(Visit v, bool ok) async {
    final count = await (await db.open()).update(
      'visits',
      {
        'syncStatus': ok ? 'synced' : 'failed',
        'retryCount': v.retryCount + (ok ? 0 : 1),
        'lastSyncAttempt': DateTime.now().millisecondsSinceEpoch,
      },
      where: 'id=?',
      whereArgs: [v.id],
    );
    if (count != 1) throw StateError('Missing visit');
  }
}
