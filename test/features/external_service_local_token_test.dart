import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/presentation/assistant/plugins/external_service_detail_view.dart';

import '../app_test_host.dart';

class _Setup extends ExternalServiceSetup {
  _Setup(ExternalServiceRegistry registry) : super(registry: registry);
  int checks = 0;

  @override
  Future<ExternalService> recheck(ExternalService service) async {
    checks++;
    if (await registry.token(service.id) != 'local-token') {
      throw const ExternalServiceException('缺少访问令牌', code: 'token_missing');
    }
    final checked = service.copyWith(available: true, tools: ['search']);
    await registry.save(checked);
    return checked;
  }
}

void main() {
  testWidgets(
    'Connector detail accepts a local token without space password setup',
    (tester) async {
      final db = sqlite3.openInMemory();
      final registry = ExternalServiceRegistry(db: db);
      final setup = _Setup(registry);
      const service = ExternalService(
        id: 'connector:space_a/connector_a/service_a',
        name: 'qBittorrent',
        baseUrl: 'http://service.opx.invalid',
        endpoint: 'http://service.opx.invalid/api/mcp',
        serverName: 'qbittorrent',
      );
      await registry.save(service);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await registry.changes.close();
        db.close();
      });
      await tester.pumpWidget(
        TestApp(
          home: ExternalServiceDetailView(setup: setup, serviceId: service.id),
        ),
      );
      await tester.pumpAndSettle();
      final check = find.byKey(const ValueKey('external-check-access'));
      final tools = find.byKey(const ValueKey('external-tools'));
      expect(
        tester.getTopLeft(check).dy,
        lessThan(tester.getTopLeft(tools).dy),
      );
      await tester.tap(check);
      await tester.pumpAndSettle();
      expect(setup.checks, 1);
      expect(find.text('缺少访问令牌'), findsOneWidget);
      await tester.ensureVisible(
        find.byKey(const ValueKey('external-local-token')),
      );
      await tester.tap(find.byKey(const ValueKey('external-local-token')));
      await tester.pumpAndSettle();
      final input = find.descendant(
        of: find.byKey(const ValueKey('external-local-token-input')),
        matching: find.byType(EditableText),
      );
      expect(tester.widget<EditableText>(input).obscureText, isTrue);
      await tester.enterText(input, 'local-token');
      await tester.pump();
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      expect(await registry.token(service.id), 'local-token');
      expect(registry.get(service.id)!.available, isTrue);
      expect(registry.get(service.id)!.tools, ['search']);
      expect(setup.checks, 2);
      expect(find.text('连接正常'), findsOneWidget);
      expect(find.text('已配置'), findsNothing);
      expect(
        find.byKey(ValueKey('external-detail-status-${service.id}')),
        findsNothing,
      );
      expect(find.byKey(const ValueKey('external-tools')), findsOneWidget);
      expect(find.byKey(const ValueKey('external-local-token')), findsNothing);
      expect(find.byKey(const ValueKey('external-recheck')), findsNothing);
      await tester.ensureVisible(check);
      await tester.tap(check);
      await tester.pumpAndSettle();
      expect(setup.checks, 3);
      expect(find.text('连接正常'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
