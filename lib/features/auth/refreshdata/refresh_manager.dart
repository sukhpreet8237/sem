import 'dart:async';

import 'refresh_module.dart';

class RefreshManager {
  RefreshManager._();

  static final StreamController<RefreshModule> _controller =
  StreamController<RefreshModule>.broadcast();

  /// Listen for refresh events
  static Stream<RefreshModule> get stream => _controller.stream;

  /// Notify that a module has changed
  static void notify(RefreshModule module) {
    _controller.add(module);
  }
}