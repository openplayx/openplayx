import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/disc_directory.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/library/library_service.dart';

class _Sources extends SourceManager {
  _Sources(this.plugin);
  final LocalFolderPlugin plugin;
  @override
  List<SourceConfig> get configs => [plugin.config];
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  Future<BrowseResult> browse(String id, BrowseRequest r) =>
      plugin.browse(r, CallContext.forInstance(id));
}

void main() {
  late Directory root;
  late LocalFolderPlugin source;
  final context = CallContext.forInstance('discs');
  Future<void> touch(String p) async {
    final f = File('${root.path}/$p');
    await f.parent.create(recursive: true);
    await f.writeAsBytes([1]);
  }

  setUp(() async {
    root = await Directory.systemTemp.createTemp('disc-source-');
    for (final f in [
      'Blu ray title/BDMV/index.bdmv',
      'Blu ray title/BDMV/MovieObject.bdmv',
      'Blu ray title/BDMV/PLAYLIST/00000.mpls',
      'Blu ray title/BDMV/CLIPINF/00000.clpi',
      'Blu ray title/BDMV/STREAM/00000.m2ts',
      'DVD title/VIDEO_TS/VIDEO_TS.IFO',
      'DVD title/VIDEO_TS/VIDEO_TS.BUP',
      'DVD title/VIDEO_TS/VTS_01_0.IFO',
      'DVD title/VIDEO_TS/VTS_01_1.VOB',
    ]) {
      await touch(f);
    }
    source = LocalFolderPlugin(
      SourceConfig(
        id: 'discs',
        kind: SourceKind.local,
        name: 'Discs',
        address: root.path,
      ),
    );
  });
  tearDown(() async {
    await source.dispose();
    await root.delete(recursive: true);
  });
  test(
    'each complete local disc is one playable item, not navigable fragments',
    () async {
      final page = await source.browse(const BrowseRequest(), context);
      expect(page.entries, hasLength(2));
      expect(page.entries.every((e) => e.isDisc && !e.isFolder), isTrue);
      for (final e in page.entries) {
        final stream = await source.resolve(ResolveRequest(e.ref), context);
        expect(stream.uri.scheme, e.name.startsWith('Blu') ? 'bluray' : 'dvd');
        expect(stream.uri.replace(scheme: 'file').toFilePath(), e.ref.id);
        expect(stream.uri.hasAuthority, isTrue);
        await stream.release();
      }
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      final fileSource = library.addFileSource('discs', root: root.path);
      final sources = _Sources(source);
      await library.scan(fileSource, sources);
      await library.scan(fileSource, sources);
      expect(library.query(), hasLength(2));
    },
  );
  test(
    'native reader cannot follow symlinks or bypass source authorization',
    () async {
      final outside = await Directory.systemTemp.createTemp('disc-outside-');
      addTearDown(() => outside.delete(recursive: true));
      await Link('${root.path}/Blu ray title/BDMV/STREAM/outside')
          .create(outside.path);
      final page = await source.browse(const BrowseRequest(), context);
      expect(page.entries.map((e) => e.name), ['DVD title']);
      await expectLater(
        source.resolve(
          ResolveRequest(ResourceRef('discs', '${root.path}/Blu ray title')),
          context,
        ),
        throwsA(isA<PluginException>()),
      );
      await expectLater(
        source.resolve(
          ResolveRequest(ResourceRef('discs', outside.path)),
          context,
        ),
        throwsA(isA<PluginException>()),
      );
    },
  );
  test(
    'a disc found by its standard folder is named after its parent',
    () async {
      for (final (title, folder) in [
        ('DVD title', 'VIDEO_TS'),
        ('Blu ray title', 'BDMV'),
      ]) {
        final plugin = LocalFolderPlugin(
          SourceConfig(
            id: 'discs',
            kind: SourceKind.local,
            name: 'Disc',
            address: '${root.path}/$title',
          ),
        );
        addTearDown(plugin.dispose);
        final page = await plugin.browse(const BrowseRequest(), context);
        final entry = page.entries.single;
        expect(entry.name, title);
        expect(entry.ref.id, endsWith('/$folder'));
        expect(entry.isDisc, isTrue);
      }
      expect(discName('/films/My film/AUDIO_TS'), 'My film');
      expect(discName('/films/My film'), 'My film');
      expect(discName('/VIDEO_TS'), 'VIDEO_TS');
    },
  );
  test('a disc scanned before as VIDEO_TS gets its name, a title stays', () {
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    SourceEntry entry(String film, String name) => SourceEntry(
      ResourceRef('discs', '/films/$film/VIDEO_TS'),
      name,
      isFolder: false,
      isDisc: true,
    );
    final media = library.register(entry('A', 'VIDEO_TS'));
    final named = library.register(entry('B', 'VIDEO_TS'));
    library.rename(named, 'My title');
    expect(library.register(entry('A', 'A')), media);
    expect(library.register(entry('B', 'B')), named);
    expect(library.mediaTitle(media), 'A');
    expect(library.resources(media).single['name'], 'A');
    expect(library.mediaTitle(named), 'My title');
  });
  test(
    'the cover comes from the main film and not from scrambled video',
    () async {
      final folder = Directory('${root.path}/Film/VIDEO_TS');
      await folder.create(recursive: true);
      Future<File> vob(String name, int sectors, {bool scrambled = false}) {
        final bytes = List<int>.filled(sectors * 2048, 0);
        for (var o = 0; o < bytes.length; o += 2048) {
          bytes.setAll(o, [0, 0, 1, 0xba]);
          bytes.setAll(o + 14, [0, 0, 1, 0xe0, 0, 0, scrambled ? 0x90 : 0x80]);
        }
        return File('${folder.path}/$name').writeAsBytes(bytes);
      }

      await vob('VTS_01_0.VOB', 90);
      await vob('VTS_01_1.VOB', 10);
      await vob('VTS_02_1.VOB', 10);
      await vob('VTS_02_2.VOB', 80);
      final uri = Uri.file('${root.path}/Film').replace(scheme: 'dvd');
      expect((await discCoverFile(uri))!.path, endsWith('VTS_02_2.VOB'));
      await vob('VTS_02_2.VOB', 80, scrambled: true);
      expect(await discCoverFile(uri), isNull);
    },
  );
}
