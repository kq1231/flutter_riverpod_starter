import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../common_widgets/async_value_widget.dart';
import '../../../../common_widgets/feedback.dart';
import '../../../../routing/app_router.dart';
import '../../data/archive_repository.dart';
import '../../data/tasks_repository.dart';
import '../../domain/task.dart';
import '../task/task_controller.dart';
import 'tasks_list_controller.dart';

class TasksListScreen extends ConsumerWidget {
  const TasksListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      tasksListControllerProvider,
      (_, next) => showErrorOf(context, next),
    );
    final archived = ref.watch(archivedCountProvider).value ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: [
          IconButton(
            tooltip: 'Archive finished tasks ($archived archived)',
            icon: Badge.count(
              count: archived,
              isLabelVisible: archived > 0,
              child: const Icon(Icons.archive_outlined),
            ),
            onPressed: () => ref
                .read(tasksListControllerProvider.notifier)
                .archiveFinished(),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: AsyncValueWidget(
              value: ref.watch(tasksListProvider),
              onRetry: () => ref.invalidate(tasksListProvider),
              data: (tasks) => tasks.isEmpty
                  ? const Center(child: Text('Nothing to do.'))
                  : ListView(
                      children: [
                        for (final task in tasks)
                          _TaskTile(key: ValueKey(task.id), task: task),
                      ],
                    ),
            ),
          ),
          const SafeArea(top: false, child: _NewTaskField()),
        ],
      ),
    );
  }
}

class _TaskTile extends ConsumerWidget {
  const _TaskTile({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = taskControllerProvider(task.id);
    ref.listen(provider, (_, next) => showErrorOf(context, next));

    return ListTile(
      leading: Checkbox(
        value: task.isDone,
        onChanged: ref.watch(provider).isLoading
            ? null
            : (isDone) => ref.read(provider.notifier).setDone(task, isDone!),
      ),
      title: Text(task.title),
      onTap: () =>
          context.goNamed(AppRoute.task.name, pathParameters: {'id': task.id}),
    );
  }
}

class _NewTaskField extends ConsumerStatefulWidget {
  const _NewTaskField();

  @override
  ConsumerState<_NewTaskField> createState() => _NewTaskFieldState();
}

class _NewTaskFieldState extends ConsumerState<_NewTaskField> {
  final _title = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final error = Task.titleError(_title.text);
    if (error != null) return showMessage(context, error);
    final added = await ref
        .read(tasksListControllerProvider.notifier)
        .addTask(_title.text);
    if (added && mounted) _title.clear();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: TextField(
      controller: _title,
      onSubmitted: (_) => _add(),
      decoration: InputDecoration(
        labelText: 'New task',
        suffixIcon: IconButton(
          tooltip: 'Add',
          icon: const Icon(Icons.add),
          onPressed: _add,
        ),
      ),
    ),
  );
}
