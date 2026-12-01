import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/library/library_work_executor.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/library/library_query_worker.dart';
import 'package:openplayx/data/sources/source_config.dart';

import '../sync/account_sync_test.dart' show session;

void main() {
  test('disk-backed workers initialize, ingest, query, export and reject invalid operations', () async {
    final temp = await Directory.systemTemp.createTemp('library-workers-');
    final path = '${temp.path}/library.sqlite3',
        config = '${temp.path}/config.sqlite3';
    final service = await LibraryService.openPaths(
      path,
      config,
      watchExternalChanges: false,
      startSync: false,
    );
    session(service.repository.configuration, 'a');
    final writer = service.repository.workExecutor!;
    final scope = service.addFileSource('nas', name: 'Movies');
    final query = LibraryQueryWorker(path, config);
    addTearDown(() async {
      query.close();
      service.close();
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await temp.delete(recursive: true);
    });
    const source = SourceConfig(
      id: 'nas',
      name: 'NAS',
      kind: SourceKind.smb,
      address: 'smb://nas',
    );
    final count = await writer.request('scanBatch', {
      'config': source,
      'scope': scope,
      'root': '',
      'batch': 'batch',
      'extensions': ['mp4'],
      'entries': [
        const SourceEntry(
          ResourceRef('nas', '/film.mp4'),
          'Film.mp4',
          isFolder: false,
        ),
      ],
    });
    expect(count, isNotNull);
    await writer.request('finishScan', {'scope': scope, 'batch': 'batch'});
    final request = <String, Object?>{
      'enabled': [scope],
      'hidden': <String>[],
      'offset': 0,
      'limit': 20,
    };
    final rows = await query.query(request);
    expect(rows.single['title'], 'Film.mp4');
    expect(await query.query({...request, 'search': 'absent'}), isEmpty);
    final counts = await query.query({...request, 'operation': 'counts'});
    expect(counts.single['count'], 1);
    expect(await query.query({...request, 'operation': 'resume'}), isEmpty);
    await expectLater(
      query.query({...request, 'enabled': 1}),
      throwsStateError,
    );
    // A failed request leaves the worker and its read transaction usable.
    expect(await query.query(request), hasLength(1));
    await writer.request('catalogStart', {
      'token': 'export',
      'source': 'nas',
      'after': 0,
      'until': 100000,
    });
    final exported = await writer.request('catalogPage', {
      'token': 'export',
      'owner': 'a',
      'last': '',
    }) as List;
    expect(exported, hasLength(1));
    expect((exported.single as Map)['name'], 'Film.mp4');
    await writer.request('catalogEnd', {'token': 'export'});
    expect(
      await writer.request('catalogPage', {
        'token': 'export',
        'owner': 'a',
        'last': '',
      }),
      isEmpty,
    );
    await writer.request('cacheProgress', {'owner': 'a'});
    await writer.request('projectCatalog', {'owner': 'a', 'ids': <String>[]});
    await expectLater(writer.request('unknown', {}), throwsArgumentError);
    await expectLater(
      writer.request('scanBatch', {'config': source, 'scope': 'deleted'}),
      throwsStateError,
    );
    query.close();
    await expectLater(query.query(request), throwsStateError);
    writer.close();
    writer.close();
    await expectLater(
      writer.request('initialize', {'recover': false}),
      throwsStateError,
    );
  });

  test(
    'workers report opening errors and closing an unused writer is safe',
    () async {
      final query = LibraryQueryWorker(
        '/nonexistent/opx/library',
        '/nonexistent/opx/config',
      );
      await expectLater(query.query({}), throwsStateError);
      query.close();
      final writer = LibraryWriteWorker(
        '/nonexistent/opx/library',
        '/nonexistent/opx/config',
      );
      await expectLater(
        writer.request('initialize', {'recover': true}),
        throwsStateError,
      );
      writer.close();
      LibraryWriteWorker('', '').close();
    },
  );
}
