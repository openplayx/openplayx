import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/playback/smart_playlist.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

class FixtureLibrary extends LibraryService {
  FixtureLibrary() : super(sqlite3.openInMemory(), startSync: false);
  final visible = <Map<String, Object?>>[];
  @override
  Future<List<Map<String, Object?>>> queryAsync({
    String? contentType,
    String search = '',
    String? genre,
    int? year,
    int? age,
    int? score,
    bool? watched,
    bool topLevel = false,
    Set<String>? onlyGroups,
    bool includeTotal = true,
    int offset = 0,
    int limit = 40,
  }) async => visible.skip(offset).take(limit).toList();
}

void main() {
  test('song rules combine all/one and reject unsupported metadata instead of ignoring it', () {
    final query = SongSmartPlaylist.parse(
      '<smartplaylist type="songs"><match>one</match>'
      '<rule field="filename" operator="is"><value>tone.dsm</value></rule>'
      '<rule field="title" operator="startswith"><value>concert</value></rule></smartplaylist>',
    );
    expect(
      query.matches(title: 'Other', filename: 'TONE.DSM', path: '/a'),
      isTrue,
    );
    expect(
      query.matches(title: 'Concert live', filename: 'a.wav', path: '/a'),
      isTrue,
    );
    expect(
      query.matches(title: 'Other', filename: 'a.wav', path: '/a'),
      isFalse,
    );
    expect(
      () => SongSmartPlaylist.parse(
        '<smartplaylist type="songs"><rule field="genre" '
        'operator="is"><value>Jazz</value></rule></smartplaylist>',
      ),
      throwsFormatException,
    );
    expect(
      () =>
          SongSmartPlaylist.parse('<!DOCTYPE x><smartplaylist type="songs"/>'),
      throwsFormatException,
    );
  });

  test('queries only visible library resources, orders and limits the playable queue, then releases it', () async {
    final directory = await Directory.systemTemp.createTemp('xsp-test-');
    final library = FixtureLibrary();
    final sources = SourceManager();
    final scope = library.addFileSource('@local', name: 'Fixture audio');
    addTearDown(() async {
      library.close();
      await sources.dispose();
      await directory.delete(recursive: true);
    });
    for (final name in ['z-tone.dsm', 'a-tone.dsm', 'hidden-tone.dsm']) {
      final file = File('${directory.path}/$name')..writeAsBytesSync([0]);
      final id = library.register(
        SourceEntry(ResourceRef('@local', file.path), name, isFolder: false),
        localPath: file.path,
      );
      final resource =
          library.repository.db.select(
                'SELECT id FROM resources WHERE media_id=?',
                [id],
              ).single['id']
              as String;
      library.repository.observeMedia(scope, id);
      library.repository.observeMembership(id, 1);
      library.repository.observeResource(scope, resource, 'fixture');
      if (!name.startsWith('hidden'))
        library.visible.add({'id': id, 'title': name});
    }
    final file = File('${directory.path}/query.xsp')
      ..writeAsStringSync(
        '<smartplaylist type="songs"><rule field="filename" operator="contains">'
        '<value>tone</value></rule><order direction="ascending">filename</order><limit>1</limit></smartplaylist>',
      );
    final result = await openSongSmartPlaylist(file, library, sources);
    final playlist = File.fromUri(result.uri);
    final contents = await playlist.readAsString();
    expect(contents, contains('a-tone.dsm'));
    expect(contents, isNot(contains('z-tone.dsm')));
    expect(contents, isNot(contains('hidden-tone.dsm')));
    await result.release();
    expect(await playlist.exists(), isFalse);
  });
}
