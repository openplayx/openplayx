part 'subtitle_language_names.dart';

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

/// Human name of a track's language tag in the UI locale ([localeName] as in
/// `AppLocalizations.localeName`), or null when the tag is empty or unknown
/// and should not be shown as a name.
String? languageDisplayName(String? tag, String localeName) {
  final base = subtitleLanguageBase(tag);
  final names = base == null ? null : _languageNames[base];
  if (names == null) return null;
  final locale = localeName.toLowerCase().replaceAll('-', '_');
  final uiLanguage = locale.split('_').first;
  final localizedNames = _localizedLanguageNames[uiLanguage];
  final zh = uiLanguage == 'zh';
  final hant =
      zh &&
      (locale.contains('hant') ||
          locale.endsWith('_tw') ||
          locale.endsWith('_hk') ||
          locale.endsWith('_mo'));
  final name =
      localizedNames?[base] ?? (!zh ? names.$1 : (hant ? names.$3 : names.$2));
  if (base != 'zh') return name;
  // Chinese variants tagged in the container (chs/cht, zh-Hant, yue) keep
  // their script or dialect; several "Chinese" tracks are otherwise
  // indistinguishable.
  final variant = switch (tag!.trim().toLowerCase().replaceAll('-', '_')) {
    'chs' ||
    'zh_hans' ||
    'zh_cn' ||
    'zh_sg' => ('hans', 'Simplified', '简体', '簡體'),
    'cht' ||
    'zh_hant' ||
    'zh_tw' ||
    'zh_hk' => ('hant', 'Traditional', '繁体', '繁體'),
    'yue' => ('yue', 'Cantonese', '粤语', '粵語'),
    _ => null,
  };
  if (variant == null) return name;
  if (zh) return '$name（${hant ? variant.$4 : variant.$3}）';
  final label = localizedNames?[variant.$1] ?? variant.$2;
  return uiLanguage == 'ja' ? '$name（$label）' : '$name ($label)';
}

/// English, Simplified and Traditional Chinese names by ISO 639-1 code.
const _languageNames = {
  'zh': ('Chinese', '中文', '中文'),
  'en': ('English', '英语', '英語'),
  'ja': ('Japanese', '日语', '日語'),
  'ko': ('Korean', '韩语', '韓語'),
  'fr': ('French', '法语', '法語'),
  'de': ('German', '德语', '德語'),
  'es': ('Spanish', '西班牙语', '西班牙語'),
  'pt': ('Portuguese', '葡萄牙语', '葡萄牙語'),
  'it': ('Italian', '意大利语', '義大利語'),
  'ru': ('Russian', '俄语', '俄語'),
  'ar': ('Arabic', '阿拉伯语', '阿拉伯語'),
  'hi': ('Hindi', '印地语', '印地語'),
  'th': ('Thai', '泰语', '泰語'),
  'vi': ('Vietnamese', '越南语', '越南語'),
  'id': ('Indonesian', '印尼语', '印尼語'),
  'ms': ('Malay', '马来语', '馬來語'),
  'nl': ('Dutch', '荷兰语', '荷蘭語'),
  'pl': ('Polish', '波兰语', '波蘭語'),
  'tr': ('Turkish', '土耳其语', '土耳其語'),
  'uk': ('Ukrainian', '乌克兰语', '烏克蘭語'),
  'sv': ('Swedish', '瑞典语', '瑞典語'),
  'no': ('Norwegian', '挪威语', '挪威語'),
  'da': ('Danish', '丹麦语', '丹麥語'),
  'fi': ('Finnish', '芬兰语', '芬蘭語'),
  'el': ('Greek', '希腊语', '希臘語'),
  'he': ('Hebrew', '希伯来语', '希伯來語'),
  'cs': ('Czech', '捷克语', '捷克語'),
  'hu': ('Hungarian', '匈牙利语', '匈牙利語'),
  'ro': ('Romanian', '罗马尼亚语', '羅馬尼亞語'),
  'fa': ('Persian', '波斯语', '波斯語'),
};

/// Whether a player track name carries no title: empty, just the decoder
/// name some engines fall back to (`mov_text`, `subrip`, `aac`, ...), or
/// libVLC's generated "Track 1 - [English]" (English on every platform), none
/// of which reads well in the UI language.
bool isCodecTrackName(String name) {
  final n = name.trim().toLowerCase();
  return n.isEmpty || _codecNames.contains(n) || _generatedName.hasMatch(n);
}

final _generatedName = RegExp(r'^(track|轨道|軌道)\s*\d+(\s*-\s*\[[^\]]*\])?$');

const _codecNames = {
  'mov_text', 'subrip', 'srt', 'ass', 'ssa', 'webvtt', 'text', 'tx3g', //
  'hdmv_pgs_subtitle', 'pgssub', 'dvd_subtitle', 'dvdsub', 'dvb_subtitle',
  'dvbsub', 'dvb_teletext', 'eia_608', 'arib_caption', 'xsub', 'microdvd',
  'aac', 'ac3', 'eac3', 'dts', 'truehd', 'mlp', 'flac', 'opus', 'vorbis',
  'mp3', 'mp2', 'pcm_s16le', 'pcm_s24le', 'pcm_bluray', 'pcm_dvd', 'alac',
};
