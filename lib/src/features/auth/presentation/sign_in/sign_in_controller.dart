import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/auth_repository.dart';

part 'sign_in_controller.g.dart';

@riverpod
class SignInController extends _$SignInController {
  @override
  FutureOr<void> build() {}

  Future<bool> signIn(String email) =>
      _run(() => ref.read(authRepositoryProvider).signIn(email.trim()));

  Future<bool> _run(Future<void> Function() change) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(change);
    // The screen may have closed meanwhile, and a disposed ref throws.
    if (!ref.mounted) return !result.hasError;
    state = result;
    return !result.hasError;
  }
}
