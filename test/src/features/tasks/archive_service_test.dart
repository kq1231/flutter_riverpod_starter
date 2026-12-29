import 'package:flutter_riverpod_starter/src/features/tasks/application/archive_service.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/data/archive_repository.dart';
import 'package:flutter_riverpod_starter/src/features/tasks/domain/task.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fake_tasks_repository.dart';

class _FullArchive extends Fake implements ArchiveRepository {
  @override
  Future<void> add(List<Task> tasks) async => throw Exception('full');
}

void main() {
  const open = Task(id: '1', title: 'Open');
  const finished = Task(id: '2', title: 'Finished', isDone: true);

  test('moves only the finished tasks', () async {
    final tasks = FakeTasksRepository([open, finished]);
    final archive = ArchiveRepository();

    await ArchiveService(tasks, archive).archiveFinished();

    expect(tasks.tasks, [open]);
    expect(await archive.fetchCount(), 1);
  });

  test('keeps the tasks when the archive refuses them', () async {
    final tasks = FakeTasksRepository([open, finished]);

    await expectLater(
      ArchiveService(tasks, _FullArchive()).archiveFinished(),
      throwsException,
    );

    expect(tasks.tasks, [open, finished]);
  });
}
