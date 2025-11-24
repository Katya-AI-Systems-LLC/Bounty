import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bugbounty_hunter/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BugBountyHunterApp());

    // Verify that the app is running
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

