import 'package:flutter_riverpod_starter/src/exceptions/app_exception.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/data/tasks_repository.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/domain/task.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/fake_tasks_repository.dart';
import '../../../support/pump_app.dart';

void main() {
  late FakeTasksRepository repository;

  Future<void> pump(WidgetTester tester) => pumpApp(
    tester,
    overrides: [tasksRepositoryProvider.overrideWithValue(repository)],
  );

  setUp(() {
    repository = FakeTasksRepository([
      const Task(id: '1', title: 'Water the plants'),
    ]);
  });

  testWidgets('adds a task and archives it when done', (tester) async {
    await pump(tester);
    await tester.enterText(find.byType(TextField), 'Call the bank');
    await tester.tap(find.byTooltip('Add'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, 'Call the bank'), findsOne);

    await tester.tap(find.byType(Checkbox).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.archive_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Call the bank'), findsNothing);
    expect(find.text('Water the plants'), findsOne);
  });

  testWidgets('renames a task on its own screen', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Water the plants'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Water the roses');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, 'Water the roses'), findsOne);
  });

  testWidgets('a refused change says why and changes nothing', (tester) async {
    await pump(tester);
    repository.refusal = const AppException('The list is locked.');
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.text('The list is locked.'), findsOne);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
  });

  testWidgets('a failed read offers another try', (tester) async {
    repository.refusal = Exception('offline');
    await pump(tester);
    expect(find.text('Water the plants'), findsNothing);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Water the plants'), findsOne);
  });
}
