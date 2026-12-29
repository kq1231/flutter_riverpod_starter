import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../exceptions/app_exception.dart';
import '../domain/task.dart';

part 'tasks_repository.g.dart';

/// The only code that knows where tasks are kept. This one keeps them in
/// memory and waits as a server would: put your backend's calls in its place
/// and nothing else has to change.
class TasksRepository {
  final _rows = <String, Map<String, dynamic>>{};
  var _nextId = 1;

  Future<void> open() async {
    await _answer();
    for (final title in ['Read the README', 'Rename the app']) {
      await addTask(title);
    }
  }

  Future<List<Task>> fetchTasks() async {
    await _answer();
    return _rows.values.map(Task.fromJson).toList();
  }

  Future<Task> fetchTask(String id) async {
    await _answer();
    final row = _rows[id];
    if (row == null) throw const AppException('This task no longer exists.');
    return Task.fromJson(row);
  }

  Future<void> addTask(String title) async {
    final id = '${_nextId++}';
    await saveTask(Task(id: id, title: title));
  }

  Future<void> saveTask(Task task) async {
    await _answer();
    _rows[task.id] = task.toJson();
  }

  Future<void> deleteTasks(Iterable<String> ids) async {
    await _answer();
    ids.toList().forEach(_rows.remove);
  }

  Future<void> _answer() => Future.delayed(const Duration(milliseconds: 200));
}

@Riverpod(keepAlive: true)
TasksRepository tasksRepository(Ref ref) => TasksRepository();

@riverpod
Future<List<Task>> tasksList(Ref ref) =>
    ref.watch(tasksRepositoryProvider).fetchTasks();

@riverpod
Future<Task> task(Ref ref, String id) =>
    ref.watch(tasksRepositoryProvider).fetchTask(id);
