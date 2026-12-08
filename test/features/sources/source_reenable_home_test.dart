import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_store.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';

import '../../app_test_host.dart';
import '../../data/sync/account_sync_test.dart' show session;
import '../../support/library_test_helpers.dart';
import '../player/player_page_test.dart' show FakeBackend;

class _OfflineSources extends SourceManager {
  _OfflineSources({required super.configuration});

  @override
  Future<void> warmUp({int limit = 4}) async {}

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    throw StateError('This source is offline; its cached media must be usable');
  }
}

class _ScanCountingLibrary extends LibraryService {
  _ScanCountingLibrary(super.db, {required super.configuration})
    : super(startSync: false);

  int scans = 0;
  @override
  Future<void> scan(String fileSource, SourceManager sources) async {
    scans++;
    throw StateError('Enabling a source must not rescan its folders');
  }
}

void main() {
  testWidgets(
    'phone source menu restores home from cached disabled Space policy without starting a new SMB scan',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      final config = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(config);
      session(config, 'a');
      final library = _ScanCountingLibrary(
        sqlite3.openInMemory(),
        configuration: config,
      );
      final sources = _OfflineSources(
        configuration: SourceConfigurationService(config),
      );
      addTearDown(() async {
        await sources.dispose();
        library.close();
      });
      await sources.save(
        const SourceConfig(
          id: 'nas',
          name: 'Offline SMB',
          kind: SourceKind.smb,
          address: 'smb://nas/video',
          enabled: false,
        ),
        '',
      );
      final scope = library.addFileSource('nas', root: '/video', name: 'video');
      final id = library.register(
        const SourceEntry(
          ResourceRef('nas', '/video/Cached film.mp4'),
          'Cached film.mp4',
          isFolder: false,
        ),
      );
      addToLibrary(library, id, fileSource: scope);
      library.repository.markScanComplete(scope);
      final scanClock = Map<String, Object?>.from(
        library.db.select('SELECT * FROM scan_clocks').single,
      );
      final store = SyncStore(config);
      store.put('a', 'source_binding', 'nas', {
        'local_id': 'nas',
        'source_uid': 'shared-nas',
        'root': '/video',
      });
      store.put('a', 'config', 'source:shared-nas', {
        'id': 'source:shared-nas',
        'version': 1,
        'values': {'scan_enabled': false},
      });
      store.put('a', 'source_visibility', 'nas', {
        'enabled': false,
        'folders': {'': true},
      });

      await tester.pumpWidget(
        TestApp(
          home: AppShell(
            sources: sources,
            library: library,
            backend: FakeBackend(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final empty = find.text(
        AppLocalizations.of(tester.element(find.byType(AppShell)))
            .libraryEmptyNoMedia,
      );
      expect(empty, findsOneWidget);

      Future<void> toggle() async {
        await tester.tap(find.byKey(const ValueKey('nav-sources')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('source-menu-nas')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('source-toggle-nas')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('nav-home')));
        await tester.pumpAndSettle();
      }

      // Use the same menu and tab navigation as the reported iPhone flow.
      await toggle();
      expect(sources.configs.single.enabled, isTrue);
      expect(empty, findsNothing);
      expect(find.text('Cached film.mp4'), findsWidgets);
      expect(library.query().single['id'], id);
      await toggle();
      expect(sources.configs.single.enabled, isFalse);
      expect(empty, findsOneWidget);
      await toggle();
      expect(empty, findsNothing);
      expect(find.text('Cached film.mp4'), findsWidgets);
      expect(library.scans, 0);
      expect(
        Map<String, Object?>.from(
          library.db.select('SELECT * FROM scan_clocks').single,
        ),
        scanClock,
      );
      expect(library.repository.scanTask(scope), isEmpty);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
