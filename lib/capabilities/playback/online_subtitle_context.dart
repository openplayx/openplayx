import '../../core/capabilities/metadata_capability.dart';
import '../../core/capabilities/source_capability.dart';
import '../library/library_service.dart';

/// What identifies the playing media to an online subtitle search.
typedef OnlineSubtitleContext = ({
  int? tmdbId,
  int? parentTmdbId,
  int? seasonNumber,
  int? episodeNumber,

  /// Of an episode, whose own title finds nothing.
  String? seriesTitle,
});

/// Reads it from the library, whether TMDB or a media server told it: a
/// server's records have their own ids and name those of TMDB beside them.
OnlineSubtitleContext onlineSubtitleContext(
  LibraryService library,
  ResourceRef ref,
) {
  int? tmdbId, parentTmdbId, season, episode;
  String? seriesTitle;
  final media = library.resourceFor(ref)?['media_id'] as String?;
  if (media != null) {
    final fields = library.metadata.fields(media);
    final records = library.metadata.observations(media);
    final isEpisode =
        fields['kind'] == 'episode' ||
        records.any((r) => r.ref.kind == MediaKind.episode);
    int? ownId;
    for (final record in records) {
      if (record.ref.provider == 'tmdb') {
        if (record.ref.kind == MediaKind.movie) {
          tmdbId ??= int.tryParse(record.ref.id);
        } else if (record.ref.kind == MediaKind.episode) {
          parentTmdbId ??= int.tryParse(record.ref.seriesId ?? '');
          season ??= record.ref.season;
          episode ??= record.ref.episode;
        }
      }
      if (record.ref.kind == MediaKind.movie ||
          record.ref.kind == MediaKind.episode) {
        ownId ??= _tmdbId(record);
      }
      if (record.ref.kind == MediaKind.episode) {
        season ??= record.fields['season'] as int?;
        episode ??= record.fields['episode'] as int?;
      }
    }
    if (isEpisode) {
      season ??= fields['season'] as int?;
      episode ??= fields['episode'] as int?;
      final series = _series(library, media);
      if (series != null) {
        final title = library.metadata.fields(series)['title'];
        if (title is String && title.trim().isNotEmpty) {
          seriesTitle = title.trim();
        }
        for (final record in library.metadata.observations(series)) {
          if (record.ref.kind != MediaKind.series) continue;
          parentTmdbId ??= record.ref.provider == 'tmdb'
              ? int.tryParse(record.ref.id)
              : _tmdbId(record);
        }
      }
      // The id of the episode itself, when its series has none.
      if (parentTmdbId == null) tmdbId ??= ownId;
    } else {
      tmdbId ??= ownId;
    }
  }
  return (
    tmdbId: tmdbId,
    parentTmdbId: parentTmdbId,
    seasonNumber: season,
    episodeNumber: episode,
    seriesTitle: seriesTitle,
  );
}

/// Whether the source may know more than the library: it has not scanned the
/// media, or not the series of the episode, or found no ID for it.
bool needsSourceWork(OnlineSubtitleContext? known) =>
    known == null ||
    known.parentTmdbId == null &&
        (known.tmdbId == null || known.episodeNumber != null);

/// [known] with what only the source could tell. The library goes first: it
/// has what the viewer corrected.
OnlineSubtitleContext withSourceWork(
  OnlineSubtitleContext? known,
  SourceWork work,
) {
  final parent = known?.parentTmdbId ?? work.seriesTmdbId;
  return (
    // Both ids at once would only find what matches both.
    tmdbId: parent == null ? known?.tmdbId ?? work.tmdbId : null,
    parentTmdbId: parent,
    seasonNumber: known?.seasonNumber ?? work.season,
    episodeNumber: known?.episodeNumber ?? work.episode,
    seriesTitle: known?.seriesTitle ?? work.seriesTitle,
  );
}

int? _tmdbId(MetadataRecord record) => record.externalIds
    .where((e) => e.provider == 'tmdb' || e.provider == 'themoviedb')
    .map((e) => int.tryParse(e.id))
    .nonNulls
    .firstOrNull;

/// The series above an episode, which may lie in a season.
String? _series(LibraryService library, String media) {
  var level = [media];
  for (var depth = 0; depth < 2; depth++) {
    level = [for (final id in level) ...library.repository.parents(id)];
    for (final id in level) {
      if (library.metadata.fields(id)['kind'] == 'series' ||
          library.metadata
              .observations(id)
              .any((r) => r.ref.kind == MediaKind.series)) {
        return id;
      }
    }
  }
  return null;
}
