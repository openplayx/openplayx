import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';

import '../../../core/capabilities/media_preview_capability.dart';

/// One thumbnail: the part [source] of [image], which it shares with its
/// neighbours. Valid until the controller changes; keep a clone for longer.
class MediaPreviewFrame {
  const MediaPreviewFrame(this.image, this.source);
  final ui.Image image;
  final ui.Rect source;
}

/// A decoded sheet, [scale] times the size of its file.
typedef DecodedPreviewSheet = ({ui.Image image, double scale});

/// Loads and keeps the thumbnails of the current media.
///
/// [request] says which time is previewed now; only the latest counts.
/// [frameAt] looks a time up in what was loaded, so an answer that arrives
/// late can never show the picture of another time. Nothing here knows the
/// player, and a failure only means that there is no picture.
class MediaPreviewController extends ChangeNotifier {
  MediaPreviewController({
    this.now = DateTime.now,
    this.decode = decodePreviewSheet,
  });

  /// Rest of the pointer before a sheet is requested.
  static const debounce = Duration(milliseconds: 100);

  /// A pointer that keeps moving over one sheet gets it after this time.
  static const longestDebounce = Duration(milliseconds: 300);

  /// Longest wait for one sheet.
  static const timeout = Duration(seconds: 8);

  /// Budget of one player, files and decoded pictures together.
  static const cacheBytes = 32 * 1024 * 1024;

  /// Largest decoded sheet; larger ones are shrunk.
  static const sheetBytes = 24 * 1024 * 1024;

  /// A sheet that failed is left alone for this long, and after
  /// [_maxFailures] in a row all of them are for [pauseAfterFailures].
  static const retryAfter = Duration(seconds: 30);
  static const pauseAfterFailures = Duration(minutes: 2);
  static const _maxFailures = 3;

  final DateTime Function() now;
  final Future<DecodedPreviewSheet> Function(Uint8List bytes) decode;

  MediaPreviews? _media;
  bool _disposed = false;

  /// Least recently used first.
  final _sheets = <int, _Sheet>{};
  Timer? _debounce;
  int? _wanted;
  DateTime? _wantedSince;
  _Load? _load;
  final _failedAt = <int, DateTime>{};
  int _failures = 0;
  DateTime? _pausedAt;

  /// Layout of the thumbnails, null when the media has none.
  MediaPreviewGrid? get grid => _media?.grid;

  @visibleForTesting
  int get cachedBytes => _sheets.values.fold(0, (sum, s) => sum + s.size);

  /// Other media, or none. Requests of the previous one end here.
  void open(MediaPreviews? media) {
    if (_disposed) return;
    final kept = media != null && media.id == _media?.id;
    _leave();
    _media = media;
    _failedAt.clear();
    _failures = 0;
    _pausedAt = null;
    if (!kept) _clear();
  }

  /// Wants the thumbnail of [target], instead of the last one requested.
  void request(Duration target) {
    final sheet = grid?.tileAt(target)?.sheet;
    if (sheet == null) return cancel();
    if (sheet == _wanted) {
      if (_debounce != null &&
          now().difference(_wantedSince!) + debounce <= longestDebounce) {
        _wait();
      }
      return;
    }
    final cached = _sheets.remove(sheet);
    if (cached != null) _sheets[sheet] = cached;
    if (cached?.decoded != null) return cancel();
    _wanted = sheet;
    _wantedSince = now();
    _wait();
  }

  void _wait() {
    _debounce?.cancel();
    _debounce = Timer(debounce, () {
      _debounce = null;
      final running = _load;
      if (running == null) {
        _start();
      } else if (running.sheet != _wanted) {
        // The end of a cancelled request starts the next one, so there is
        // never more than one.
        running.cancel();
      }
    });
  }

  /// No thumbnail is wanted any more. What was loaded stays for the next.
  void cancel() {
    _wanted = null;
    _debounce?.cancel();
    _debounce = null;
    _load?.cancel();
  }

  /// The thumbnail of [target], null while it is not loaded.
  MediaPreviewFrame? frameAt(Duration target) {
    final grid = this.grid;
    final tile = grid?.tileAt(target);
    final decoded = _sheets[tile?.sheet]?.decoded;
    if (grid == null || tile == null || decoded == null) return null;
    final (:image, :scale) = decoded;
    final width = grid.width * scale, height = grid.height * scale;
    final source = ui.Rect.fromLTWH(
      tile.column * width,
      tile.row * height,
      width,
      height,
    );
    // The file ends before this thumbnail.
    if (source.right > image.width + 1 || source.bottom > image.height + 1) {
      return null;
    }
    return MediaPreviewFrame(image, source);
  }

  bool _resting(int sheet) {
    bool within(DateTime? since, Duration time) =>
        since != null && now().difference(since) < time;
    return within(_pausedAt, pauseAfterFailures) ||
        within(_failedAt[sheet], retryAfter);
  }

