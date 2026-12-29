---
name: riverpod-controllers
description: Use when a button, form or gesture changes data (save, add, delete, toggle, sign in), when a screen must show that a change is running, or when a list stays old after a change.
---

# Controllers that change data

A read is a function provider. A change is a method on a controller. The controller's state holds no data, only whether the last change is running or failed, so its `build` returns nothing. From `features/tasks/presentation/task/task_controller.dart`:

```dart
@riverpod
class TaskController extends _$TaskController {
  @override
  FutureOr<void> build(String taskId) {}

  Future<bool> delete() =>
      _run(() => ref.read(tasksRepositoryProvider).deleteTasks([taskId]));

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
```

- One private `_run` per controller; the public methods are one line each.
- `_run` invalidates every provider that shows what changed, in this feature and in others. Look for them: search `lib/` for the repository's name.
- Methods return `Future<bool>`, so the widget knows whether to close, clear or say "Saved".
- Parameters of `build` (`taskId`) are fields in every method, and give each item its own running state.

In the widget, watch the controller in `build`. It shows the running state, and it keeps the controller alive while the change runs:

```dart
    final provider = taskControllerProvider(widget.task.id);
    ref.listen(provider, (_, next) => showErrorOf(context, next));
    final isBusy = ref.watch(provider).isLoading;
```

```dart
  Future<void> _delete() async {
    final deleted = await _controller.delete();
    if (deleted && mounted) Navigator.pop(context);
  }
```

## Mistakes

- `ref.read(xControllerProvider.notifier)` in a screen that neither watches nor listens to the controller: it is disposed at once, and its errors reach nobody.
- `ref` or `state` after an `await` without `ref.mounted`: Riverpod 3 throws.
- `try`/`catch` that prints. `AsyncValue.guard` keeps the error in the state, and `showErrorOf` shows it.
- Invalidating the provider of an item that was just deleted while its screen is still open: the screen reads it again and shows an error.
- Changing the list by hand in the controller. Invalidate, and let the read bring the truth. Keep data in a class provider only for paging or typing-speed changes.

Source: https://codewithandrea.com/articles/data-mutations-riverpod/
