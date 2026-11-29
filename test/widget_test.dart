import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landingpage/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardScreen(),
      ),
    );
    expect(find.byType(DashboardScreen), findsOneWidget);
  });
}
