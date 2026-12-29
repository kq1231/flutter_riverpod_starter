// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the user does to the list as a whole.

@ProviderFor(TasksListController)
final tasksListControllerProvider = TasksListControllerProvider._();

/// What the user does to the list as a whole.
final class TasksListControllerProvider
    extends $AsyncNotifierProvider<TasksListController, void> {
  /// What the user does to the list as a whole.
  TasksListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tasksListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tasksListControllerHash();

  @$internal
  @override
  TasksListController create() => TasksListController();
}

String _$tasksListControllerHash() =>
    r'8a9afd459d73dc60e995c88a08c348e4dbc5f93b';

/// What the user does to the list as a whole.

abstract class _$TasksListController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
