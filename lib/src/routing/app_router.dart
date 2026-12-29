import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/tasks/presentation/task/task_screen.dart';
import '../features/tasks/presentation/tasks_list/tasks_list_screen.dart';

part 'app_router.g.dart';

/// The name of every route. Navigate with these, never with a path.
enum AppRoute { tasks, task }

@Riverpod(keepAlive: true)
GoRouter goRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: '/tasks',
    routes: [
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
  return router;
}
