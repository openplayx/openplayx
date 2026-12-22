import 'package:flutter/foundation.dart';

import '../../../core/capabilities/media_chapter.dart';

/// The chapters of the playing media that can be used, in order. Empty while
/// its duration is unknown and for fewer than two, which divide nothing.
@immutable
class ChapterList {
  const ChapterList._(this.items);

  /// Drops starts outside the media and all but one name of the same start.
  factory ChapterList(Iterable<MediaChapter> raw, Duration duration) {
    if (duration <= Duration.zero) return none;
    final byStart = <Duration, String?>{};
    for (final chapter in raw) {
      final start = chapter.start;
      if (start.isNegative || start >= duration) continue;
      final name = chapter.name?.trim();
      byStart[start] ??= name == null || name.isEmpty ? null : name;
    }
    if (byStart.length < 2) return none;
    final starts = byStart.keys.toList()..sort();
    return ChapterList._(
      List.unmodifiable([
        for (final start in starts) MediaChapter(start, byStart[start]),
      ]),
    );
  }
  static const none = ChapterList._([]);

  final List<MediaChapter> items;
  bool get isEmpty => items.isEmpty;

  /// Engines may stop at a frame just before the start of a chapter.
  static const _early = Duration(milliseconds: 500);

  /// This far into a chapter, going back returns to its start first.
  static const restartAfter = Duration(seconds: 3);

  /// Index of the chapter at [position], null before the first one.
  int? indexAt(Duration position) {
    final index = items.lastIndexWhere((c) => c.start <= position + _early);
    return index < 0 ? null : index;
  }

  /// The start to go back to from [position], null at the beginning.
  MediaChapter? previous(Duration position) {
    final index = indexAt(position);
    if (index == null) return null;
    if (position - items[index].start >= restartAfter) return items[index];
    return index == 0 ? null : items[index - 1];
  }

  /// Null in the last chapter.
  MediaChapter? next(Duration position) =>
      items.elementAtOrNull((indexAt(position) ?? -1) + 1);
}
