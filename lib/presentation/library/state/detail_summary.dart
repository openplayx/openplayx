import '../../../capabilities/library/media_models.dart';
import '../../../l10n/generated/app_localizations.dart';

/// What the detail page's primary action plays and how it is labelled,
/// shared by phone, desktop and TV: "继续播放 S1 · E3", the progress under
/// it, the facts line and the short credits. Layout lives in the device
/// adaptations.
class DetailSummary {
  const DetailSummary({
    required this.series,
    required this.fields,
    this.target,
    this.episode,
    this.progress,
    this.versions = const [],
    this.seasonCount = 0,
    this.sources = const [],
  });

  final bool series;
  final Map<String, dynamic> fields;

  /// The media the play button starts (the movie, or the next episode).
  final String? target;
  final MediaItem? episode;
  final WatchProgress? progress;

  /// Versions of [target].
  final List<MediaVersion> versions;
  final int seasonCount;

  /// Names of the connections the versions come from.
  final List<String> sources;

  bool get resumes => progress?.inProgress ?? false;

  /// Watched fraction of [target], when it is in progress.
  double? get fraction {
    final p = progress;
    if (p == null || !resumes || p.duration <= Duration.zero) return null;
    return (p.position.inMilliseconds / p.duration.inMilliseconds).clamp(
      0.0,
      1.0,
    );
  }

  String playLabel(AppLocalizations l) {
    final e = episode;
    if (series && e != null && (e.episode ?? 0) > 0) {
      final season = e.season ?? 1, number = e.episode!;
      return resumes
          ? l.detailResumeEpisode(season, number)
          : l.detailPlayEpisode(season, number);
    }
    return resumes ? l.detailResume : l.play;
  }

  /// "第 3 集 · 还剩 38 分钟", or just the time left.
  String? progressLabel(AppLocalizations l) {
    final p = progress;
    if (p == null || !resumes) return null;
    final left = ((p.duration - p.position).inSeconds / 60).ceil();
    final time = l.detailMinutesLeft(left < 1 ? 1 : left);
    final number = episode?.episode ?? 0;
    return series && number > 0 ? '${l.episodeLabel(number)} · $time' : time;
  }

  /// Kind, genres, year, seasons or runtime — the facts under the title.
  List<String> meta(AppLocalizations l) {
    final genres = fields['genres'];
    final runtime = fields['runtime'];
    return [
      series ? l.tvShows : l.movie,
      if (genres is List)
        for (final g in genres.take(2)) '$g',
      if (fields['year'] != null) '${fields['year']}',
      if (series && seasonCount > 1) l.seasonCount(seasonCount),
      if (!series && runtime is int && runtime > 0) l.detailRuntime(runtime),
    ];
  }

  /// Leading cast and the directors.
  List<String> get cast => [
    for (final c in (fields['cast'] as List? ?? const []).take(3))
      if (c is Map && c['name'] is String) c['name'] as String,
  ];
  List<String> get directors => [
    for (final d in (fields['directors'] as List? ?? const []).take(2))
      if (d is String) d,
  ];

  /// "4K HDR"-style tag of the version that plays, read from its name.
  String? get versionTag =>
      versions.isEmpty ? null : DetailSummary.qualityOf(versions.first.name);

  static String? qualityOf(String name) {
    final n = name.toLowerCase();
    final resolution = RegExp(r'2160p|\b4k\b|uhd').hasMatch(n)
        ? '4K'
        : RegExp(r'1080[pi]').hasMatch(n)
        ? '1080p'
        : RegExp(r'720p').hasMatch(n)
        ? '720p'
        : null;
    final range = RegExp(r'\bdv\b|dolby.?vision|dovi').hasMatch(n)
        ? 'Dolby Vision'
        : RegExp(r'hdr').hasMatch(n)
        ? 'HDR'
        : null;
    final tag = [?resolution, ?range].join(' ');
    return tag.isEmpty ? null : tag;
  }
}
