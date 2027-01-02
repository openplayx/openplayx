import 'translations.dart';

/// Checks that each text really is in its language.

/// Names and terms that stay in Latin letters in every language.
final _names =
    '''
  openplayx relay connector jellyfin emby plex tmdb bangumi tvmaze anilist
  tavily imdb webdav smb ftp sftp dlna nfs nas nfo ffmpeg libmpv libvlc vlc mpv
  onedrive dropbox microsoft azure openai google play apple app store android
  windows macos linux web github jianguoyun cloud drive amazon s3 iam minio
  dolby vision api url qr lan wi fi https http tls sha json oauth id ids os tv ai ok pin
  mcp vless reality sing box iso srt ass utf gb mb kb fps hdr dvd ms mm ss
  localhost bucket optional prefix auto outbound sf am pm ru
'''
        .trim()
        .split(RegExp(r'\s+'))
        .toSet();

/// English words that none of the languages written in Latin letters uses.
final _english =
    '''
  add aligned ask artwork back blank bound browse browsing choose configure
  connected copy crew debugging edit enter failed file files folder folders
  for frame from held hide home hold input invalid items jump key keep
  last leave library loading lock match matches movie movies next not of only
  open overlaps paging paired paste path please power queries range read
  reload remove rename retry retrying right row save saved scope search season
  seek select settings share shared show shows skip sleep slide sound space
  start state step subtitle subtitles swipe tap the this to too try unlock
  unsharing upcoming update use usable view watch watched when with without
  your
'''
        .trim()
        .split(RegExp(r'\s+'))
        .toSet();

/// Words of the target language that look like English ones.
const _sameSpelling = {
  'de': {'crew', 'debugging', 'sleep', 'start', 'update'},
  'es': {'configure', 'use'},
  'fr': {'file'},
  'pt': {'back', 'configure', 'for', 'remove', 'use'},
};

/// Machine translations that took a word in the wrong sense.
const _wrongSense = {
  'ja': {'図書館': 'a library building'},
  'hi': {'अंतरिक्ष': 'outer space'},
  'ar': {'الفضاء': 'outer space'},
};

final _scripts = {
  'Han': RegExp(r'\p{Script=Han}', unicode: true),
  'Kana': RegExp(r'[\p{Script=Hiragana}\p{Script=Katakana}]', unicode: true),
  'Cyrillic': RegExp(r'\p{Script=Cyrillic}', unicode: true),
  'Arabic': RegExp(r'\p{Script=Arabic}', unicode: true),
  'Devanagari': RegExp(r'\p{Script=Devanagari}', unicode: true),
};

const _ownScripts = {
  'zh': {'Han'},
  'zh_Hans': {'Han'},
  'zh_Hant': {'Han'},
  'ja': {'Han', 'Kana'},
  'ru': {'Cyrillic'},
  'ar': {'Arabic'},
  'hi': {'Devanagari'},
};

/// Common characters that exist in Simplified Chinese only.
final _simplified = RegExp(
  '[设网络连应扫码选择开关闭删务验证还时间频显认审从个们为这发现录请输尝试启页载编辑视库线级结终给统见话说语读调转轮边过进远适]',
);

/// The texts, by message key, that may break a rule.
const _exceptions = {
  // The sample shows subtitles in two scripts.
  'subtitleSizePreviewSample',
};

List<String> languageProblems(Texts texts) => [
  for (final MapEntry(key: language, value: messages) in texts.entries)
    for (final MapEntry(:key, :value) in messages.entries)
      if (!_exceptions.contains(key))
        for (final problem in _problemsOf(texts, language, key, value))
          '$language $key: $problem in "$value"',
];

Iterable<String> _problemsOf(
  Texts texts,
  String language,
  String key,
  String text,
) sync* {
  final own = _ownScripts[language] ?? const {};
  final source = texts['zh_Hans']![key] ?? '';
  for (final MapEntry(key: script, value: letters) in _scripts.entries) {
    if (!own.contains(script) && letters.hasMatch(proseOf(text))) {
      yield '$script letters';
    }
  }
  if (const {'zh_Hant', 'ja'}.contains(language) &&
      _simplified.hasMatch(text)) {
    yield 'Simplified Chinese';
  }
  for (final MapEntry(key: word, value: meaning)
      in (_wrongSense[language] ?? const <String, String>{}).entries) {
    if (text.contains(word)) yield '$word ($meaning)';
  }
  if (language.startsWith('zh') || language == 'en') return;
  final words = latinWords(text)
      .difference(_names)
      .difference(latinWords(source));
  final foreign = own.isEmpty
      ? words
            .intersection(_english)
            .difference(_sameSpelling[language] ?? const {})
      : words;
  if (foreign.isNotEmpty) yield 'untranslated ${foreign.join(', ')}';
}

/// Texts long enough to tell their language. Shorter ones are often read as a
/// close relative, such as Portuguese as Spanish.
Texts recognizableTexts(Texts texts) => {
  for (final language in [...sourceLanguages, ...translatedLanguages])
    language: {
      for (final MapEntry(:key, :value) in texts[language]!.entries)
        if (_withoutNames(language, value) case final text
            when text.length >= (_ownScripts[language] == null ? 30 : 8))
          key: text,
    },
};

/// Names are the same everywhere. In a language with other letters, the Latin
/// words that may stay are checked by [languageProblems].
String _withoutNames(String language, String text) =>
    proseOf(text)
        .replaceAllMapped(
          RegExp('[A-Za-z][A-Za-z0-9]*'),
          (word) =>
              _ownScripts.containsKey(language) ||
                  _names.contains(word[0]!.toLowerCase())
              ? ''
              : word[0]!,
        )
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

List<String> recognizedProblems(Texts texts, Map<String, dynamic> guesses) => [
  for (final MapEntry(key: language, value: messages) in guesses.entries)
    for (final MapEntry(:key, value: guess)
        in (messages as Map<String, dynamic>).entries)
      if (guess
          case {
            'language': final String found,
            'confidence': final num confidence,
          }
          when confidence > 0.9 &&
              found.replaceAll('-', '_') != language &&
              !_easilyConfused(language, found, texts[language]![key]!) &&
              !_exceptions.contains(key))
        '$language $key: reads as $found in "${texts[language]![key]}"',
];

/// Spanish and Portuguese share most words of a short sentence.
bool _easilyConfused(String language, String found, String text) =>
    const {'es', 'pt'}.containsAll({language, found}) && text.length < 80;
