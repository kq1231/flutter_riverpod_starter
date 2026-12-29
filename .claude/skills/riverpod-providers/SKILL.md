---
name: riverpod-providers
description: Use when writing or changing a Riverpod provider, when code uses StateProvider, FutureProvider, StateNotifier, AutoDispose names or typed refs such as TaskRef, or when a .g.dart file is missing or out of date.
---

# Providers with Riverpod Generator

Every provider is an annotated function or class, and the generator writes the rest. From `features/tasks/data/tasks_repository.dart`:

```dart
part 'tasks_repository.g.dart';

@Riverpod(keepAlive: true)
TasksRepository tasksRepository(Ref ref) => TasksRepository();

@riverpod
Future<List<Task>> tasksList(Ref ref) =>
    ref.watch(tasksRepositoryProvider).fetchTasks();

@riverpod
Future<Task> task(Ref ref, String id) =>
    ref.watch(tasksRepositoryProvider).fetchTask(id);
```

The file imports `package:riverpod_annotation/riverpod_annotation.dart`. After any change to an annotated function or class: `dart run build_runner build`.

| You need | Write | You get |
|---|---|---|
| a repository, a client, the router | `@Riverpod(keepAlive: true)` function | lives as long as the app |
| data for a screen | `@riverpod` function returning a `Future` | loads on first watch, dropped when no screen uses it |
| live data | `@riverpod` function returning a `Stream` | the newest value |
| data by id or filter | more parameters after `ref` | `taskProvider(id)`, one per argument |
| any of these, used by a `keepAlive` provider | `@Riverpod(keepAlive: true)` | both live equally long; the analyzer warns otherwise |
| something the user does | `@riverpod` class | a controller, see riverpod-controllers |

Names: `task` becomes `taskProvider`, `TaskController` becomes `taskControllerProvider`.

## Which ref call

- `ref.watch` in a widget's `build` and in a provider's body: it runs again when the value changes.
- `ref.read` in callbacks and in controller methods: the value now, once.
- `ref.listen` in `build` for things that are not drawn, such as a message.
- `ref.invalidate(taskProvider(id))` reads one again; `ref.invalidate(taskProvider)` reads every id again.

Widgets: `ConsumerWidget` by default, `ConsumerStatefulWidget` only for a text controller, focus node or animation.

## Mistakes

- `TaskRef ref`: gone in Riverpod 3. It is plain `Ref` everywhere.
- `StateProvider`, `StateNotifierProvider`, `AutoDispose...`: old forms. Use the table.
- `valueOrNull`: gone. `AsyncValue.value` is nullable itself.
- Two providers in different files that generate the same name. Name the function after what it returns.
- An object as a family argument without `==`: each build makes a new provider and loads for ever. Pass an id, an enum or a record.
- `custom_lint` for riverpod_lint. It is an analyzer plugin now, under `plugins:` in `analysis_options.yaml`.

Sources: https://riverpod.dev/docs/concepts/about_code_generation and https://riverpod.dev/docs/3.0_migration
