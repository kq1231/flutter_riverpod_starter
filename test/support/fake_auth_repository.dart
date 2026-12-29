import 'dart:async';

import 'package:flutter_riverpod_starter/src/features/auth/data/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeAuthRepository extends Fake implements AuthRepository {
  FakeAuthRepository([this.currentUserId]);

  final _changes = StreamController<String?>.broadcast();
  Object? refusal;

  @override
  String? currentUserId;

  @override
  Stream<String?> watchUserId() => _changes.stream;

  @override
  Future<void> signIn(String email) async {
    if (refusal case final error?) throw error;
    _changes.add(currentUserId = email);
  }

  @override
  Future<void> signOut() async => _changes.add(currentUserId = null);
}
