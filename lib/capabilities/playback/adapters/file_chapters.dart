import 'dart:convert';

import 'package:openplayx_playback/playback.dart';

import '../../../core/capabilities/media_chapter.dart';
import 'video_decoding.dart';

/// The chapters of the open file, or of the title that plays on a disc.
Future<List<MediaChapter>> readFileChapters(PlayerBackend backend) async {
  final property = mpvProperties(backend);
  try {
    if (property == null) {
      return [
        for (final chapter in (await backend.getChapters()).take(
          MediaChapter.maxCount,
        ))
          MediaChapter(chapter.start, chapter.name),
      ];
    }
    return mpvChapters(jsonDecode(await property('chapter-list')));
  } catch (_) {
    // Chapters are optional.
    return const [];
  }
}

/// From mpv's `chapter-list`, whose times are in seconds.
List<MediaChapter> mpvChapters(Object? list) => [
  if (list is List)
    for (final chapter in list.take(MediaChapter.maxCount))
      if (chapter case {'time': final num time} when time.isFinite)
        MediaChapter(
          Duration(milliseconds: (time * 1000).round()),
          switch (chapter['title']) {
            // What mpv calls a chapter without a title.
            '(unnamed)' => null,
            final String title => title,
            _ => null,
          },
        ),
];
