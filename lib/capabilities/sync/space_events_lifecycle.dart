import 'package:flutter/widgets.dart';

import '../../data/sync/sync_service.dart';

/// Keeps the Space change-hint socket open only while the App is visible.
/// iOS suspends sockets in the background anyway; closing them explicitly
/// avoids reconnect storms and lets the server forget idle devices.
class SpaceEventsLifecycle with WidgetsBindingObserver {
  SpaceEventsLifecycle(this.sync);
  final AccountSyncService sync;
  bool _attached = false;

  void attach() {
    if (_attached) return;
    // Throws without a widgets binding; then this stays detached.
    WidgetsBinding.instance.addObserver(this);
    _attached = true;
    final state = WidgetsBinding.instance.lifecycleState;
    if (state != null) didChangeAppLifecycleState(state);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    sync.setForeground(
      state == AppLifecycleState.resumed || state == AppLifecycleState.inactive,
    );
  }

  void detach() {
    if (!_attached) return;
    _attached = false;
    WidgetsBinding.instance.removeObserver(this);
  }
}
