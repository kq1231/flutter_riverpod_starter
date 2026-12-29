import 'package:flutter_riverpod_starter/src/exceptions/app_exception.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/data/tasks_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/fake_auth_repository.dart';
import '../../../support/fake_tasks_repository.dart';
import '../../../support/pump_app.dart';

void main() {
  late FakeAuthRepository auth;
  Future<void> pump(WidgetTester tester) => pumpApp(
    tester,
    auth: auth,
    overrides: [
      tasksRepositoryProvider.overrideWithValue(FakeTasksRepository()),
    ],
  );
  setUp(() => auth = FakeAuthRepository());

  testWidgets('signing in opens the tasks, signing out leaves them', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Tasks'), findsNothing);
    await tester.enterText(find.byType(TextField), 'someone@example.com');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Tasks'), findsOne);

    await auth.signOut();
    await tester.pumpAndSettle();
    expect(find.text('Continue'), findsOne);
  });

  testWidgets('a refused sign-in says why', (tester) async {
    auth.refusal = const AppException('This account is closed.');
    await pump(tester);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('This account is closed.'), findsOne);
  });
}
