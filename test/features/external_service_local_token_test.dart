import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/presentation/assistant/plugins/external_service_detail_view.dart';

import '../app_test_host.dart';

class _Setup extends ExternalServiceSetup {
  _Setup(ExternalServiceRegistry registry) : super(registry: registry);
  @override
  Future<ExternalService> recheck(ExternalService service) async {
    expect(await registry.token(service.id), 'local-token');
    final checked = service.copyWith(available: true);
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
          home: ExternalServiceDetailView(
            setup: _Setup(registry),
            serviceId: service.id,
          ),
        ),
      );
      await tester.pumpAndSettle();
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
      expect(tester.takeException(), isNull);
    },
  );
}
