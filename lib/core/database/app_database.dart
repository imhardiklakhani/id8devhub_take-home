import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database> open() async => openDatabase(
    join(await getDatabasesPath(), 'field_visits.db'),
    version: 1,
    onCreate: (db, version) async {
      await db.execute("""CREATE TABLE visits(
id TEXT PRIMARY KEY NOT NULL, shopName TEXT NOT NULL, outcome TEXT NOT NULL,
note TEXT, createdAt INTEGER NOT NULL,
syncStatus TEXT NOT NULL DEFAULT 'pending' CHECK(syncStatus IN ('pending','failed','synced')),
retryCount INTEGER NOT NULL DEFAULT 0 CHECK(retryCount>=0),
lastSyncAttempt INTEGER)""");
      await db.execute('CREATE INDEX daily ON visits(createdAt)');
      await db.execute('CREATE INDEX queue ON visits(syncStatus,createdAt)');
    },
  );
}
