import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../common_widgets/async_value_widget.dart';
import '../features/tasks/data/tasks_repository.dart';

part 'app_startup.g.dart';

/// Everything that must finish before the first screen, such as opening a
/// database or initialising a backend's package.
@Riverpod(keepAlive: true)
Future<void> appStartup(Ref ref) async {
  await ref.read(tasksRepositoryProvider).open();
}

/// Shows the app once [appStartup] has finished.
class AppStartupWidget extends ConsumerWidget {
  const AppStartupWidget({super.key, required this.onLoaded});

  final WidgetBuilder onLoaded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(appStartupProvider)) {
      AsyncData() => onLoaded(context),
      AsyncError(:final error) => Scaffold(
        body: ErrorMessage(
          error: error,
          onRetry: () => ref.invalidate(appStartupProvider),
        ),
      ),
      _ => const Scaffold(body: Center(child: CircularProgressIndicator())),
    };
  }
}
