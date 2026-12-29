// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the user does to one task. The state holds no data, only whether the
/// last change is running or failed; the data comes from [taskProvider].

@ProviderFor(TaskController)
final taskControllerProvider = TaskControllerFamily._();

/// What the user does to one task. The state holds no data, only whether the
/// last change is running or failed; the data comes from [taskProvider].
final class TaskControllerProvider
    extends $AsyncNotifierProvider<TaskController, void> {
  /// What the user does to one task. The state holds no data, only whether the
  /// last change is running or failed; the data comes from [taskProvider].
  TaskControllerProvider._({
    required TaskControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'taskControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$taskControllerHash();

  @override
  String toString() {
    return r'taskControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TaskController create() => TaskController();

  @override
  bool operator ==(Object other) {
    return other is TaskControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$taskControllerHash() => r'972c545b588b3a6f115679ac942be1b6e73dffbc';

/// What the user does to one task. The state holds no data, only whether the
/// last change is running or failed; the data comes from [taskProvider].

final class TaskControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          TaskController,
          AsyncValue<void>,
          void,
          FutureOr<void>,
          String
        > {
  TaskControllerFamily._()
    : super(
        retry: null,
        name: r'taskControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// What the user does to one task. The state holds no data, only whether the
  /// last change is running or failed; the data comes from [taskProvider].

  TaskControllerProvider call(String taskId) =>
      TaskControllerProvider._(argument: taskId, from: this);

  @override
  String toString() => r'taskControllerProvider';
}

/// What the user does to one task. The state holds no data, only whether the
/// last change is running or failed; the data comes from [taskProvider].

abstract class _$TaskController extends $AsyncNotifier<void> {
  late final _$args = ref.$arg as String;
  String get taskId => _$args;

  FutureOr<void> build(String taskId);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
