import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/task.dart';

part 'archive_repository.g.dart';

/// Finished tasks that left the list, kept in memory like the others.
class ArchiveRepository {
  final _titles = <String>[];

  Future<int> fetchCount() async => _titles.length;

  Future<void> add(List<Task> tasks) async =>
      _titles.addAll([for (final task in tasks) task.title]);
}

@Riverpod(keepAlive: true)
ArchiveRepository archiveRepository(Ref ref) => ArchiveRepository();

@riverpod
Future<int> archivedCount(Ref ref) =>
    ref.watch(archiveRepositoryProvider).fetchCount();
