import 'package:flutter_riverpod_starter/src/features/tasks/domain/task.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a title needs text and has a limit', () {
    expect(Task.titleError('   '), isNotNull);
    expect(Task.titleError('a' * Task.maxTitleLength), isNull);
    expect(Task.titleError('a' * (Task.maxTitleLength + 1)), isNotNull);
  });

  test('a task survives the way to JSON and back', () {
    const task = Task(id: '1', title: 'Water the plants', isDone: true);
    expect(Task.fromJson(task.toJson()).toJson(), task.toJson());
  });
}
