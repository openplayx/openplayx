/// One seek preview, from the first movement to its commit or cancel.
///
/// Whoever began it (a drag, the TV timeline, a precise mode) keeps this
/// handle. Once the session is closed, replaced or left behind by its media,
/// every call on the handle does nothing, so late input is harmless.
class SeekSession {
  SeekSession._(this._owner, this.generation, this.origin) : _target = origin;
  final SeekPreview _owner;

  /// Media this preview belongs to.
  final int generation;

  /// Position the preview started from.
  final Duration origin;

  Duration _target;

  /// Previewed position; nothing was submitted yet.
  Duration get target => _target;

  /// Whether this preview is shown and can still be committed.
  bool get active => identical(_owner.current, this);

  /// Previews [target], clamped to the media.
  void update(Duration target) => _owner._update(this, target);

  /// Submits the target once. False when there was nothing left to submit.
  bool commit() => _owner._commit(this);

  /// Drops the preview without a seek. False when it was closed already.
  bool cancel() => _owner._close(this, cancelled: true);
}

/// Owns the only [SeekSession] of a player. It holds no position of the
/// player and never seeks itself: [onCommit] hands a target to the shared
/// seek path, which tracks it from there.
class SeekPreview {
  SeekPreview({
    required this.generation,
    required this.canSeek,
    required this.duration,
    required this.onPreview,
    required this.onCommit,
    required this.onCancel,
    required this.onChanged,
  });

  /// Identity of the current media; changes when media opens or stops.
  final int Function() generation;
  final bool Function() canSeek;
  final Duration Function() duration;

  final void Function(Duration target) onPreview, onCommit;

  /// A preview was dropped; its target must not be used.
  final void Function() onCancel;

  /// A preview began, moved or closed. Called before [onCommit].
  final void Function() onChanged;

  SeekSession? _session;

  bool _valid(SeekSession session) =>
      session.generation == generation() && canSeek();

  /// The preview to show, null when there is none.
  SeekSession? get current {
    final session = _session;
    return session != null && _valid(session) ? session : null;
  }

  /// Starts a preview at [origin] and drops an earlier one. Null when the
  /// media cannot seek.
  SeekSession? begin(Duration origin) {
    cancel();
    if (!canSeek()) return null;
    final session = SeekSession._(this, generation(), origin);
    _session = session;
    onChanged();
    return session;
  }

  /// Drops the current preview; false when there was none.
  bool cancel() => _session?.cancel() ?? false;

  /// Drops a preview whose media changed or can no longer seek. Call it
  /// after every playback change.
  void sync() {
    final session = _session;
    if (session != null && !_valid(session)) session.cancel();
  }

  /// Like [cancel], for an owner that can no longer be updated.
  void dispose() {
    if (_session == null) return;
    _session = null;
    onCancel();
  }

  void _update(SeekSession session, Duration target) {
    if (!identical(_session, session)) return;
    if (!_valid(session)) {
      session.cancel();
      return;
    }
    final end = duration();
    if (target > end) target = end;
    if (target.isNegative) target = Duration.zero;
    session._target = target;
    onChanged();
    onPreview(target);
  }

  bool _commit(SeekSession session) {
    if (!identical(_session, session)) return false;
    if (!_valid(session)) {
      session.cancel();
      return false;
    }
    _close(session, cancelled: false);
    onCommit(session._target);
    return true;
  }

  bool _close(SeekSession session, {required bool cancelled}) {
    if (!identical(_session, session)) return false;
    _session = null;
    if (cancelled) onCancel();
    onChanged();
    return true;
  }
}
