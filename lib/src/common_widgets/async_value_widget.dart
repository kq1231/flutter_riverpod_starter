import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../exceptions/app_exception.dart';

/// Shows a read: its data, its failure or a spinner. Data stays on screen
/// while it is read again, with a banner above it if that fails.
class AsyncValueWidget<T> extends StatelessWidget {
  const AsyncValueWidget({
    super.key,
    required this.value,
    required this.onRetry,
    required this.data,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) data;

  @override
  Widget build(BuildContext context) {
    final error = value.error;
    if (value.hasValue) {
      return Column(
        children: [
          if (error != null)
            MaterialBanner(
              content: Text(errorText(error)),
              actions: [
                TextButton(onPressed: onRetry, child: const Text('Try again')),
              ],
            ),
          Expanded(child: data(value.requireValue)),
        ],
      );
    }
    return error != null
        ? ErrorMessage(error: error, onRetry: onRetry)
        : const Center(child: CircularProgressIndicator());
  }
}

/// A failure in place of the content, with a way to try again.
class ErrorMessage extends StatelessWidget {
  const ErrorMessage({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Text(errorText(error), textAlign: TextAlign.center),
          FilledButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    ),
  );
}
