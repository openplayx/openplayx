import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:sqlite3/sqlite3.dart';

import 'space_upload_background.dart';

/// Enqueue OS work before suspension; an independent periodic job repairs the
/// small crash window between committing SQLite and scheduling one-off work.
class SpaceUploadRuntime with WidgetsBindingObserver {
  SpaceUploadRuntime(
    this.configuration,
    this.changes, {
    Future<void> Function()? enqueue,
  }) : _enqueue = enqueue ?? SpaceUploadScheduler().enqueue;
  final Database configuration;
  final Stream<void> changes;
  final Future<void> Function() _enqueue;
  StreamSubscription<void>? _changes;
  Timer? _debounce;
  bool _closed = false, _started = false;

  Future<void> start() async {
    if (_closed || _started) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    _changes = changes.listen((_) {
      _debounce?.cancel();
      _debounce = Timer(
        const Duration(milliseconds: 500),
        () => unawaited(_schedule()),
      );
    });
    await _schedule(force: true);
  }

  Future<void> _schedule({bool force = false}) async {
    if (_closed) return;
    try {
      if (force
          ? spaceUploadEnabled(configuration)
          : hasPendingSpaceUpload(configuration)) {
        await _enqueue();
      }
    } catch (_) {
      // SQLite is the source of truth. Startup and periodic recovery retry
      // scheduling even if the OS/plugin was temporarily unavailable.
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden) {
      _debounce?.cancel();
      unawaited(_schedule(force: true));
    } else if (state == AppLifecycleState.resumed) {
      unawaited(_schedule());
    }
  }

  Future<void> dispose() async {
    _closed = true;
    _debounce?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    await _changes?.cancel();
  }
}
