// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager/main.dart';
import 'package:localstorage/localstorage.dart';



void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();

  await initLocalStorage();

  testWidgets(
    'Expense Manager loads successfully',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MyApp(
          localStorage: localStorage,
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Expense Tracker'),
        findsOneWidget,
      );
    },
  );
}
