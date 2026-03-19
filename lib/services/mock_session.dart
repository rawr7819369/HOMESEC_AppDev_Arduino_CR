import 'package:flutter/foundation.dart';

/// Phase 1 (UI): simple mock session state.
class MockSession {
  MockSession._();

  static final ValueNotifier<bool> isAdmin = ValueNotifier<bool>(true);
}

