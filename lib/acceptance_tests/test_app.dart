import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:es_tpc3/main.dart' as app;

void main() {
  group('Acceptance Test: Add a Task', () {
    testWidgets('Adding a valid task', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Enter text in input field
      final Finder inputField = find.byKey(const Key('taskInput'));
      await tester.enterText(inputField, 'Hello world!');
      await tester.pumpAndSettle();

      // Click the button
      final Finder addButton = find.byKey(const Key('addTaskButton'));
      await tester.tap(addButton);
      await tester.pumpAndSettle();

      // Check if there's a widget with the text we entered in the input field
      expect(find.text('Hello world!'), findsOneWidget);
    });

    testWidgets('Cant add empty task', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Enter nothing in the input
      final Finder inputField = find.byKey(const Key('taskInput'));
      await tester.enterText(inputField, '');
      await tester.pumpAndSettle();

      // Click the button
      final Finder addButton = find.byKey(const Key('addTaskButton'));
      await tester.tap(addButton);
      await tester.pumpAndSettle();

      // Verify that no ListTile was created
      expect(find.byType(ListTile), findsNothing);
    });
  });
}