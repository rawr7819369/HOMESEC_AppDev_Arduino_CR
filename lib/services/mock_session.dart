import 'package:flutter/foundation.dart';

/// Phase 1 (UI): simple mock session/user state.
class MockUser {
  const MockUser({
    required this.name,
    required this.email,
    required this.isAdmin,
  });

  final String name;
  final String email;
  final bool isAdmin;
}

class MockSession {
  MockSession._();

  static final ValueNotifier<MockUser?> currentUser = ValueNotifier<MockUser?>(null);

  static bool get isLoggedIn => currentUser.value != null;
  static bool get isAdmin => currentUser.value?.isAdmin ?? false;

  static void signIn({
    required String name,
    required String email,
    required bool isAdmin,
  }) {
    currentUser.value = MockUser(name: name, email: email, isAdmin: isAdmin);
  }

  static void signOut() {
    currentUser.value = null;
  }
}

