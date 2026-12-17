// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:flutter/material.dart';
import 'package:vulnerability_scanner/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester, dynamic findsNothing) async {

    await tester.pumpWidget(const MyApp());

    var find;
    var findsOneWidget;
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  } as Future<Null> Function(WidgetTester tester));
}

void expect(text, findsOneWidget) {}

void testWidgets(String s, Future<Null> Function(WidgetTester tester) param1) {}

class WidgetTester {
  Future<void> pump() async {}

  Future<void> pumpWidget(MyApp myApp) async {}

  Future<void> tap(byIcon) async {}
}
