import '../playback/models/subtitle_language.dart';
import 'opensubtitles_service.dart';

/// Orders search results, the most suitable first. OpenSubtitles returns them
/// roughly by upload time or by a loose title match. Each criterion only
/// decides between results that all criteria before it consider equal:
///
///  1. title, year and episode, when [query] was searched; results found by a
///     metadata ID (null [query]) are all of the right title
///  2. language of the UI, with Simplified or Traditional Chinese apart
///  3. same release as [fileName], which decides whether the timing fits
///  4. translated by a person
///  5. trusted uploader, then the number of downloads
///
/// [season] and [episode] are what is playing; numbers in [query] win over
/// them. They and the title in [fileName] are ignored unless [queryIsPlaying],
/// as the user may search for something else.
List<OpenSubtitlesResult> rankOnlineSubtitles(
  List<OpenSubtitlesResult> results, {
  String? query,
  String? fileName,
  bool queryIsPlaying = true,
  int? season,
  int? episode,
  String localeName = '',
}) {
  final file = fileName == null ? null : _Release.parse(fileName);
  final wanted = query == null
      ? null
      : _Wanted(
          _Release.parse(query),
          playing: queryIsPlaying ? file : null,
          season: queryIsPlaying ? season : null,
          episode: queryIsPlaying ? episode : null,
        );
  final ranked = [
    for (final (index, item) in results.indexed)
      (
        item: item,
        keys: [
          wanted?.score(item) ?? 0,
          _languageScore(item.language, localeName),
          file?.timingScore(item) ?? 0,
          item.aiTranslated || item.machineTranslated ? 0 : 1,
          item.fromTrusted ? 1 : 0,
          item.downloadCount,
          -index, // List.sort is not stable.
        ],
      ),
  ];
  ranked.sort((a, b) {
    for (var i = 0; i < a.keys.length; i++) {
      final order = b.keys[i].compareTo(a.keys[i]);
      if (order != 0) return order;
    }
    return 0;
  });
  return [for (final entry in ranked) entry.item];
}

int _languageScore(String language, String localeName) {
  final base = subtitleLanguageBase(localeName);
  if (base == null || subtitleLanguageBase(language) != base) return 0;
  if (base != 'zh') return 1;
  return _isTraditional(language) == _isTraditional(localeName) ? 2 : 1;
}

bool _isTraditional(String tag) =>
    RegExp(r'hant|cht|[-_](?:tw|hk|mo)\b').hasMatch(tag.toLowerCase());

String _normalize(String raw) => raw
    .toLowerCase()
    .replaceAll(RegExp(r"['’]"), '')
    .replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}]+', unicode: true), ' ')
    .trim();

/// The title, year and episode a text search is for.
class _Wanted {
  _Wanted(_Release query, {_Release? playing, int? season, int? episode})
    : titles = {
        query.title,
        // The library title may be localized, the file name often is not.
        if (playing != null) playing.title,
      }..remove(''),
      year = query.year ?? playing?.year,
      season = query.season ?? season ?? playing?.season,
      episode = query.episode ?? episode ?? playing?.episode;

  final Set<String> titles;
  final int? year;
  final int? season;
  final int? episode;

  int score(OpenSubtitlesResult item) {
    final release = _Release.parse(item.release);
    final title = _normalize(item.parentTitle ?? item.featureTitle ?? '');
    final found = title.isEmpty ? release.title : title;
    var score = 0;
    if (titles.contains(found)) {
      score = 2;
    } else if (titles.any((t) => ' $found '.contains(' $t '))) {
      score = 1;
    }
    bool differs(int? wanted, int? actual) =>
        wanted != null && actual != null && actual > 0 && wanted != actual;
    if (differs(season, item.seasonNumber ?? release.season) ||
        differs(episode, item.episodeNumber ?? release.episode)) {
      score -= 4;
    }
    // Release years differ by one between countries. The year of an episode
    // may be that of the series or its own.
    final actualYear = item.featureYear ?? release.year;
    if (season == null &&
        year != null &&
        actualYear != null &&
        actualYear > 0 &&
        (year! - actualYear).abs() > 1) {
      score -= 2;
    }
    return score;
  }
}

/// What a release name such as `Movie.1999.Extended.1080p.BluRay.x264-GROUP`
/// tells about its content.
class _Release {
  _Release._({
    required this.title,
    required this.sources,
    required this.editions,
    required this.services,
    this.year,
    this.season,
    this.episode,
    this.group,
  });

