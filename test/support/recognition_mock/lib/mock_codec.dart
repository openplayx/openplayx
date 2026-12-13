import 'dart:collection';
import 'dart:convert';

Object? canonical(Object? value) {
  if (value is Map) {
    return SplayTreeMap<String, Object?>.from({
      for (final entry in value.entries) '${entry.key}': canonical(entry.value),
    });
  }
  if (value is Iterable) return value.map(canonical).toList();
  return value;
}

String fixtureKey(String method, Object? arguments) =>
    jsonEncode(canonical([method, arguments]));
String? fixturePath(String? path) => path
    ?.replaceAll(
      RegExp(r'(?:/private)?/var/folders/[^/]+/[^/]+/T/[^/]+'),
      '/fixture',
    )
    .replaceAll(RegExp(r'(?:/private)?/tmp/[^/]+'), '/fixture');
Object parseArguments(
  String name,
  String? parent,
  dynamic kind,
  String? path,
) => [name, fixturePath(parent), (kind as Enum?)?.name, fixturePath(path)];
Map<String, Object?> evidenceData(dynamic e) => {
  'original': e.original,
  'title': e.title,
  'kind': (e.kind as Enum).name,
  'year': e.year,
  'season': e.season,
  'episodes': e.episodes,
  'tags': e.tags,
  'evidence': e.evidence,
  'extra': e.extra,
  'episodeTitle': e.episodeTitle,
};
Object matchingEvidence(dynamic e) => {
  for (final entry in evidenceData(e).entries)
    if (entry.key != 'evidence') entry.key: entry.value,
};
Object candidateData(dynamic c) {
  final fields = c.fields as Map<String, Object?>;
  return {
    'title': c.title,
    'fields': {
      for (final key in ['originalTitle', 'year', 'popularity', 'ratings'])
        if (fields.containsKey(key)) key: fields[key],
    },
  };
}
