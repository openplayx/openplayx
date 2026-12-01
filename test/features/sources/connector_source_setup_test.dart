import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/data/remote_access/discovered_source.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/features/sources/view/source_page.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import 'source_flow_test.dart' show MemorySources;

class DiscoveredSources extends MemorySources {
  @override
  List<DiscoveredSource> get discoveredSources => const [
    DiscoveredSource(
      accountId: 'user_a',
      connectorId: 'connector_a',
      serviceId: 'service_a',
      name: '家庭 NAS',
      connectorName: '家庭 Connector',
      type: 'smb',
      status: 'enabled',
    ),
  ];
}

void main() {
  testWidgets('a Connector Plex server asks only for its token', (
    tester,
  ) async {
    final sources = _PlexSources();
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    await tester.pumpWidget(
      TestApp(
        home: SourcePage(manager: sources, library: library),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('家庭 Plex'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('访问令牌')), findsOneWidget);
    expect(find.byKey(const ValueKey('plex-manual')), findsNothing);
    expect(find.byKey(const ValueKey('用户名')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'discovered NAS goes straight to login and explicit scope without choosing a remote service',
    (tester) async {
      final sources = DiscoveredSources()
        ..network = const RemoteNetwork(
          outbound: {
            'type': 'vless',
            'server': 'relay.example',
            'server_port': 443,
            'tls': {'enabled': true, 'server_name': 'relay.example'},
          },
          credential: {'uuid': '11111111-1111-4111-8111-111111111111'},
          proxies: [RemoteProxy('service_a', 18000)],
        );
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      await tester.pumpWidget(
        TestApp(
          home: SourcePage(manager: sources, library: library),
        ),
      );
      await tester.pumpAndSettle();
      expect(sources.saved, isEmpty);
      expect(find.text('家庭 NAS'), findsOneWidget);
      await tester.tap(find.text('家庭 NAS'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('remote-proxy')), findsNothing);
      expect(find.byKey(const ValueKey('source-kind')), findsNothing);
      expect(find.byKey(const ValueKey('地址')), findsNothing);
      await tester.enterText(find.byKey(const ValueKey('用户名')), 'viewer');
      await tester.enterText(find.byKey(const ValueKey('密码')), 'password');
      await tester.ensureVisible(find.byKey(const ValueKey('source-save')));
      await tester.tap(find.byKey(const ValueKey('source-save')));
      await tester.pumpAndSettle();
      expect(sources.saved, hasLength(1));
      expect(sources.saved.single.remote!.proxy, 'service_a');
      expect(sources.saved.single.remote!.accountId, 'user_a');
      expect(library.fileSourceList(), isEmpty);
      await tester.tap(find.text('Videos'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('添加并显示到首页'));
      await tester.pumpAndSettle();
      expect(library.fileSourceList(), hasLength(1));
      expect(library.fileSourceList().single.root, 'folder');
      expect(sources.pendingDiscoveredSources, isEmpty);
      expect(find.byKey(const ValueKey('discovered-service_a')), findsNothing);
    },
  );

  testWidgets(
    'connector sources are an optional section after your own sources',
    (tester) async {
      final plain = MemorySources();
      await tester.pumpWidget(TestApp(home: SourcePage(manager: plain)));
      await tester.pumpAndSettle();
      // Without remote access there is no connector UI, not even a refresh.
      expect(find.byKey(const ValueKey('connector-section')), findsNothing);
      expect(
        find.byKey(const ValueKey('sync-connector-sources')),
        findsNothing,
      );

      final sources = DiscoveredSources()
        ..saved.add(
          const SourceConfig(
            id: 'own',
            kind: SourceKind.smb,
            name: '我的 SMB',
            address: 'smb://host/share',
          ),
        );
      await tester.pumpWidget(TestApp(home: SourcePage(manager: sources)));
      await tester.pumpAndSettle();
      final own = tester.getTopLeft(find.text('我的 SMB')).dy;
      final section = tester
          .getTopLeft(find.byKey(const ValueKey('connector-section')))
          .dy;
      final pending = tester.getTopLeft(find.text('家庭 NAS')).dy;
      expect(own, lessThan(section));
      expect(section, lessThan(pending));
      expect(
        find.byKey(const ValueKey('sync-connector-sources')),
        findsOneWidget,
      );

      // The section collapses to its header.
      await tester.tap(find.text('来自 Connector (1)'));
      await tester.pumpAndSettle();
      expect(find.text('家庭 NAS'), findsNothing);
    },
  );
}

class _PlexSources extends MemorySources {
  @override
  List<DiscoveredSource> get discoveredSources => const [
    DiscoveredSource(
      accountId: 'user_a',
      connectorId: 'connector_a',
      serviceId: 'service_0f0e0d0c-0b0a-4908-8706-050403020100',
      name: '家庭 Plex',
      connectorName: '家庭 Connector',
      type: 'plex',
      status: 'enabled',
    ),
  ];
}
