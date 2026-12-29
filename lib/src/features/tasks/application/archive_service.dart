import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/archive_repository.dart';
import '../data/tasks_repository.dart';

part 'archive_service.g.dart';

/// A service because the work spans two repositories. A change that needs only
/// one goes straight from the controller to that repository.
class ArchiveService {
  const ArchiveService(this._tasks, this._archive);

  final TasksRepository _tasks;
  final ArchiveRepository _archive;

  Future<void> archiveFinished() async {
    final finished = [
      for (final task in await _tasks.fetchTasks())
        if (task.isDone) task,
    ];
    // Copy first: if the second step fails, nothing is lost.
    await _archive.add(finished);
    await _tasks.deleteTasks(finished.map((task) => task.id));
  }
}

@riverpod
ArchiveService archiveService(Ref ref) => ArchiveService(
  ref.watch(tasksRepositoryProvider),
  ref.watch(archiveRepositoryProvider),
);
