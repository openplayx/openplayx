import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_store.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../data/sync/account_sync_test.dart' show session, source;

const _config = SourceConfig(
  id: 'nas',
  name: 'NAS',
  kind: SourceKind.smb,
  address: 'smb://source-test.opx.invalid',
);

class _Sources extends SourceManager {
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  List<SourceConfig> get configs => const [_config];
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async =>
      BrowseResult([
        SourceEntry(
          ResourceRef(id, '${request.node!.id}/clip.mkv'),
          'clip.mkv',
          isFolder: false,
          size: 1024,
        ),
      ]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late LibraryService library;
  late SyncStore store;
  late _Sources sources;
  List<Object?> roots() =>
      (store.get('a', 'config', 'source:$source')!['values']
              as Map)['scan_roots']
          as List;

  void open({required String role}) {
    library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    sources = _Sources();
    addTearDown(sources.dispose);
    session(library.configuration, 'a');
    store = SyncStore(library.configuration);
    store.put('a', 'meta', 'device', {'role': role});
    store.put('a', 'source', source, {
      'protocol': 'smb',
      'namespace': 'connector:connector-test:service_$source',
    });
    store.put('a', 'source_binding', 'nas', {
      'local_id': 'nas',
      'source_uid': source,
      'root': '',
    });
    store.put('a', 'config', 'source:$source', {
      'version': 1,
      'values': {
        'scan_roots': ['video'],
      },
    });
  }

  int found(String id) => library.db.select(
    'SELECT 1 FROM evidence WHERE file_source_id=?',
    [id],
  ).length;

  test('a second Connector folder is scanned as soon as it is added', () async {
    open(role: 'admin');
    final id = await library.addFileSourceAsync('nas', root: '/movie/Youtube');
    expect(roots(), ['movie/Youtube', 'video']);
    await library.scan(id, sources);
    expect(found(id), 1);
    final proposal = store.all('a', 'proposal').single;
    expect(jsonEncode(proposal['body']), contains('movie/Youtube'));

    await library.removeFileSourceAsync(id);
    expect(roots(), ['video']);
  });

  test('removing the connection keeps its folders shared', () async {
    open(role: 'admin');
    await library.addFileSourceAsync('nas', root: '/movie/Youtube');
    await library.removeFileSourcesOf('nas');
    expect(library.fileSourcesOf('nas'), isEmpty);
    expect(roots(), ['movie/Youtube', 'video']);
  });

  test('a member cannot widen the shared scope', () async {
    open(role: 'member');
    final id = await library.addFileSourceAsync('nas', root: '/movie/Youtube');
    expect(roots(), ['video']);
    await library.scan(id, sources);
    expect(found(id), 0);
  });
}
