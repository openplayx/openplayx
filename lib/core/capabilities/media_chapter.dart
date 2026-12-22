import 'package:flutter/foundation.dart';

/// Where a part of the media begins, as its source or file tells it.
@immutable
class MediaChapter {
  const MediaChapter(this.start, [this.name]);
  final Duration start;

  /// Null when the media does not name it.
  final String? name;

  /// More than this is no list anybody could use.
  static const maxCount = 1000;

  /// For a player in another window.
  static List<Map<String, Object>> toJson(List<MediaChapter> chapters) => [
    for (final chapter in chapters.take(maxCount))
      {'start': chapter.start.inMilliseconds, 'name': ?chapter.name},
  ];

  static List<MediaChapter> fromJson(Object? json) => [
    if (json is List)
      for (final chapter in json.take(maxCount))
        if (chapter case {'start': final int start})
          MediaChapter(
            Duration(milliseconds: start),
            chapter['name'] is String ? chapter['name'] as String : null,
          ),
  ];
}
