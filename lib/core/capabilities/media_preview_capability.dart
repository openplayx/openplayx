import 'dart:typed_data';

/// Where one thumbnail lies: the sheet that holds it and its cell there.
typedef PreviewTile = ({int sheet, int column, int row});

/// How the thumbnails of one media are laid out: one every [interval], in
/// reading order on sheets of [columns] by [rows]. The last sheet may hold
/// fewer. Single pictures are sheets of one by one.
class MediaPreviewGrid {
  const MediaPreviewGrid._({
    required this.width,
    required this.height,
    required this.columns,
    required this.rows,
    required this.count,
    required this.interval,
  });

  /// Null for values that cannot be right, or whose sheets are too large to
  /// decode while a video plays. The values come from a server.
  static MediaPreviewGrid? tryCreate({
    required int width,
    required int height,
    required int columns,
    required int rows,
    required int count,
    required Duration interval,
  }) {
    const side = 1 << 14;
    if ([width, height, columns, rows].any((v) => v < 1 || v > side) ||
        width * columns * height * rows > maxSheetPixels ||
        count < 1 ||
        interval < const Duration(milliseconds: 1)) {
      return null;
    }
    return MediaPreviewGrid._(
      width: width,
      height: height,
      columns: columns,
      rows: rows,
      count: count,
      interval: interval,
    );
  }

  /// Four times a sheet of 10 × 10 thumbnails of 320 × 180, rounded up.
  static const maxSheetPixels = 24 * 1000 * 1000;

  /// Size of one thumbnail in pixels.
  final int width, height;
  final int columns, rows;

  /// Thumbnails of the whole media.
  final int count;
  final Duration interval;

  /// The thumbnail taken at or just before [target]. The media may end up to
  /// one interval after the last one; further on there is none.
  PreviewTile? tileAt(Duration target) {
    var index = target.isNegative
        ? 0
        : target.inMicroseconds ~/ interval.inMicroseconds;
    if (index > count) return null;
    if (index == count) index--;
    final cell = index % (columns * rows);
    return (
      sheet: index ~/ (columns * rows),
      column: cell % columns,
      row: cell ~/ columns,
    );
  }

  /// For a player in another window.
  Map<String, int> toJson() => {
    'width': width,
    'height': height,
    'columns': columns,
    'rows': rows,
    'count': count,
    'interval': interval.inMilliseconds,
  };

  static MediaPreviewGrid? fromJson(Object? json) => switch (json) {
    {
      'width': final int width,
      'height': final int height,
      'columns': final int columns,
      'rows': final int rows,
      'count': final int count,
      'interval': final int interval,
    } =>
      tryCreate(
        width: width,
        height: height,
        columns: columns,
        rows: rows,
        count: count,
        interval: Duration(milliseconds: interval),
      ),
    _ => null,
  };
}

/// Thumbnails that the source of an opened media offers. Media without them
/// has no such object, and its previews show the time alone.
///
/// They come from the source, never from the player: loading one must not
/// touch the playback.
class MediaPreviews {
  const MediaPreviews({
    required this.id,
    required this.grid,
    required this.load,
  });

  /// The same for the same pictures: source, item, version and size. It
  /// holds no credentials.
  final String id;
  final MediaPreviewGrid grid;

  /// Loads the encoded picture of one sheet. Once `cancelled` completes, the
  /// request is dropped and the result fails without delay.
  final Future<Uint8List> Function(int sheet, Future<void> cancelled) load;
}
