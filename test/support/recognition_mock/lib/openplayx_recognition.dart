// A public test double, never a production recognition implementation.
// Unknown cases fail explicitly; fixtures come only from public App tests.
import 'dart:convert';
import 'dart:io';

import 'mock_codec.dart';

enum MediaKind { movie, series, season, episode }

abstract interface class RecognitionCandidate {
  String get title;
  Map<String, dynamic> get fields;
}

class MediaNameEvidence {
  const MediaNameEvidence({
    required this.original,
    required this.title,
    required this.kind,
    this.year,
    this.season,
    this.episodes = const [],
    this.tags = const [],
    this.evidence = const [],
    this.extra = false,
    this.episodeTitle,
  });
  final String original, title;
  final MediaKind kind;
  final int? year, season;
  final List<int> episodes;
  final List<String> tags, evidence;
  final bool extra;
  final String? episodeTitle;
  static const ruleVersion = 'public-mock-v1';
}

final Map<String, dynamic> _fixtures = jsonDecode(
  File('test/support/recognition_mock/fixtures.json').readAsStringSync(),
) as Map<String, dynamic>;
dynamic _answer(String method, Object? args) {
  final key = fixtureKey(method, args);
  if (!_fixtures.containsKey(key)) {
    throw StateError('Recognition mock has no public fixture: $key');
  }
  return _fixtures[key];
}

T? _candidate<T>(List<T> candidates, dynamic index) =>
    index == null || index == -1 ? null : candidates[index as int];

class MediaNameParser {
  const MediaNameParser();
  static String? hostFolder(String path) {
    final answer = _answer('hostFolder', fixturePath(path)) as String?;
    final normalized = fixturePath(path)!;
    if (answer == null ||
        !answer.startsWith('/fixture') ||
        !normalized.startsWith('/fixture'))
      return answer;
    final prefixLength = path.length - normalized.length + '/fixture'.length;
    return path.substring(0, prefixLength) +
        answer.substring('/fixture'.length);
  }

  MediaNameEvidence parse(
    String name, {
    String? parent,
    MediaKind? kind,
    String? path,
  }) {
    final data =
        _answer('parse', parseArguments(name, parent, kind, path)) as Map;
    return MediaNameEvidence(
      original: data['original'] as String,
      title: data['title'] as String,
      kind: MediaKind.values.byName(data['kind'] as String),
      year: data['year'] as int?,
      season: data['season'] as int?,
      episodes: List<int>.from(data['episodes'] as List),
      tags: List<String>.from(data['tags'] as List),
      evidence: List<String>.from(data['evidence'] as List),
      extra: data['extra'] as bool,
      episodeTitle: data['episodeTitle'] as String?,
    );
  }
}

class RecognitionMatcher {
  static const matchRule = 'public-mock-v1';
  static const aliasCandidates = 3;
  static double popularityLead = 10;
  static Object _args(
    MediaNameEvidence evidence,
    List<RecognitionCandidate> candidates,
    bool completePage,
  ) => [
    matchingEvidence(evidence),
    candidates.map(candidateData).toList(),
    completePage,
    popularityLead,
  ];
  static T? uniqueMatch<T extends RecognitionCandidate>(
    MediaNameEvidence evidence,
    List<T> candidates, {
    bool completePage = true,
  }) => _candidate(
    candidates,
    _answer('uniqueMatch', _args(evidence, candidates, completePage)),
  );
  static T? dominant<T extends RecognitionCandidate>(List<T> tied) =>
      _candidate(
        tied,
        _answer('dominant', [tied.map(candidateData).toList(), popularityLead]),
      );
  static int? episodeByTitle(
    String title,
    int number,
    Map<int, List<String>> names,
  ) => _answer('episodeByTitle', [title, number, names]) as int?;
  static bool hasTitleMatch<T extends RecognitionCandidate>(
    MediaNameEvidence evidence,
    List<T> candidates,
  ) => _answer('hasTitleMatch', [
    matchingEvidence(evidence),
    candidates.map(candidateData).toList(),
  ]) as bool;
  static Future<T?> aliasMatch<T extends RecognitionCandidate>(
    MediaNameEvidence evidence,
    List<T> candidates,
    Future<List<String>> Function(T candidate) alternativeTitles, {
    bool completePage = true,
  }) async {
    final variants = _answer(
      'aliasMatch',
      _args(evidence, candidates, completePage),
    ) as List;
    final calls = <Object?>[];
    for (final call in (variants.first as Map)['calls'] as List) {
      final index = (call as List).first as int;
      calls.add([index, await alternativeTitles(candidates[index])]);
    }
    for (final variant in variants.cast<Map<Object?, Object?>>()) {
      if (jsonEncode(canonical(variant['calls'])) ==
          jsonEncode(canonical(calls))) {
        return _candidate(candidates, variant['result']);
      }
    }
    throw StateError('Recognition mock has no public alias response fixture');
  }
}
