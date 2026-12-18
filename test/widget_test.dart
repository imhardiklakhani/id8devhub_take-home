import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:field_visit_app/features/visits/presentation/pages/add_visit_page.dart';

void main() {
  testWidgets('Validates both required fields', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddVisitPage()));
    await tester.tap(find.text('Save Visit'));
    await tester.pump();
    expect(find.text('Enter at least two characters'), findsOneWidget);
    expect(find.text('Select an outcome'), findsOneWidget);
  });
}
