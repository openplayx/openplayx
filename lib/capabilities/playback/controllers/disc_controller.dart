import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show Offset;
import 'package:openplayx_playback/playback.dart';

import 'player_attempt.dart';

/// Titles and menu of the playing disc. Engines do not announce changes, and
/// a disc moves between titles by itself, so this asks them while one plays.
class DiscController extends ChangeNotifier {
  DiscController({
    required this.backend,
    required this.attempt,
    required this.onTitleChanged,
    required this.onTitleSettling,
  });

  final PlayerBackend backend;
  final PlayerAttempt attempt;

  /// Another title plays now; what belongs to the old one is outdated.
  final void Function() onTitleChanged;

  /// Called on a few polls after [onTitleChanged]: engines name the new title
  /// before they know what is in it.
  final void Function() onTitleSettling;
  static const _settlingPolls = 8;
  int _settling = 0;

  /// Whether the title was started from a menu, which also chooses languages.
  bool get cameFromMenu => _cameFromMenu;
  bool _cameFromMenu = false;

  static const _interval = Duration(milliseconds: 500);
  static const _extensions = ['.iso', '.img', '.nrg', '.bin', '.ifo'];

  static bool mayBeDisc(Uri uri) =>
      const {'dvd', 'bluray'}.contains(uri.scheme) ||
      _extensions.any(uri.path.toLowerCase().endsWith);

  Timer? _timer;
  bool _asking = false, _disposed = false, _expected = false;
  int _generation = 0;
  int? _lastTitle;

  /// Answers without a disc since the media opened.
  int _misses = 0;
  PlayerDiscState? _state;

  List<PlayerDiscTitle> get titles => _state?.titles ?? const [];
  int? get current => _state?.current;
  bool get menuActive => _state?.menuActive ?? false;
  PlayerDiscTitle? get menu =>
      titles.where((title) => title.isMenu).firstOrNull;

  /// Whether there is anything to choose.
  bool get isEmpty => titles.length < 2;

  /// Titles worth listing: not the fragments discs are padded with.
  List<PlayerDiscTitle> get films => [
    for (final title in titles)
      if (!title.isMenu &&
          (title.id == current ||
              title.duration == Duration.zero ||
              title.duration >= const Duration(seconds: 1)))
        title,
  ];

  /// Number of a title as printed on discs, counted without the menu.
  int numberOf(PlayerDiscTitle title) =>
      titles.where((t) => !t.isMenu).toList().indexOf(title) + 1;

  /// Whether the position is one in the main film. The history of a disc
  /// holds a single position, which menus and extras must not replace.
  bool get tracksPosition {
    if (!_expected) return true;
    final state = _state;
    if (state == null || state.menuActive) return false;
    final playing = state.titles
        .where((title) => title.id == state.current)
        .firstOrNull;
    if (playing == null ||
        playing.isMenu ||
        state.titles.any((title) => title.duration > playing.duration)) {
      return false;
    }
    // Right after a change the engine may still report the menu's times.
    return _settling == 0 ||
        (backend.value.duration - playing.duration).abs() <=
            const Duration(seconds: 2);
  }

  /// Whether the viewer picked a place in the film from the menu, such as a
  /// scene, which counts more than where they stopped last time.
  bool get choseStart =>
      _cameFromMenu &&
      tracksPosition &&
      backend.value.position > const Duration(seconds: 10);

  /// [uri] is being opened.
  void open(Uri uri) {
    reset();
    if (!mayBeDisc(uri)) return;
    _expected = true;
    _timer = Timer.periodic(_interval, (_) => unawaited(refresh()));
  }

  void reset() {
    _generation++;
    _timer?.cancel();
    _timer = null;
    _expected = false;
    _lastTitle = null;
    _settling = 0;
    _cameFromMenu = false;
    _misses = 0;
    _set(null);
  }

  Future<void> refresh() async {
    if (_asking || _disposed || !_expected) return;
    final status = backend.value.status;
    if (status != PlaybackStatus.playing &&
        status != PlaybackStatus.paused &&
        status != PlaybackStatus.ended) {
      return;
    }
    _asking = true;
    final generation = _generation;
    try {
      final next = await backend.getDiscState();
      if (_disposed || generation != _generation) return;
      if (next == null) {
        // An image without a film disc in it plays like any file.
        if (_state == null &&
            backend.value.duration > Duration.zero &&
            ++_misses >= 4) {
          _expected = false;
          _timer?.cancel();
          notifyListeners();
        }
        return;
      }
      final last = _lastTitle;
      _lastTitle = next.current;
      final changed = last != null && next.current != last;
      if (changed) {
        _settling = _settlingPolls;
        _cameFromMenu = menuActive;
      }
      _set(next);
      if (changed) {
        onTitleChanged();
      } else if (_settling > 0) {
        _settling--;
        onTitleSettling();
      }
    } catch (_) {
      // The disc still plays without its titles.
    } finally {
      _asking = false;
    }
  }

  Future<void> select(PlayerDiscTitle title) =>
      _change(() => backend.setDiscTitle(title.id));

  Future<void> send(PlayerDiscAction action) =>
      action == PlayerDiscAction.select
      ? _change(() => backend.sendDiscAction(action))
      : _quiet(() => backend.sendDiscAction(action));

  bool get supportsPointer => backend.supportsDiscPointer;

  DateTime? _pointed;

  void point(Offset position) {
    final now = DateTime.now();
    if (_pointed != null && now.difference(_pointed!).inMilliseconds < 40) {
      return;
    }
    _pointed = now;
    unawaited(_quiet(() => backend.sendDiscPointer(position)));
  }

  Future<void> click(Offset position) =>
      _change(() => backend.sendDiscPointer(position, click: true));

  PlayerDeinterlace _deinterlace = PlayerDeinterlace.auto;

  /// Stays for later media, as the engines keep it too.
  PlayerDeinterlace get deinterlace => _deinterlace;

  Future<void> setDeinterlace(PlayerDeinterlace mode) async {
    if (await attempt(() => backend.setDeinterlace(mode)) && !_disposed) {
      _deinterlace = mode;
      notifyListeners();
    }
  }

  Future<void> _quiet(Future<void> Function() action) async {
    try {
      await action();
    } catch (_) {
      // Where there is no button, a disc refuses.
    }
  }

  /// [action] may start another title; ask soon instead of at the next tick.
  Future<void> _change(Future<void> Function() action) async {
    final generation = _generation;
    await _quiet(action);
    if (_disposed || generation != _generation) return;
    await refresh();
  }

  void _set(PlayerDiscState? next) {
    final old = _state;
    _state = next;
    if (old?.current != next?.current ||
        old?.menuActive != next?.menuActive ||
        old?.titles.length != next?.titles.length) {
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
