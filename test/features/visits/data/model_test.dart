import 'package:flutter_test/flutter_test.dart';
import 'package:field_visit_app/features/visits/data/models/visit_model.dart';

void main() {
  test('SQLite row produces UTC payload without sync metadata', () {
    final visit = VisitModel.row({
      'id': 'abc',
      'shopName': 'Shop',
      'outcome': 'Successful',
      'createdAt': 0,
      'syncStatus': 'failed',
      'retryCount': 1,
      'lastSyncAttempt': 1,
    });
    expect(visit.payload(), {
      'id': 'abc',
      'shopName': 'Shop',
      'outcome': 'Successful',
      'createdAt': '1970-01-01T00:00:00.000Z',
      'note': null,
    });
  });
}
