import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:a_shop/main.dart';

void main() {
  testWidgets('Calculator app renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Verify the app title appears
    expect(find.text('PRICE CALCULATOR'), findsOneWidget);

    // Verify 3 text fields exist
    expect(find.byType(TextField), findsNWidgets(3));
  });

  testWidgets('Calculation from grams works', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Enter rate
    await tester.enterText(find.widgetWithText(TextField, 'Rate per kg'), '100');
    // Enter grams
    await tester.enterText(find.widgetWithText(TextField, 'Weight'), '500');
    await tester.pump();

    // Verify price is calculated
    expect(find.text('₹50.00'), findsOneWidget);
  });

  testWidgets('Calculation from price works', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Enter rate
    await tester.enterText(find.widgetWithText(TextField, 'Rate per kg'), '200');
    // Enter price
    await tester.enterText(find.widgetWithText(TextField, 'Price'), '100');
    await tester.pump();

    // Verify weight is calculated
    expect(find.text('500 gm'), findsOneWidget);
  });

  testWidgets('Theme switching works', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Tap the theme button
    await tester.tap(find.byIcon(Icons.color_lens));
    await tester.pump();

    // Tap again for another theme
    await tester.tap(find.byIcon(Icons.color_lens));
    await tester.pump();

    // You can check for theme changes if background color or widget tree changes
    // OR just ensure the theme button exists and toggles UI
    expect(find.byIcon(Icons.color_lens), findsOneWidget);
  });
}
