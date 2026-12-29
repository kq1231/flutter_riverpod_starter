import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app_startup/app_startup.dart';
import 'constants/app_theme.dart';
import 'routing/app_router.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Flutter Riverpod Starter',
      debugShowCheckedModeBanner: false,
      theme: appTheme(Brightness.light),
      darkTheme: appTheme(Brightness.dark),
      routerConfig: ref.watch(goRouterProvider),
      // The router exists at once, so deep links work, but its screens mount
      // only when startup has finished.
      builder: (_, child) => AppStartupWidget(onLoaded: (_) => child!),
    );
  }
}
