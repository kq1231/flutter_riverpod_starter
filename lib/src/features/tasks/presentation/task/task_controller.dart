import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/tasks_repository.dart';
import '../../domain/task.dart';

part 'task_controller.g.dart';

/// What the user does to one task. The state holds no data, only whether the
/// last change is running or failed; the data comes from [taskProvider].
@riverpod
class TaskController extends _$TaskController {
  @override
  FutureOr<void> build(String taskId) {}

  Future<bool> setDone(Task task, bool isDone) =>
      _save(task.copyWith(isDone: isDone));

  Future<bool> rename(Task task, String title) =>
      _save(task.copyWith(title: title.trim()));

  /// Leaves [taskProvider] alone: reading a deleted task again would show an
  /// error while its screen closes.
  Future<bool> delete() =>
      _run(() => ref.read(tasksRepositoryProvider).deleteTasks([taskId]));

  Future<bool> _save(Task task) async {
    final saved = await _run(
      () => ref.read(tasksRepositoryProvider).saveTask(task),
    );
    if (ref.mounted) ref.invalidate(taskProvider(taskId));
    return saved;
  }

  /// True when the change was made. What shows it is read again either way: a
  /// refusal often means that the screen was out of date.
  Future<bool> _run(Future<void> Function() change) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(change);
    // The screen may have closed meanwhile, and a disposed ref throws.
    if (!ref.mounted) return !result.hasError;
    state = result;
    ref.invalidate(tasksListProvider);
    return !result.hasError;
  }
}
