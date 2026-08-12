import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'refresh_manager.dart';
import 'refresh_module.dart';

mixin RefreshListener<T extends ConsumerStatefulWidget>
on ConsumerState<T> {
  StreamSubscription<RefreshModule>? _subscription;

  void listenForRefresh({
    required RefreshModule module,
    required Future<void> Function() onRefresh,
  }) {
    _subscription?.cancel();

    _subscription = RefreshManager.stream.listen((event) async {
      if (!mounted) return;

      if (event == module) {
        await onRefresh();
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}