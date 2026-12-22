import 'package:flutter/foundation.dart';

import '../../../core/capabilities/source_capability.dart';
import '../../library/library_service.dart';

/// One episode the player can switch to.
@immutable
class QueueEpisode {
  const QueueEpisode({
    required this.mediaId,
    required this.ref,
    required this.name,
    required this.episode,
    this.season,
    this.title,
  });
  final String mediaId;

  /// The file it plays from, and the name of that file.
  final ResourceRef ref;
  final String name;
  final int episode;
  final int? season;
  final String? title;
}

bool _same(ResourceRef a, ResourceRef b) =>
    a.instanceId == b.instanceId && a.id == b.id;

/// The episodes of the season that the playing one belongs to, as the library
/// knows them. It ends with the season: whether the next one follows is not
/// always known.
@immutable
class EpisodeQueue {
  const EpisodeQueue(this.episodes, this.index);
  static const empty = EpisodeQueue([], -1);

  /// More than this is not loaded for a player.
  static const maxCount = 500;

  /// In order of their numbers.
  final List<QueueEpisode> episodes;

  /// Of the playing one.
  final int index;

  /// Whether there is nothing to switch to.
  bool get isEmpty => current == null || episodes.length < 2;
  QueueEpisode? get current =>
      index < 0 ? null : episodes.elementAtOrNull(index);

  // Two files of one episode may be listed when they were not identified.
  QueueEpisode? get previous => switch (current) {
    final current? =>
      episodes.where((e) => e.episode < current.episode).lastOrNull,
    null => null,
  };
  QueueEpisode? get next => switch (current) {
    final current? =>
      episodes.where((e) => e.episode > current.episode).firstOrNull,
    null => null,
  };

  /// The same episodes with [ref] playing, or none if it is not among them.
  EpisodeQueue moveTo(ResourceRef? ref) {
    final index = ref == null
        ? -1
        : episodes.indexWhere((e) => _same(e.ref, ref));
    return index < 0 ? empty : EpisodeQueue(episodes, index);
  }

  /// The queue around the file [ref]; [empty] for anything but a numbered
  /// episode in a season.
  static EpisodeQueue load(LibraryService library, ResourceRef ref) {
    final media = library.resourceFor(ref)?['media_id'] as String?;
    if (media == null) return empty;
    final versions = library.repository.versionGroup(media).toSet();
    for (final parent in library.repository.parents(media)) {
      final children = [
        for (final item in library.childItems(parent, limit: maxCount))
          if (item.isEpisode && item.episode != null) item,
      ];
      final playing = children
          .where((item) => versions.contains(item.id))
          .firstOrNull;
      if (playing == null) continue;
      final episodes = <QueueEpisode>[];
      var index = -1;
      for (final item in children) {
        if (item.season != playing.season) continue;
        final current = identical(item, playing);
        final files = library.versionList(item.id);
        final file = current
            ? files.where((f) => _same(f.ref, ref)).firstOrNull
            : files
                      .where((f) => f.ref.instanceId == ref.instanceId)
                      .firstOrNull ??
                  files.firstOrNull;
        if (file == null && !current) continue;
        if (current) index = episodes.length;
        final title =
            '${library.metadata.fields(item.id)['title'] ?? item.title}'.trim();
        episodes.add(
          QueueEpisode(
            mediaId: item.id,
            ref: current ? ref : file!.ref,
            name: file?.name ?? item.title,
            episode: item.episode!,
            season: item.season,
            title: title.isEmpty ? null : title,
          ),
        );
      }
      return EpisodeQueue(List.unmodifiable(episodes), index);
    }
    return empty;
  }
}
