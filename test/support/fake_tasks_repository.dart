import 'package:flutter_riverpod_starter/src/features/tasks/data/tasks_repository.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/domain/task.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers at once, and refuses the next call when [refusal] is set.
class FakeTasksRepository extends Fake implements TasksRepository {
  FakeTasksRepository([this.tasks = const []]);

  List<Task> tasks;
  Object? refusal;

  void _refuseIfAsked() {
    if (refusal case final error?) {
      refusal = null;
      throw error;
    }
  }

  @override
  Future<List<Task>> fetchTasks() async {
    _refuseIfAsked();
    return tasks;
  }

  @override
  Future<Task> fetchTask(String id) async {
    _refuseIfAsked();
    return tasks.firstWhere((task) => task.id == id);
  }

  @override
  Future<void> addTask(String title) async {
    _refuseIfAsked();
    tasks = [...tasks, Task(id: 'new-${tasks.length}', title: title)];
  }

  @override
  Future<void> saveTask(Task task) async {
    _refuseIfAsked();
    tasks = [for (final old in tasks) old.id == task.id ? task : old];
  }

  @override
  Future<void> deleteTasks(Iterable<String> ids) async {
    _refuseIfAsked();
    final gone = ids.toSet();
    tasks = [
      for (final task in tasks)
        if (!gone.contains(task.id)) task,
    ];
  }
}
