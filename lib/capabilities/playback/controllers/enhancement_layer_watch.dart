import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:openplayx_playback/playback.dart';

/// Finds out whether the Dolby Vision enhancement layer (FEL) of the playing
/// video is part of the picture. One sample tells little: single pictures can
/// miss the layer, and the player can give it up while it plays.
class EnhancementLayerWatch {
  EnhancementLayerWatch({
    required this.sample,
    required this.ready,
    required this.onChanged,
  });

  final Future<PlayerEnhancementLayer?> Function() sample;

  /// Whether the video is on the screen, so that a sample means something.
  final bool Function() ready;
  final VoidCallback onChanged;

  /// Samples without the layer until it counts as missing: before it was ever
  /// seen, and after.
  static const missesAtStart = 3, missesLater = 5;

  /// Samples without an answer until the video counts as one without a layer.
  static const unknownLimit = 20;

  /// Once there is an answer, only every so many seconds are checked.
  static const settledInterval = 5;

  /// Null while it is not known, and for video without this layer.
  PlayerEnhancementLayer? get state => _state;
  PlayerEnhancementLayer? _state;

  Timer? _timer;
  bool _busy = false;
  int _media = 0, _misses = 0, _unknown = 0, _wait = 0;

  /// Forgets the media.
  void reset() {
    _media++;
    _timer?.cancel();
    _timer = null;
    _state = null;
    _misses = _unknown = _wait = 0;
  }

  void follow(PlayerSnapshot snapshot) {
    final watch =
        snapshot.status == PlaybackStatus.playing &&
        !snapshot.isBuffering &&
        snapshot.videoSize != null &&
        _unknown < unknownLimit;
    if (!watch) {
      _timer?.cancel();
      _timer = null;
      _misses = 0;
    } else {
      _timer ??= Timer.periodic(
        const Duration(seconds: 1),
        (_) => unawaited(_check()),
      );
    }
  }

  Future<void> _check() async {
    if (_busy) return;
    if (!ready()) {
      _misses = 0;
      return;
    }
    if (_wait > 0) {
      _wait--;
      return;
    }
    final media = _media;
    _busy = true;
    try {
      final layer = await sample();
      if (media == _media && _timer != null && ready()) _add(layer);
    } catch (_) {
      // Without an answer there is nothing to tell.
    } finally {
      _busy = false;
    }
  }

  void _add(PlayerEnhancementLayer? layer) {
    switch (layer) {
      case null:
        if (_state == null && ++_unknown >= unknownLimit) {
          _timer?.cancel();
          _timer = null;
        }
      case PlayerEnhancementLayer.composited:
        _misses = 0;
        _settle(layer);
      case PlayerEnhancementLayer.baseOnly:
        _misses++;
        if (_misses >= (_state == null ? missesAtStart : missesLater) ||
            _state == layer) {
          _settle(layer);
        }
    }
  }

  void _settle(PlayerEnhancementLayer layer) {
    _wait = settledInterval - 1;
    if (_state == layer) return;
    _state = layer;
    onChanged();
  }
}
