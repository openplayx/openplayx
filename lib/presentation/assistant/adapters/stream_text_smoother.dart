import 'dart:async';

import 'package:flutter/foundation.dart';

/// Coalesces incoming tokens into readable batches rather than revealing a
/// few characters every frame. Prefer complete lines; a short deadline also
/// releases replies without newlines and the trailing partial line.
class StreamTextSmoother {
  StreamTextSmoother(this._onChanged);
  final VoidCallback _onChanged;

  static const batchDelay = Duration(milliseconds: 120);
  static const maxWait = Duration(milliseconds: 220);

  /// Approximate line width: CJK and emoji count as two display cells. Actual
  /// wrapping is left to the message widget and its available width.
  static const lineWidth = 80;
  static const replayLimit = 200;

  final _shown = <String, int>{};
  final _targets = <String, String>{};
  final _timers = <String, Timer>{};
  bool _disposed = false;

  String view(String id, String text, {required bool live}) {
    if (_disposed) return text;
    if (!live) {
      // Completion, cancellation and errors flush the tail immediately.
      _forget(id);
      return text;
    }
    final shown = _shown.putIfAbsent(
      id,
      () => text.length > replayLimit ? text.length : 0,
    );
    _targets[id] = text;
    if (shown < text.length) _schedule(id);
    return text.substring(0, shown.clamp(0, text.length));
  }

  bool revealing(String id) => (_shown[id] ?? 0) < (_targets[id]?.length ?? 0);

  void _schedule(String id) {
    _timers.putIfAbsent(id, () => Timer(batchDelay, () => _flush(id)));
  }

  void _flush(String id, {bool force = false}) {
    _timers.remove(id);
    final text = _targets[id];
    if (_disposed || text == null) return;
    final shown = _shown[id]!;
    final pending = text.substring(shown);
    if (pending.isEmpty) return;
    final newline = pending.lastIndexOf('\n');
    final cells = pending.runes.fold<int>(
      0,
      (width, rune) => width + (rune >= 0x2E80 ? 2 : 1),
    );
    final end = force || cells >= lineWidth
        ? text.length
        : newline >= 0
        ? shown + newline + 1
        : shown;
    if (end == shown) {
      // This deadline is measured from the first pending token; receiving
      // more tokens does not keep postponing a short reply.
      _timers[id] = Timer(maxWait - batchDelay, () => _flush(id, force: true));
      return;
    }
    _shown[id] = end;
    if (end < text.length) {
      _timers[id] = Timer(maxWait - batchDelay, () => _flush(id, force: true));
    }
    _onChanged();
  }

  void _forget(String id) {
    _timers.remove(id)?.cancel();
    _shown.remove(id);
    _targets.remove(id);
  }

  void reset() {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
    _shown.clear();
    _targets.clear();
  }

  void dispose() {
    _disposed = true;
    reset();
  }
}
