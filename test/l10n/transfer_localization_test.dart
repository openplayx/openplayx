import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/l10n/l10n.dart';

void main() {
  tearDown(() => setAppStrings(lookupAppLocalizations(const Locale('en'))));

  test('transfer errors follow language changes without restarting', () async {
    for (final (locale, invalidName, incomplete, cancelled) in [
      (
        const Locale('en'),
        'Invalid destination filename.',
        'File transfer was incomplete.',
        'Transfer cancelled.',
      ),
      (
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        '目标文件名无效。',
        '文件传输未完成。',
        '传输已取消。',
      ),
      (
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        '目標檔案名稱無效。',
        '檔案傳輸未完成。',
        '傳輸已取消。',
      ),
    ]) {
      setAppStrings(lookupAppLocalizations(locale));
      expect(
        () => validateWriteName('../movie.mkv'),
        throwsA(
          isA<PluginException>().having(
            (e) => e.message,
            'message',
            invalidName,
          ),
        ),
      );
      await expectLater(
        checkedWriteStream(Stream.value([1]), 2).drain<void>(),
        throwsA(
          isA<PluginException>().having(
            (e) => e.message,
            'message',
            incomplete,
          ),
        ),
      );
      final cancellation = SourceWriteCancellation()..cancel();
      expect(
        cancellation.check,
        throwsA(
          isA<PluginException>().having((e) => e.message, 'message', cancelled),
        ),
      );
    }
  });
}
