import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../common_widgets/async_value_widget.dart';
import '../../../../common_widgets/feedback.dart';
import '../../data/tasks_repository.dart';
import '../../domain/task.dart';
import 'task_controller.dart';

class TaskScreen extends ConsumerWidget {
  const TaskScreen({super.key, required this.taskId});

  final String taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task')),
      body: AsyncValueWidget(
        value: ref.watch(taskProvider(taskId)),
        onRetry: () => ref.invalidate(taskProvider(taskId)),
        data: (task) => _TaskForm(task: task),
      ),
    );
  }
}

/// Stateful only for the text field. What is stored stays in providers.
class _TaskForm extends ConsumerStatefulWidget {
  const _TaskForm({required this.task});

  final Task task;

  @override
  ConsumerState<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends ConsumerState<_TaskForm> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.task.title);

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  TaskController get _controller =>
      ref.read(taskControllerProvider(widget.task.id).notifier);

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final saved = await _controller.rename(widget.task, _title.text);
    if (saved && mounted) Navigator.pop(context);
  }

  Future<void> _delete() async {
    final deleted = await _controller.delete();
    if (deleted && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final provider = taskControllerProvider(widget.task.id);
    ref.listen(provider, (_, next) => showErrorOf(context, next));
    final isBusy = ref.watch(provider).isLoading;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _title,
            decoration: const InputDecoration(labelText: 'What to do'),
            validator: (value) => Task.titleError(value ?? ''),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: isBusy ? null : _save,
            child: const Text('Save'),
          ),
          TextButton(
            onPressed: isBusy ? null : _delete,
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
