import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/l10n/l10n.dart';

void main() {
  test('known sync failures get human-readable explanations', () {
    final zh = lookupAppLocalizations(const Locale('zh'));
    expect(
      syncFailureText(zh, 'member_sync_paused'),
      '空间套餐已到期或已变更，你的同步已暂停，请联系空间管理员。',
    );
    expect(
      syncFailureText(zh, 'sync_unavailable'),
      isNot(contains('sync_unavailable')),
    );
    expect(syncFailureText(zh, 'sync_unavailable'), contains('同步服务'));
    expect(syncFailureText(zh, 'network_error'), contains('网络'));
    expect(syncFailureText(zh, 'sync_device_revoked'), contains('登录状态已失效'));
    expect(
      syncFailureText(zh, 'unexpected_backend_code'),
      contains('unexpected_backend_code'),
    );
    expect(syncFailureText(zh, 'space_storage_full'), contains('存储已满'));
    final hant = lookupAppLocalizations(
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    );
    expect(syncFailureText(hant, 'member_sync_paused'), contains('空間管理員'));
    expect(syncFailureText(hant, 'sync_unavailable'), contains('同步服務'));
  });
}
