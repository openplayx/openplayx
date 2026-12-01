import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/source_config.dart';

import '../sync/account_sync_test.dart' show session;

void main() {
  for (final invalidation in [
    'disabled folder',
    'changed revision',
    'disabled connection',
    'deleted folder',
  ]) {
    test(
      'writer rejects a scan after $invalidation and remains usable',
      () async {
        final directory = await Directory.systemTemp.createTemp('scan-guard-');
        final service = await LibraryService.openPaths(
          '${directory.path}/library.sqlite3',
          '${directory.path}/configuration.sqlite3',
          watchExternalChanges: false,
          startSync: false,
        );
        addTearDown(() async {
          service.close();
          await Future<void>.delayed(const Duration(milliseconds: 100));
          await directory.delete(recursive: true);
        });
        final configuration = service.repository.configuration;
        session(configuration, 'account');
        final scope = service.addFileSource('nas', name: 'Movies');
        configuration.execute('''INSERT INTO plugin_instance_configs
           (instance_id,plugin_id,config_json,config_version,revision,enabled_desired,owner)
           VALUES ('nas','smb','{}',2,1,1,'account')''');
        const source = SourceConfig(
          id: 'nas',
          name: 'NAS',
          kind: SourceKind.smb,
          address: 'smb://nas',
          revision: 1,
        );
        final request = <String, Object?>{
          'config': source,
          'scope': scope,
          'root': '',
          'batch': 'pending-scan',
          'extensions': ['mp4'],
          'entries': [
            const SourceEntry(
              ResourceRef('nas', '/movie.mp4'),
              'Movie.mp4',
              isFolder: false,
            ),
          ],
        };
        switch (invalidation) {
          case 'disabled folder':
            configuration.execute(
              'UPDATE file_sources SET enabled=0 WHERE id=?',
              [scope],
            );
          case 'changed revision':
            configuration.execute(
              "UPDATE plugin_instance_configs SET revision=2 WHERE instance_id='nas'",
            );
          case 'disabled connection':
            configuration.execute(
              "UPDATE plugin_instance_configs SET enabled_desired=0 WHERE instance_id='nas'",
            );
          case 'deleted folder':
            configuration.execute('DELETE FROM file_sources WHERE id=?', [
              scope,
            ]);
        }
        final writer = service.repository.workExecutor!;
        await expectLater(
          writer.request('scanBatch', request),
          throwsA(
            isA<StateError>().having(
              (error) => error.message,
              'reason',
              contains(
                invalidation == 'deleted folder'
                    ? 'no longer available'
                    : 'configuration changed',
              ),
            ),
          ),
        );
        // Rejected stale work must not leave partial media or resource rows.
        expect(
          service.repository.db.select('SELECT * FROM resources'),
          isEmpty,
        );
        // A rejected message must not terminate the serialized writer isolate.
        await expectLater(
          writer.request('metadataReconcile', {
            'revisions': <String, int>{},
            'rule': 'default',
            'full': false,
          }),
          completion(0),
        );
        expect(
          service.repository.db.select('SELECT * FROM resources'),
          isEmpty,
        );
      },
    );
  }
}