  factory _Release.parse(String raw) {
    final stem = raw.trim().replaceFirst(
      RegExp(
        r'\.(?:mkv|mp4|m4v|avi|mov|wmv|ts|m2ts|webm|iso|srt|ass|ssa|sub|vtt)$',
        caseSensitive: false,
      ),
      '',
    );
    final text = _normalize(stem);
    // The last one: `2012 2009 1080p` is the movie 2012. Never the first
    // word, which is a title such as 1917.
    final year = RegExp(r'(?<= )(?:19|20)\d\d(?= |$)')
        .allMatches(text)
        .lastOrNull;
    final episode = RegExp(
      r'(?<= |^)(?:s(\d{1,2}) ?e(\d{1,3})|(\d{1,2})x(\d{2,3}))(?!\d)',
    ).firstMatch(text);
    final quality = RegExp(
      r'(?<= )(?:\d{3,4}[pi]|4k|uhd|[xh] ?26[45]|hevc)(?= |$)',
    ).firstMatch(text);
    final sources = _matches(_sources, text);
    var end = text.length;
    for (final match in [year, episode, quality]) {
      if (match != null && match.start < end) end = match.start;
    }
    final group = RegExp(
      r'-([a-z0-9]{2,})(?:\[[^\]]*\])?$',
      caseSensitive: false,
    ).firstMatch(stem)?.group(1)?.toLowerCase();
    return _Release._(
      title: text.substring(0, end).trim(),
      year: year == null ? null : int.parse(year.group(0)!),
      season: int.tryParse(episode?.group(1) ?? episode?.group(3) ?? ''),
      episode: int.tryParse(episode?.group(2) ?? episode?.group(4) ?? ''),
      sources: sources,
      editions: _matches(_editions, text),
      services: _matches(_services, text),
      // Without a quality or source it is just a name with a hyphen.
      group:
          (quality == null && sources.isEmpty) ||
              const {'dl', 'hd', 'ray', 'rip'}.contains(group)
          ? null
          : group,
    );
  }

  /// Different sources are cut or start differently, so their subtitles are
  /// often out of sync. Resolution and codec do not change the timing.
  static final _sources = {
    'bluray': RegExp(r'\b(?:blu ?ray|b[dr] ?rip|bd ?remux|bdmv)\b'),
    'web': RegExp(
      r'\bweb ?(?:dl|rip)\b|\bweb(?= [xh] ?26[45]\b)|(?<=\b\d{3,4}p )web\b',
    ),
    'tv': RegExp(r'\b(?:hdtv|pdtv|dsr|tv ?rip)\b'),
    'dvd': RegExp(r'\bdvd(?: ?rip| ?scr|[59])?\b'),
    'cinema': RegExp(r'\b(?:hd ?cam|cam ?rip|telesync|hd ?ts|hd ?tc)\b'),
  };
  static final _editions = {
    'extended': RegExp(r'\bextended\b'),
    'uncut': RegExp(r'\b(?:uncut|unrated)\b'),
    'director': RegExp(r'\bdirectors? cut\b'),
    'theatrical': RegExp(r'\btheatrical\b'),
  };
  static final _services = {
    'amazon': RegExp(r'\bamzn\b'),
    'netflix': RegExp(r'\bnf\b'),
    'disney': RegExp(r'\bdsnp\b'),
    'apple': RegExp(r'\batvp\b'),
    'max': RegExp(r'\bhmax\b'),
    'hulu': RegExp(r'\bhulu\b'),
  };

  static Set<String> _matches(Map<String, RegExp> patterns, String text) => {
    for (final MapEntry(:key, :value) in patterns.entries)
      if (value.hasMatch(text)) key,
  };

  final String title;
  final int? year;
  final int? season;
  final int? episode;
  final Set<String> sources;
  final Set<String> editions;
  final Set<String> services;
  final String? group;

  int timingScore(OpenSubtitlesResult item) {
    if (sources.isEmpty && editions.isEmpty && group == null) return 0;
    // The site's file name often has the parts a short release name lacks.
    final names = '${item.release} ${item.fileName}';
    final other = _Release.parse(names);
    var score = 0;
    if (sources.isNotEmpty && other.sources.isNotEmpty) {
      score += sources.intersection(other.sources).isEmpty ? -3 : 3;
    }
    if (editions.isNotEmpty || other.editions.isNotEmpty) {
      score += editions.intersection(other.editions).isEmpty ? -6 : 2;
    }
    if (services.intersection(other.services).isNotEmpty) score += 1;
    if (group != null && ' ${_normalize(names)} '.contains(' $group ')) {
      score += 4;
    }
    return score;
  }
}
