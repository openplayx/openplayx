import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/discovered_source.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/features/sources/view/source_page.dart';
import 'package:openplayx/features/sources/view/widgets/source_list_widgets.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import 'connector_source_setup_test.dart' show DiscoveredSources;

class _Directory extends DiscoveredSources {
  final hidden = <String>{};
  int refreshes = 0;
  @override
  bool get syncsDiscoveredSources => true;
  @override
  String? get sourceSyncError => 'offline';
  @override
  bool sourceHidden(DiscoveredSource source) =>
      hidden.contains(source.serviceId);
  @override
  Future<void> hideDiscoveredSource(DiscoveredSource source, bool value) async {
    if (value) {
      hidden.add(source.serviceId);
    } else {
      hidden.remove(source.serviceId);
    }
  }

  @override
  Future<void> syncDiscoveredSources() async {
    refreshes++;
  }
}

class _Playing extends SourceManager {
  _Playing(SourceConfigurationService configuration)
    : super(configuration: configuration);
  @override
  SourceInstanceImpact impact(String id) =>
      const SourceInstanceImpact(playing: 1, running: 1);
}

void main() {
  testWidgets(
    'connector directory refreshes, collapses, hides and restores sources',
    (tester) async {
      final sources = _Directory();
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      await tester.pumpWidget(
        TestApp(
          home: SourcePage(manager: sources, library: library),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(SourcePage)));
      expect(sources.refreshes, 1);
      await tester.tap(find.byKey(const ValueKey('sync-connector-sources')));
      await tester.pumpAndSettle();
      expect(sources.refreshes, 2);
      final heading = find.text('${l.connectorSources} (1)');
      await tester.tap(heading);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('discovered-service_a')), findsNothing);
      await tester.tap(heading);
      await tester.pumpAndSettle();
      final menu = find.descendant(
        of: find.byKey(const ValueKey('discovered-service_a')),
        matching: find.byType(SourceActionsMenu),
      );
      await tester.tap(menu);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.connectorSourceHide).last);
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, l.cancel).last);
      await tester.pumpAndSettle();
      expect(sources.hidden, isEmpty);
      await tester.tap(menu);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.connectorSourceHide).last);
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(ShadButton, l.connectorSourceHide).last,
      );
      await tester.pumpAndSettle();
      expect(sources.hidden, {'service_a'});
      await tester.tap(find.byKey(const ValueKey('connector-section-menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.connectorSourcesHidden).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.connectorSourceRestore));
      await tester.pumpAndSettle();
      expect(sources.hidden, isEmpty);
      expect(find.text(l.connectorSourceNoneHidden), findsOneWidget);
      Navigator.of(tester.element(find.byType(ShadDialog))).pop();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );
  testWidgets(
    'disabling active playback requires confirmation and cancellation preserves it',
    (tester) async {
      final configuration = SourceConfigurationService(sqlite3.openInMemory());
      final manager = _Playing(configuration);
      addTearDown(configuration.close);
      addTearDown(manager.dispose);
      await manager.save(
        const SourceConfig(
          id: 'plex',
          name: 'Plex',
          kind: SourceKind.plex,
          address: 'http://localhost:32400',
        ),
        'secret',
      );
      await tester.pumpWidget(TestApp(home: SourcePage(manager: manager)));
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(SourcePage)));
      Future<void> toggle() async {
        await tester.tap(find.byKey(const ValueKey('source-menu-plex')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('source-toggle-plex')));
        await tester.pumpAndSettle();
      }

      await toggle();
      expect(find.text(l.disableSourceConfirm), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, l.cancel).last);
      await tester.pumpAndSettle();
      expect(manager.configs.single.enabled, isTrue);
      await toggle();
      await tester.tap(find.widgetWithText(ShadButton, l.disable).last);
      await tester.pumpAndSettle();
      expect(manager.configs.single.enabled, isFalse);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
