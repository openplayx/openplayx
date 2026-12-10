import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/l10n/l10n.dart';

void main() {
  test('paused members get an explanation instead of a raw code', () {
    final zh = lookupAppLocalizations(const Locale('zh'));
    expect(
      syncFailureText(zh, 'member_sync_paused'),
      '空间套餐已到期或已变更，你的同步已暂停，请联系空间管理员。',
    );
    expect(
      syncFailureText(zh, 'sync_unavailable'),
      contains('sync_unavailable'),
    );
    final hant = lookupAppLocalizations(
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    );
    expect(syncFailureText(hant, 'member_sync_paused'), contains('空間管理員'));
  });
}
