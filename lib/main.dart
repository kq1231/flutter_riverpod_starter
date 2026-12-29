import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ProviderScope(
      // Riverpod retries failed reads by default, which hides the error behind
      // a spinner. Every screen here offers "Try again" instead.
      retry: (_, _) => null,
      child: const App(),
    ),
  );
}
