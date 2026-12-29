import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../exceptions/app_exception.dart';

part 'auth_repository.g.dart';

class AuthRepository {
  final _changes = StreamController<String?>.broadcast();
  String? _userId;

  String? get currentUserId => _userId;

  Stream<String?> watchUserId() => _changes.stream;

  Future<void> signIn(String email) async {
    if (!email.contains('@')) {
      throw const AppException('Write your whole email address.');
    }
    _changes.add(_userId = email);
  }

  Future<void> signOut() async => _changes.add(_userId = null);

  void dispose() => _changes.close();
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  final repository = AuthRepository();
  ref.onDispose(repository.dispose);
  return repository;
}

@Riverpod(keepAlive: true)
Stream<String?> currentUserId(Ref ref) =>
    ref.watch(authRepositoryProvider).watchUserId();