  void _start() {
    final media = _media, sheet = _wanted;
    if (media == null || sheet == null || _debounce != null || _load != null) {
      return;
    }
    if (_resting(sheet) || _sheets[sheet]?.decoded != null) {
      _wanted = null;
      return;
    }
    unawaited(_run(media, _load = _Load(sheet)));
  }

  Future<void> _run(MediaPreviews media, _Load load) async {
    final sheet = load.sheet;
    try {
      final bytes =
          _sheets[sheet]?.bytes ??
          await Future.any<Uint8List>([
            media.load(sheet, load.cancelled),
            load.abandoned.then<Uint8List>(
              (_) => throw TimeoutException('Preview'),
            ),
          ]);
      // Decoding cannot be interrupted; a moved pointer may come back to it.
      if (load.isAbandoned) return;
      final decoded = await decode(bytes);
      if (load.isAbandoned) {
        decoded.image.dispose();
        return;
      }
      _failures = 0;
      _store(sheet, _Sheet(bytes)..decoded = decoded);
      notifyListeners();
    } catch (_) {
      // Shown as a time without a picture. The text of the error may hold an
      // address and is not logged.
      if (identical(_load, load) && (load.timedOut || !load.isCancelled)) {
        _failedAt[sheet] = now();
        if (++_failures >= _maxFailures) {
          _failures = 0;
          _pausedAt = now();
        }
      }
    } finally {
      load.finish();
      if (identical(_load, load)) {
        _load = null;
        if (_wanted == sheet && !load.isCancelled) {
          _wanted = null;
        } else {
          _start();
        }
      }
    }
  }

  void _store(int sheet, _Sheet value) {
    _sheets.remove(sheet)?.dispose();
    _sheets[sheet] = value;
    // The decoded pictures are large and quickly made again: they go first.
    for (final old in _sheets.values) {
      if (cachedBytes <= cacheBytes || identical(old, value)) break;
      old.dispose();
    }
    while (cachedBytes > cacheBytes && _sheets.length > 1) {
      _sheets.remove(_sheets.keys.first);
    }
  }

  void _leave() {
    cancel();
    _load?.abandon();
    _load = null;
  }

  void _clear() {
    for (final sheet in _sheets.values) {
      sheet.dispose();
    }
    _sheets.clear();
  }

  @override
  void dispose() {
    _leave();
    _clear();
    _media = null;
    _disposed = true;
    super.dispose();
  }
}

class _Sheet {
  _Sheet(this.bytes);
  final Uint8List bytes;
  DecodedPreviewSheet? decoded;

  int get size {
    final image = decoded?.image;
    return bytes.length + (image == null ? 0 : image.width * image.height * 4);
  }

  void dispose() {
    decoded?.image.dispose();
    decoded = null;
  }
}

/// One request. Cancelled, it still counts until the source has let go of
/// it; abandoned, nobody waits for it any more.
class _Load {
  _Load(this.sheet) {
    _timer = Timer(MediaPreviewController.timeout, () {
      timedOut = true;
      abandon();
    });
  }
  final int sheet;
  late final Timer _timer;
  final _cancelled = Completer<void>(), _abandoned = Completer<void>();
  bool timedOut = false;

  Future<void> get cancelled => _cancelled.future;
  Future<void> get abandoned => _abandoned.future;
  bool get isCancelled => _cancelled.isCompleted;
  bool get isAbandoned => _abandoned.isCompleted;

  void cancel() {
    if (!isCancelled) _cancelled.complete();
  }

  void abandon() {
    cancel();
    finish();
    if (!isAbandoned) _abandoned.complete();
  }

  void finish() => _timer.cancel();
}

/// Decodes a sheet outside the UI thread, shrinking it to
/// [MediaPreviewController.sheetBytes].
Future<DecodedPreviewSheet> decodePreviewSheet(Uint8List bytes) async {
  var width = 0;
  var tooLarge = false;
  final codec = await ui.instantiateImageCodecWithSize(
    await ui.ImmutableBuffer.fromUint8List(bytes),
    getTargetSize: (w, h) {
      width = w;
      final pixels = w * h;
      tooLarge = pixels > MediaPreviewGrid.maxSheetPixels;
      if (tooLarge) return const ui.TargetImageSize(width: 1, height: 1);
      final scale = math.sqrt(MediaPreviewController.sheetBytes / 4 / pixels);
      return scale >= 1
          ? const ui.TargetImageSize()
          : ui.TargetImageSize(
              width: math.max(1, (w * scale).floor()),
              height: math.max(1, (h * scale).floor()),
            );
    },
  );
  try {
    if (tooLarge) throw const FormatException('Preview sheet too large');
    final image = (await codec.getNextFrame()).image;
    return (image: image, scale: image.width / width);
  } finally {
    codec.dispose();
  }
}
