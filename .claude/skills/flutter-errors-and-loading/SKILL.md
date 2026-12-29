---
name: flutter-errors-and-loading
description: Use when a screen shows loaded data, when handling exceptions or error messages, when a spinner never ends or flashes on refresh, or when AsyncValue.when is about to be written in a widget.
---

# Errors and loading

Three places, one job each:

1. **Repositories throw.** Where they know the sentence for the user, they throw `AppException('This task no longer exists.')`. Everything else they let through.
2. **`errorText`** in `lib/src/exceptions/app_exception.dart` turns any error into a sentence. A new backend's exceptions get a line there:

```dart
String errorText(Object error) => switch (error) {
  AppException(:final message) => message,
  SocketException() ||
  TimeoutException() => 'No connection. Check the internet and try again.',
  _ => 'Something went wrong. Please try again.',
};
```

3. **Widgets show.** A failed read stands in place of the content with "Try again"; a failed change is a short message over it.

A read, from `features/tasks/presentation/task/task_screen.dart`:

```dart
      body: AsyncValueWidget(
        value: ref.watch(taskProvider(taskId)),
        onRetry: () => ref.invalidate(taskProvider(taskId)),
        data: (task) => _TaskForm(task: task),
      ),
```

`AsyncValueWidget` fills the height it is given, so inside a `Column` it goes in an `Expanded`. It shows data whenever there is data, so a refresh never flashes a spinner, and a failed refresh keeps the old data under a banner.

A change, in `build` of the widget that starts it:

```dart
    ref.listen(provider, (_, next) => showErrorOf(context, next));
```

## Mistakes

- `Text('Error: $error')`: the user reads code. Use `errorText`.
- `value.when(...)` in a screen: it hides old data behind an error after a failed refresh. Use `AsyncValueWidget`.
- A repository that catches an error and returns `[]` or null: the screen says "nothing here" when the network is down.
- Removing `retry: (_, _) => null` from `main.dart`: Riverpod then retries for a long time behind a spinner, and "Try again" appears late.
- Showing an `AsyncError` without checking `isLoading: false`: the old error shows again while the next try runs. `showErrorOf` checks it.

Sources: https://riverpod.dev/docs/concepts2/retry and https://codewithandrea.com/articles/async-value-widget-riverpod/
