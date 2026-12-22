import 'dart:convert';

import 'package:openplayx_playback/playback.dart';

import '../../../core/capabilities/media_chapter.dart';
import 'video_decoding.dart';

/// The chapters of the open file. Only libmpv tells them; the other engines
/// have no such interface here.
Future<List<MediaChapter>> readFileChapters(PlayerBackend backend) async {
  final property = mpvProperties(backend);
  if (property == null) return const [];
  try {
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
