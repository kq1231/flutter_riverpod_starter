import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app_startup/app_startup.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/auth/presentation/sign_in/sign_in_screen.dart';
import '../features/tasks/presentation/task/task_screen.dart';
import '../features/tasks/presentation/tasks_list/tasks_list_screen.dart';

part 'app_router.g.dart';

/// The name of every route. Navigate with these, never with a path.
enum AppRoute { signIn, tasks, task }

@Riverpod(keepAlive: true)
GoRouter goRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: '/tasks',
    redirect: (context, state) {
      final signedIn = ref.read(authRepositoryProvider).currentUserId != null;
      final signingIn = state.matchedLocation == '/sign-in';
      if (!signedIn) return signingIn ? null : '/sign-in';
      return signingIn ? '/tasks' : null;
    },
    routes: [
      GoRoute(
        path: '/sign-in',
        name: AppRoute.signIn.name,
        builder: (_, _) => const SignInScreen(),
      ),
      GoRoute(
        path: '/tasks',
        name: AppRoute.tasks.name,
        builder: (_, _) => const TasksListScreen(),
        routes: [
          GoRoute(
            path: ':id',
            name: AppRoute.task.name,
            builder: (_, state) =>
                TaskScreen(taskId: state.pathParameters['id']!),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  ref.listen(appStartupProvider, fireImmediately: true, (_, next) {
    if (next is! AsyncData) return;
    ref.listen(currentUserIdProvider, (_, _) => router.refresh());
  });
  return router;
}
