import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_riverpod_starter/src/app.dart';
import 'package:flutter_riverpod_starter/src/app_startup/app_startup.dart';
import 'package:flutter_test/flutter_test.dart';

/// The whole app, router included, on the fakes given in [overrides].
Future<void> pumpApp(
  WidgetTester tester, {
  required List<Override> overrides,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appStartupProvider.overrideWith((ref) async {}),
        ...overrides,
      ],
      retry: (_, _) => null,
      child: const App(),
    ),
  );
  await tester.pumpAndSettle();
}
