import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_store.dart';
import 'package:openplayx/presentation/sources/controllers/sources_controller.dart';

import '../../support/library_test_helpers.dart';
import '../sync/account_sync_test.dart' show session;

class _ScanCountingLibrary extends LibraryService {
  _ScanCountingLibrary(super.db, {required super.configuration})
    : super(ownWriter: true, startSync: false);

  int scans = 0;
  @override
  Future<void> scan(String fileSource, SourceManager sources) async {
    scans++;
    throw StateError('Changing a source switch must not start a scan');
  }
}

class _BrowseCountingSources extends SourceManager {
  _BrowseCountingSources({required super.configuration});

  int browses = 0;
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    browses++;
    throw StateError('Changing a source switch must not traverse SMB');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final persisted in [false, true]) {
    test(
      'SMB re-enable restores indexed media and progress without syncing or rescanning (${persisted ? "file" : "memory"})',
      () async {
        final directory = Directory.systemTemp.createTempSync(
          'opx-enable-policy-',
        );
        final config = persisted
            ? sqlite3.open('${directory.path}/configuration.sqlite3')
            : sqlite3.openInMemory();
        ConfigurationDatabase.initialize(config);
        session(config, 'a');
        final library = _ScanCountingLibrary(
          persisted
              ? sqlite3.open('${directory.path}/library.sqlite3')
              : sqlite3.openInMemory(),
          configuration: config,
        );
        final sources = _BrowseCountingSources(
          configuration: SourceConfigurationService(config),
        );
        final controller = SourcesController(
          sources: sources,
          library: library,
        );
        addTearDown(() async {
          controller.dispose();
          await sources.dispose();
          library.close();
          directory.deleteSync(recursive: true);
        });
        await sources.save(
          const SourceConfig(
            id: 'nas',
            name: 'NAS',
            kind: SourceKind.smb,
            address: 'smb://nas/video',
            enabled: false,
          ),
          '',
        );
        final scope = library.addFileSource('nas', root: '/video');
        final id = library.register(
          const SourceEntry(
            ResourceRef('nas', '/video/Film.mp4'),
            'Film.mp4',
            isFolder: false,
          ),
        );
        addToLibrary(library, id, fileSource: scope);
        final privateId = library.register(
          const SourceEntry(
            ResourceRef('nas', '/video/private/Private.mp4'),
            'Private.mp4',
            isFolder: false,
          ),
        );
        addToLibrary(library, privateId, fileSource: scope);
        final disabledScope = library.addFileSource('nas', root: '/other');
        final disabledId = library.register(
          const SourceEntry(
            ResourceRef('nas', '/other/Disabled.mp4'),
            'Disabled.mp4',
            isFolder: false,
          ),
        );
        addToLibrary(library, disabledId, fileSource: disabledScope);
        library.setFileSourceEnabled(disabledScope, false);
        library.repository.markScanComplete(scope);
        final resource =
            library.db.select('SELECT id FROM resources WHERE media_id=?', [
                  id,
                ]).single['id']
                as String;
        library.saveProgress(
          resource,
          library.beginSession(resource),
          const Duration(minutes: 3),
          const Duration(minutes: 90),
        );
        Map<String, Object?> scanSnapshot() => {
          for (final table in [
            'resources',
            'evidence',
            'media_evidence',
            'scan_tasks',
            'scan_queue',
            'scan_clocks',
            'file_source_state',
            'account_progress',
          ])
            table: [
              for (final row in library.db.select(
                'SELECT * FROM $table ORDER BY rowid',
              ))
                Map<String, Object?>.from(row),
            ],
        };
        final before = scanSnapshot();
        final store = SyncStore(config);
        store.put('a', 'source_binding', 'nas', {
          'local_id': 'nas',
          'source_uid': 'shared-nas',
          'root': '/video',
        });
        store.put('a', 'config', 'source:shared-nas', {
          'id': 'source:shared-nas',
          'version': 4,
          'values': {
            'scan_enabled': false,
            'scan_exclusions': ['private'],
          },
        });
        store.put('a', 'source_visibility', 'nas', {
          'enabled': false,
          'folders': {'': true},
        });
        library.followSources(sources);
        expect(library.query(), isEmpty);
        expect(await library.queryAsync(), isEmpty);
        expect(await library.continueWatchingAsync(), isEmpty);

        await controller.setEnabled('nas', true);
        expect(controller.state.failure, isNull);
        expect(controller.state.busy, isFalse);
        expect(library.query().single['id'], id);
        expect((await library.queryAsync()).single['id'], id);
        expect((await library.continueWatchingAsync()).single['id'], id);
        expect(
          library.progressOf(resource)!.position,
          const Duration(minutes: 3),
        );
        final values =
            store.get('a', 'config', 'source:shared-nas')!['values'] as Map;
        expect(values['scan_enabled'], true);
        expect(values['scan_exclusions'], ['private']);
        final proposal = store.all('a', 'proposal').single;
        expect((proposal['body'] as Map)['patch'], {'scan_enabled': true});
        final clock = ConfigurationDatabase.readSetting(
          config,
          'source_edit_clocks',
          'nas',
        ) as Map;
        expect(proposal['clock_id'], clock['id']);
        // Repeated edits must also restore visibility without waiting for upload.
        await controller.setEnabled('nas', false);
        expect(library.query(), isEmpty);
        expect(await library.continueWatchingAsync(), isEmpty);
        await controller.setEnabled('nas', true);
        expect((await library.queryAsync()).single['id'], id);
        expect((await library.continueWatchingAsync()).single['id'], id);
        // Keep excluded media and independently disabled folders hidden. The
        // restored list is read from the existing index, with its history intact.
        expect(library.repository.fileSource(disabledScope)!['enabled'], 0);
        expect(scanSnapshot(), before);
        expect(
          library.fileSourceList().any((source) => source.scanning),
          isFalse,
        );
        expect(library.scans, 0);
        expect(sources.browses, 0);
        // Pending local edits survive opening a second database connection.
        if (persisted) {
          final reopened = sqlite3.open(
            '${directory.path}/configuration.sqlite3',
          );
          expect(
            (SyncStore(reopened)
                    .get('a', 'config', 'source:shared-nas')!['values']
                as Map)['scan_enabled'],
            true,
          );
          reopened.close();
        }
      },
    );
  }
}
