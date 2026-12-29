import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../exceptions/app_exception.dart';

void showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

/// For `ref.listen` on a controller: says why a change failed.
void showErrorOf(BuildContext context, AsyncValue<void> next) {
  // While the next try runs, the state still carries the old error.
  if (next case AsyncError(:final error, isLoading: false)) {
    showMessage(context, errorText(error));
  }
}
