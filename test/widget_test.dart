import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:uts_bank/main.dart';

void main() {
  testWidgets('BRImo app renders without crashing', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify app launches without crashing
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
