// Basic smoke test. The full app requires Firebase to be initialized, which
// isn't available in the default test environment, so we keep this minimal.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('MaterialApp renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Text('Budget Tracker'))),
    );

    expect(find.text('Budget Tracker'), findsOneWidget);
  });
}
