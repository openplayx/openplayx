import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/subtitle_language.dart';

void main() {
  test('codec fallbacks count as untitled track names', () {
    expect(isCodecTrackName(''), isTrue);
    expect(isCodecTrackName('mov_text'), isTrue);
    expect(isCodecTrackName('AAC'), isTrue);
    expect(isCodecTrackName('Track 1 - [English]'), isTrue);
    expect(isCodecTrackName('Track 12'), isTrue);
    expect(isCodecTrackName('简体中文'), isFalse);
    expect(isCodecTrackName('Track 1 commentary'), isFalse);
  });

  test('language tags read as names in the UI locale', () {
    expect(languageDisplayName('eng', 'en'), 'English');
    expect(languageDisplayName('chi', 'zh'), '中文');
    expect(languageDisplayName('jpn', 'zh_Hant'), '日語');
    expect(languageDisplayName('chs', 'zh'), '中文（简体）');
    expect(languageDisplayName('zh-Hant', 'en'), 'Chinese (Traditional)');
    expect(languageDisplayName('jpn', 'es_MX'), 'Japonés');
    expect(languageDisplayName('por', 'pt_BR'), 'Português');
    expect(languageDisplayName('zh-Hant', 'ja'), '中国語（繁体字）');
    expect(languageDisplayName('eng', 'ar'), 'الإنجليزية');
    expect(languageDisplayName('und', 'zh'), isNull);
    expect(languageDisplayName(null, 'zh'), isNull);
    expect(languageDisplayName('xyz', 'zh'), isNull);
  });

  test('less common languages have names in every UI language', () {
    expect(languageDisplayName('hr', 'zh'), '克罗地亚语');
    expect(languageDisplayName('hrv', 'en'), 'Croatian');
    expect(languageDisplayName('scc', 'zh_Hant'), '塞爾維亞語');
    expect(languageDisplayName('cat', 'es'), 'Catalán');
    expect(languageDisplayName('ice', 'de'), 'Isländisch');
    expect(languageDisplayName('nno', 'en'), 'Norwegian');
    // Withdrawn codes, still found on DVDs.
    expect(languageDisplayName('iw', 'en'), 'Hebrew');
    expect(languageDisplayName('in', 'en'), 'Indonesian');
    const codes = [
      'bul', 'cat', 'est', 'hrv', 'ice', 'lav', 'lit', 'slo', 'slv', 'srp', //
      'bos', 'mac', 'alb', 'baq', 'glg', 'ben', 'tam', 'tel', 'urd', 'fil',
    ];
    for (final locale in ['es', 'fr', 'de', 'ja', 'pt', 'hi', 'ar']) {
      for (final code in codes) {
        final name = languageDisplayName(code, locale);
        expect(name, isNotNull, reason: '$code in $locale');
      }
      expect(
        languageDisplayName('hrv', locale),
        isNot('Croatian'),
        reason: locale,
      );
    }
  });
}
