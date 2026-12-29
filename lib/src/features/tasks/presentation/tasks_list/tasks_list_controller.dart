import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../application/archive_service.dart';
import '../../data/archive_repository.dart';
import '../../data/tasks_repository.dart';

part 'tasks_list_controller.g.dart';

/// What the user does to the list as a whole.
@riverpod
class TasksListController extends _$TasksListController {
  @override
  FutureOr<void> build() {}

  Future<bool> addTask(String title) =>
      _run(() => ref.read(tasksRepositoryProvider).addTask(title.trim()));

  Future<bool> archiveFinished() =>
      _run(() => ref.read(archiveServiceProvider).archiveFinished());

  Future<bool> _run(Future<void> Function() change) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(change);
    if (!ref.mounted) return !result.hasError;
    state = result;
    ref
      ..invalidate(tasksListProvider)
      ..invalidate(archivedCountProvider);
    return !result.hasError;
  }
}
