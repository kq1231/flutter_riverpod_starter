---
name: flutter-testing
description: Use when writing or fixing tests in this Flutter app, when faking a repository, overriding a provider, or when a widget test finds nothing, overflows, or hangs in pumpAndSettle.
---

# Testing

Fake the repositories and nothing else: controllers, services, router and widgets run for real. Fakes are plain classes, with no mocking package. Three kinds of test, the cheapest that can fail comes first:

| What | How | Example in `test/src/features/tasks/` |
|---|---|---|
| a rule in a model, a service | plain `test`, no Riverpod | `task_test.dart`, `archive_service_test.dart` |
| a controller's states | `ProviderContainer.test` | `task_controller_test.dart` |
| what the user sees and does | `pumpApp` with the whole app | `tasks_screens_test.dart` |

A fake remembers what was saved and can refuse once, from `test/support/fake_tasks_repository.dart`:

```dart
class FakeTasksRepository extends Fake implements TasksRepository {
  FakeTasksRepository([this.tasks = const []]);

  List<Task> tasks;
  Object? refusal;
```

A screen test goes through the app as the user does:

```dart
  testWidgets('a refused change says why and changes nothing', (tester) async {
    await pump(tester);
    repository.refusal = const AppException('The list is locked.');
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.text('The list is locked.'), findsOne);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
  });
```

where `pump` hands the fakes to the helper in `test/support/pump_app.dart`:

```dart
  Future<void> pump(WidgetTester tester) => pumpApp(
    tester,
    overrides: [tasksRepositoryProvider.overrideWithValue(repository)],
  );
```

For each screen test at least: the main path, one refused change, one failed read. When every screen depends on a new repository, as with sign-in, add its fake to the overrides inside `pumpApp` (signed in by default), so that the older tests keep running.

## Mistakes

- Reading a controller from a container without `container.listen(provider, (_, _) {})`: it is disposed between two lines.
- The real repository in a widget test: its timers outlive the test, which then fails.
- `pumpAndSettle` while a spinner turns: it never settles. Use `pump()`, or let the fake answer.
- Two `pumpApp` calls in one test: the second keeps the first one's providers. Write two tests.
- `Override` not found: it comes from `package:flutter_riverpod/misc.dart`.
- An overflow only in tests: the test font has square letters, wider than a phone's. Still look at the row; a long name does the same on a phone.

Source: https://riverpod.dev/docs/how_to/testing
