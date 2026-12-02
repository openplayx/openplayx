/// Base language of a subtitle track or locale tag, for matching one against
/// the other: `chi`, `zho`, `zh_CN` and `zh-Hans` are all `zh`. Containers
/// mostly use ISO 639-2 codes, locales ISO 639-1. Null for an empty tag.
String? subtitleLanguageBase(String? tag) {
  if (tag == null) return null;
  final base = tag.trim().toLowerCase().split(RegExp('[-_]')).first;
  if (base.isEmpty || base == 'und') return null;
  return _iso639_2[base] ?? base;
}

/// ISO 639-2 (bibliographic and terminology) codes of common subtitle
/// languages, and a few non-standard ones seen in releases.
const _iso639_2 = {
  'chi': 'zh', 'zho': 'zh', 'cmn': 'zh', 'yue': 'zh', 'chs': 'zh', //
  'cht': 'zh', 'eng': 'en', 'jpn': 'ja', 'kor': 'ko', 'fre': 'fr',
  'fra': 'fr', 'ger': 'de', 'deu': 'de', 'spa': 'es', 'por': 'pt',
  'ita': 'it', 'rus': 'ru', 'ara': 'ar', 'hin': 'hi', 'tha': 'th',
  'vie': 'vi', 'ind': 'id', 'may': 'ms', 'msa': 'ms', 'dut': 'nl',
  'nld': 'nl', 'pol': 'pl', 'tur': 'tr', 'ukr': 'uk', 'swe': 'sv',
  'nor': 'no', 'nob': 'no', 'dan': 'da', 'fin': 'fi', 'gre': 'el',
  'ell': 'el', 'heb': 'he', 'cze': 'cs', 'ces': 'cs', 'hun': 'hu',
  'rum': 'ro', 'ron': 'ro', 'per': 'fa', 'fas': 'fa',
};
