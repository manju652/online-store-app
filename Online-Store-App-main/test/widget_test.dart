import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:online_store_app/main.dart'; // ✅ Update this import if your project folder name differs

void main() {
  testWidgets('App builds and shows Online Store title',
      (WidgetTester tester) async {
    // Build the app and trigger a frame
    await tester.pumpWidget(const OnlineStoreApp());

    // Check if the title text is found
    expect(find.text('Online Store'), findsOneWidget);

    // Verify that MaterialApp and Scaffold exist
    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
