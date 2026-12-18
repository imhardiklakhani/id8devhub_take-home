import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sqflite/sqflite.dart';
import 'package:field_visit_app/core/database/app_database.dart';
import 'package:field_visit_app/features/visits/domain/entities/visit.dart';
import 'package:field_visit_app/features/visits/data/datasources/visits_local_data_source.dart';

class DB extends Mock implements Database {}

class Store extends Mock implements AppDatabase {}

void main() {
  test(
    'failed update increments retry count and persists attempt time',
    () async {
      final db = DB();
      final store = Store();
      when(() => store.open()).thenAnswer((_) async => db);
      when(() => db.update('visits', any(), where: 'id=?', whereArgs: ['id']))
          .thenAnswer((_) async => 1);
      await VisitsLocalDataSource(store).record(
        Visit(
          id: 'id',
          shopName: 'Demo',
          outcome: 'Successful',
          createdAt: DateTime.now(),
          retryCount: 2,
        ),
        false,
      );
      final row =
          verify(
                () => db.update(
                  'visits',
                  captureAny(),
                  where: 'id=?',
                  whereArgs: ['id'],
                ),
              ).captured.single
              as Map;
      expect(row['syncStatus'], 'failed');
      expect(row['retryCount'], 3);
      expect(row['lastSyncAttempt'], isA<int>());
    },
  );
}
