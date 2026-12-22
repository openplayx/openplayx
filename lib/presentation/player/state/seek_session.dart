/// The part of the media that a precise preview covers.
typedef SeekRange = ({Duration start, Duration end});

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

  /// The timeline while the preview is precise, null while it is coarse.
  SeekRange? get range => _range;
  SeekRange? _range;

  /// A precise preview that stays open without a finger on it. Only [commit]
  /// submits it.
  bool get kept => _kept;
  bool _kept = false;

  /// A drag came back to [origin] and is held there.
  bool get atOrigin => _atOrigin;
  bool _atOrigin = false;

  /// The drag was far enough from [origin] for a return to mean something.
  bool _left = false;

  /// Where the current drag began, null without one.
  Duration? get grabbed => _grabbed;
  Duration? _grabbed;

  /// Whether this preview is shown and can still be committed.
  bool get active => identical(_owner.current, this);

  /// Previews [target], clamped to the media. A precise range moves along.
  void update(Duration target) {
    _atOrigin = false;
    _owner._update(this, target);
  }

  /// Zooms in around the target, which stays.
  void refine() {
    if (_range != null || !active) return;
    _range = _rangeAround(_target, _owner.duration());
    _owner.onChanged();
  }

  /// Back to the whole timeline, with the same target.
  void coarsen() {
    if (_range == null || !active) return;
    _range = null;
    _kept = false;
    _owner.onChanged();
  }

  /// Opens the precise preview for keys, buttons and further drags.
  void keep() {
    if (!active) return;
    _kept = true;
    refine();
  }

  /// A drag begins.
  void grab() => _grabbed = _target;

  /// The drag moved to [target], within the range of a precise preview. One
  /// pixel of it is [perPixel] of time.
  ///
  /// Coming back to [origin] the drag is held there until it is well away
  /// again, so that jitter at the edge neither moves nor reports anything.
  void drag(Duration target, {Duration perPixel = Duration.zero}) {
    if (_grabbed == null || !active) return;
    final range = _range;
    final length = _owner.duration();
    var near = length ~/ _snapPart;
    if (near > _snapTime) near = _snapTime;
    if (near < perPixel * _snapPixels) near = perPixel * _snapPixels;
    final distance = (target - origin).abs();
    _left = _left || distance > near * 2;
    final held =
        _left &&
        distance <= (_atOrigin ? near * 2 : near) &&
        (range == null || origin >= range.start && origin <= range.end);
    if (held) {
      target = origin;
    } else if (range != null) {
      if (target < range.start) target = range.start;
      if (target > range.end) target = range.end;
    }
    final snapped = held && !_atOrigin;
    _atOrigin = held;
    _owner._update(this, target);
    if (snapped) _owner.onSnap();
  }

  /// The drag ended: a precise preview stays open, a coarse one is submitted,
  /// or dropped at its [origin].
  void letGo() {
    if (_grabbed == null) return;
    _grabbed = null;
    if (_range != null) {
      _kept = true;
    } else {
      _atOrigin ? cancel() : commit();
    }
  }

  /// Something else took the drag away: undone in a preview that was already
  /// open, else that goes with it.
  void interrupt() {
    if (!_kept) {
      cancel();
      return;
    }
    final from = _grabbed;
    _grabbed = null;
    if (from != null) update(from);
  }

  /// How near a drag comes to [origin] to be held, whichever of time and
  /// pixels is more; short media take this part of their length instead of
  /// the time. It leaves at twice the distance.
  static const _snapTime = Duration(milliseconds: 500);
  static const _snapPart = 50, _snapPixels = 8;

  /// Thirty seconds either way: more where one pixel of a very long timeline
  /// is about that, less in media hardly longer than the range. At the ends
  /// of the media it moves aside instead of shrinking.
  static SeekRange _rangeAround(Duration target, Duration length) {
    var half = length ~/ 240;
    if (half < const Duration(seconds: 30)) half = const Duration(seconds: 30);
    if (half > const Duration(minutes: 2)) half = const Duration(minutes: 2);
    if (half > length ~/ 4) half = length ~/ 4;
    var start = target - half;
    if (start > length - half * 2) start = length - half * 2;
    if (start.isNegative) start = Duration.zero;
    return (start: start, end: start + half * 2);
  }

  void _moveTo(Duration target) {
    _target = target;
    final range = _range;
    if (range == null) return;
    final by = target < range.start
        ? target - range.start
        : target > range.end
        ? target - range.end
        : Duration.zero;
    _range = (start: range.start + by, end: range.end + by);
  }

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
    required this.onSnap,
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

  /// A drag came back to where its preview started.
  final void Function() onSnap;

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
    session._moveTo(target);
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
