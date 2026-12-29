import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/data/tasks_repository.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/domain/task.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/presentation/task/task_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fake_tasks_repository.dart';

void main() {
  test('a refused change ends as an error and returns false', () async {
    const task = Task(id: '1', title: 'Water the plants');
    final repository = FakeTasksRepository([task])
      ..refusal = Exception('refused');
    final container = ProviderContainer.test(
      overrides: [tasksRepositoryProvider.overrideWithValue(repository)],
    );
    final provider = taskControllerProvider(task.id);
    // Without a listener the controller is disposed between two lines.
    container.listen(provider, (_, _) {});
    final controller = container.read(provider.notifier);

    expect(await controller.setDone(task, true), isFalse);
    expect(container.read(provider).hasError, isTrue);

    expect(await controller.setDone(task, true), isTrue);
    expect(container.read(provider).hasError, isFalse);
    expect(repository.tasks.single.isDone, isTrue);
  });
}
