import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/file_source.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_service.dart';
import 'package:openplayx/capabilities/playback/models/episode_queue.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/metadata/metadata_queue.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/source_scan_paths.dart';
import 'package:openplayx/presentation/library/controllers/media_detail_controller.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../data/sources/cloud_sources_test.dart'
    show Client, Request, Response, tokens;

/// A Google Drive as its API shows it: files by ID, each naming its parent.
class Drive {
  final files = <String, (String name, String parent, bool folder)>{
    'top': ('My Drive', '', true),
    'show': ('Breaking Bad', 'top', true),
    's1': ('Season 1', 'show', true),
    'e1': ('S01E01.mkv', 's1', false),
    'e2': ('S01E02.mkv', 's1', false),
    'extras': ('Extras', 's1', true),
    'x1': ('Making Of.mkv', 'extras', false),
  };
  final denied = <String>{};
  final sizes = <String, int>{};

  Map<String, Object?> _json(String id) => {
    'id': id,
    'name': files[id]!.$1,
    'mimeType': files[id]!.$3
        ? 'application/vnd.google-apps.folder'
        : 'video/x-matroska',
    'size': '${sizes[id] ?? 100}',
    if (files[id]!.$2.isNotEmpty) 'parents': [files[id]!.$2],
  };

  FutureOr<Response> answer(Request r) {
    if (r.uri.path.endsWith('/about')) {
      return Response(200, {
        'user': {'permissionId': 'me', 'emailAddress': 'a@example.com'},
      });
    }
    final query = r.uri.queryParameters['q'];
    if (query != null) {
      final folder = RegExp("'([^']+)' in parents").firstMatch(query)![1]!;
      if (denied.contains(folder)) return Response(404, {});
      return Response(200, {
        'files': [
          for (final id in files.keys)
            if (files[id]!.$2 == folder) _json(id),
        ],
      });
    }
    final id = r.uri.pathSegments.last;
    if (id == 'root') return Response(200, _json('top'));
    return files.containsKey(id) ? Response(200, _json(id)) : Response(404, {});
  }
}

class PathSources extends SourceManager {
  PathSources({this.kind = SourceKind.smb, this.address = 'smb://nas/share'});
  final SourceKind kind;
  final String address;

  /// Listings by folder ID; null means the folder cannot be read.
  final tree = <String, List<SourceEntry>?>{};

  /// Folders that ask for another account; [signedOut] refuses every folder.
  final otherAccount = <String>{};
  var signedOut = false;

  /// Whether the sign-in ends when such a folder is opened.
  var signsOut = false;
  var pageSize = 1000;
  @override
  List<SourceConfig> get configs => [
    SourceConfig(id: 's', kind: kind, name: 'S', address: address),
  ];
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    final folder = request.node?.id ?? '';
    if (otherAccount.contains(folder)) signedOut = signedOut || signsOut;
    if (signedOut || otherAccount.contains(folder)) {
      throw const PluginException('authRequired', 'sign in');
    }
    final entries = tree[folder];
    if (entries == null) {
      throw const PluginException('permissionDenied', 'denied');
    }
    final end = request.offset + pageSize;
    return BrowseResult(
      entries.skip(request.offset).take(pageSize).toList(),
      nextOffset: end < entries.length ? end : null,
    );
  }
}

SourceEntry dir(String id, [String? name]) => SourceEntry(
  ResourceRef('s', id),
  name ?? id.split('/').last,
  isFolder: true,
);
SourceEntry file(String id, [int size = 1]) => SourceEntry(
  ResourceRef('s', id),
  id.split('/').last,
  isFolder: false,
  size: size,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> withDrive(
    Future<void> Function(Drive, LibraryService, SourceManager) body, {
    String root = '',
  }) async {
    final drive = Drive();
    await HttpOverrides.runZoned(() async {
      final service = SourceConfigurationService(sqlite3.openInMemory());
      final manager = SourceManager(configuration: service);
      final library = LibraryService(sqlite3.openInMemory());
      try {
        await manager.save(
          SourceConfig(
            id: 'g',
            kind: SourceKind.googledrive,
            name: '',
            address: 'googledrive://account',
            cloudRootId: root,
          ),
          tokens().encode(),
        );
        await body(drive, library, manager);
      } finally {
        await manager.dispose();
        library.close();
        service.close();
      }
    }, createHttpClient: (_) => Client(drive.answer));
  }

  Map<String, Object?> row(LibraryService library, String item) =>
      library.db.select('SELECT * FROM resources WHERE item=?', [item]).single;
  String mediaOf(LibraryService library, String item) =>
      row(library, item)['media_id'] as String;
  void match(
    LibraryService library,
    String media,
    String id, {
    bool confirmed = false,
  }) => library.transaction(
    () => library.metadata.apply(
      media,
      MetadataRecord(
        ref: MetadataRef('tmdb', MediaKind.movie, id),
        fields: {'title': 'Match $id'},
      ),
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: library.metadata.revision(media),
      operationId: 'match-$media-$id',
      select: true,
      userConfirmed: confirmed,
    ),
  );
  List<String> available(LibraryService library) => [
    for (final r in library.db.select(
      'SELECT r.item FROM evidence e JOIN resources r ON r.id=e.resource_id '
      'WHERE e.available=1 ORDER BY r.item',
    ))
      r['item'] as String,
  ];

  test('a cloud episode is identified by its folder names', () async {
    await withDrive((drive, library, manager) async {
      drive.files
        ..['film'] = ('Arrival (2016)', 'top', true)
        ..['fm'] = ('Arrival (2016).mkv', 'film', false)
        ..['fxs'] = ('Extras', 'film', true)
        ..['fx'] = ('Interview.mkv', 'fxs', false);
      final service = MetadataService(library, manager);
      await library.scan(library.addFileSource('g'), manager);
      final episode = row(library, 'e1');
      expect(episode['path'], 'Breaking Bad/Season 1/S01E01.mkv');
      final evidence = service.evidence(episode['media_id'] as String);
      expect(evidence.title, 'Breaking Bad');
      expect(evidence.season, 1);
      // A bonus clip already belongs to the film beside its folder.
      final parent = library.db.select(
        'SELECT parent_id FROM metadata_relations WHERE child_id=?',
        [mediaOf(library, 'fx')],
      );
      expect(parent.single['parent_id'], mediaOf(library, 'fm'));
      expect(service.extraHostPending(mediaOf(library, 'x1')), isTrue);
      await service.dispose();
    });
  });

  test('a scope or root below the show still knows the show', () async {
    await withDrive((drive, library, manager) async {
      await library.scan(library.addFileSource('g', root: 's1'), manager);
      expect(row(library, 'e1')['path'], 'Breaking Bad/Season 1/S01E01.mkv');
    });
    await withDrive(root: 'show', (drive, library, manager) async {
      await library.scan(library.addFileSource('g'), manager);
      expect(row(library, 'e1')['path'], 'Breaking Bad/Season 1/S01E01.mkv');
    });
  });

  test('an older library gets paths; confirmed matches stay', () async {
    await withDrive((drive, library, manager) async {
      final scope = library.addFileSource('g');
      await library.scan(scope, manager);
      library.db.execute('UPDATE resources SET path=NULL');
      final wrong = mediaOf(library, 'e1'), kept = mediaOf(library, 'e2');
      match(library, wrong, '1');
      match(library, kept, '2', confirmed: true);
      library.db.execute("UPDATE metadata_queue SET state='completed'");
      await library.scan(scope, manager);
      expect(row(library, 'e2')['path'], isNotNull);
      final queue = MetadataQueue(library.db);
      expect(library.metadata.association(wrong), isNull);
      expect(queue.item(wrong)!['state'], 'queued');
      expect(library.metadata.association(kept)!.id, '2');
      expect(library.metadata.confirmed(kept), isTrue);
      expect(queue.item(kept)!['state'], 'completed');
      // Nothing changed since: nothing is queued again.
      library.db.execute("UPDATE metadata_queue SET state='completed'");
      await library.scan(scope, manager);
      expect(queue.item(wrong)!['state'], 'completed');
    });
  });

  test('a rename in the cloud updates the title and keeps progress', () async {
    await withDrive((drive, library, manager) async {
      drive.files
        ..['m1'] = ('Wrong Film (2001).mkv', 'top', false)
        ..['m2'] = ('Other Film (2002).mkv', 'top', false)
        ..['m3'] = ('Plain (2003).mkv', 'top', false);
      final scope = library.addFileSource('g');
      await library.scan(scope, manager);
      final resource = row(library, 'm1')['id'] as String;
      final media = mediaOf(library, 'm1'), kept = mediaOf(library, 'm2');
      match(library, media, '1');
      match(library, kept, '2', confirmed: true);
      library.saveProgress(
        resource,
        library.beginSession(resource),
        const Duration(minutes: 5),
        const Duration(hours: 1),
      );
      drive.files
        ..['m1'] = ('Arrival (2016).mkv', 'top', false)
        ..['m2'] = ('Renamed (2005).mkv', 'top', false)
        ..['m3'] = ('Plain (2003) 1080p.mkv', 'top', false);
      // Listings are remembered for a moment; a new manager asks again.
      await manager.save(manager.configs.single, tokens().encode());
      await library.scan(scope, manager);
      expect(row(library, 'm1')['name'], 'Arrival (2016).mkv');
      expect(row(library, 'm1')['id'], resource);
      expect(mediaOf(library, 'm1'), media);
      expect(library.metadata.association(media), isNull);
      expect(library.mediaTitle(media), 'Arrival (2016).mkv');
      expect(library.progressOf(resource)!.position.inMinutes, 5);
      expect(library.metadata.association(kept)!.id, '2');
      expect(library.mediaTitle(kept), 'Match 2');
      expect(
        library.mediaTitle(mediaOf(library, 'm3')),
        'Plain (2003) 1080p.mkv',
      );
    });
  });

  test('files below a folder that cannot be read stay available', () async {
    await withDrive((drive, library, manager) async {
      final scope = library.addFileSource('g');
      await library.scan(scope, manager);
      expect(available(library), ['e1', 'e2', 'x1']);
      drive.denied.add('s1');
      await manager.save(manager.configs.single, tokens().encode());
      await library.scan(scope, manager);
      expect(available(library), ['e1', 'e2', 'x1']);
    });
    final library = LibraryService(sqlite3.openInMemory());
    final sources = PathSources();
    sources.tree
      ..['/share'] = [dir('/share/A'), dir('/share/AB'), file('/share/x.mkv')]
      ..['/share/A'] = [dir('/share/A/B')]
      ..['/share/A/B'] = [file('/share/A/B/1.mkv')]
      ..['/share/AB'] = [file('/share/AB/2.mkv')];
    final scope = library.addFileSource('s', root: '/share');
    await library.scan(scope, sources);
    expect(available(library), hasLength(3));
    sources.tree
      ..['/share'] = [dir('/share/A'), dir('/share/AB')]
      ..['/share/A'] = null
      ..['/share/AB'] = [];
    await library.scan(scope, sources);
    // What was looked at and is gone is gone; the closed folder is unknown.
    expect(available(library), ['/share/A/B/1.mkv']);
    library.close();
  });

  test('a folder that wants another account is skipped', () async {
    final library = LibraryService(sqlite3.openInMemory());
    final sources = PathSources();
    sources.tree
      ..['/share'] = [dir('/share/A'), dir('/share/B')]
      ..['/share/A'] = [file('/share/A/1.mkv')]
      ..['/share/B'] = [file('/share/B/2.mkv')];
    sources.otherAccount.add('/share/A');
    final scope = library.addFileSource('s', root: '/share');
    await library.scan(scope, sources);
    expect(available(library), ['/share/B/2.mkv']);

    // A sign-in that has ended still stops the scan and is reported.
    sources.signsOut = true;
    await expectLater(
      library.scan(scope, sources),
      throwsA(
        isA<PluginException>().having((e) => e.code, 'code', 'authRequired'),
      ),
    );
    expect(available(library), ['/share/B/2.mkv']);
    library.close();
  });

  /// Registers [ids] the way a scan of an earlier version did.
  void addLoose(LibraryService library, String scope, List<String> ids) =>
      library.transaction(() {
        for (final id in ids) {
          final media = library.register(file(id));
          library.repository
            ..observeResource(scope, row(library, id)['id'] as String, 'old')
            ..observeMedia(scope, media)
            ..observeMembership(media, 1);
        }
      });
  void watch(LibraryService library, String id, {bool completed = false}) {
    final resource = row(library, id)['id'] as String;
    library.saveProgress(
      resource,
      library.beginSession(resource),
      Duration(minutes: completed ? 60 : 5),
      const Duration(hours: 1),
      completed: completed,
    );
  }

  const mb = 1024 * 1024, gb = 1024 * mb;

  test('a Blu-ray film on a share is named after its folder', () async {
    final library = LibraryService(sqlite3.openInMemory());
    final sources = PathSources()..pageSize = 10;
    const bd = '/share/Arrival (2016)/BDMV', stream = '$bd/STREAM';
    sources.tree
      ..['/share'] = [dir('/share/Arrival (2016)')]
      ..['/share/Arrival (2016)'] = [dir(bd)]
      ..[bd] = [dir(stream), dir('$bd/BACKUP')]
      ..['$bd/BACKUP'] = [file('$bd/BACKUP/x.m2ts')]
      ..[stream] = [
        for (var i = 0; i < 25; i++)
          file('$stream/${'$i'.padLeft(5, '0')}.m2ts', switch (i) {
            21 => 30 * gb,
            // A long documentary is no scrap.
            4 => 3 * gb,
            _ => 40 * mb,
          }),
      ];
    final scope = library.addFileSource('s', root: '/share');
    // Found by an earlier version as loose files, one of them watched.
    addLoose(library, scope, ['$stream/00003.m2ts', '$stream/00021.m2ts']);
    final media = mediaOf(library, '$stream/00021.m2ts');
    watch(library, '$stream/00021.m2ts');
    watch(library, '$stream/00003.m2ts');
    await library.scan(scope, sources);
    expect(available(library), ['$stream/00004.m2ts', '$stream/00021.m2ts']);
    expect(
      library.query().map((r) => r['title']),
      unorderedEquals(['Arrival (2016).m2ts', 'Arrival (2016) - 2.m2ts']),
    );
    expect(mediaOf(library, '$stream/00021.m2ts'), media);
    // Progress stays, also that of a scrap, in case it returns.
    for (final id in ['00021', '00003']) {
      final resource = row(library, '$stream/$id.m2ts')['id'] as String;
      expect(library.progressOf(resource)!.position.inMinutes, 5);
    }
    final service = MetadataService(library, sources);
    final evidence = service.evidence(media);
    expect((evidence.title, evidence.year), ('Arrival', 2016));
    await service.dispose();
    library.close();
  });

  test('all episodes of a Blu-ray stay and keep their progress', () async {
    final library = LibraryService(sqlite3.openInMemory());
    final sources = PathSources();
    const disc = '/share/Friends S01 Disc 1', stream = '$disc/BDMV/STREAM';
    sources.tree
      ..['/share'] = [dir(disc)]
      ..[disc] = [dir('$disc/BDMV')]
      ..['$disc/BDMV'] = [dir(stream)]
      ..[stream] = [
        file('$stream/00001.m2ts', 30 * mb),
        file('$stream/00002.m2ts', 5 * gb),
        file('$stream/00003.m2ts', 9 * gb),
        file('$stream/00004.m2ts', 5 * gb),
        const SourceEntry(
          ResourceRef('s', '$stream/00005.m2ts'),
          '00005.m2ts',
          isFolder: false,
        ),
      ];
    final scope = library.addFileSource('s', root: '/share');
    addLoose(library, scope, [
      for (var i = 1; i <= 4; i++) '$stream/0000$i.m2ts',
    ]);
    watch(library, '$stream/00004.m2ts');
    await library.scan(scope, sources);
    // Only the logo is gone; a file of unknown size is not judged.
    expect(available(library), [
      for (var i = 2; i <= 5; i++) '$stream/0000$i.m2ts',
    ]);
    expect(
      [
        for (var i = 2; i <= 5; i++)
          row(library, '$stream/0000$i.m2ts')['name'],
      ],
      [for (var i = 1; i <= 4; i++) 'Friends S01 Disc 1 - $i.m2ts'],
    );
    final watched = row(library, '$stream/00004.m2ts')['id'] as String;
    expect(library.progressOf(watched)!.position.inMinutes, 5);
    library.close();
  });

  test('the files of a DVD title are parts of one film', () async {
    final library = LibraryService(sqlite3.openInMemory());
    final sources = PathSources();
    const dvd = '/share/Heat (1995)/VIDEO_TS';
    sources.tree
      ..['/share'] = [dir('/share/Heat (1995)')]
      ..['/share/Heat (1995)'] = [dir(dvd)]
      ..[dvd] = [
        file('$dvd/VIDEO_TS.VOB', 5 * mb),
        file('$dvd/VTS_01_1.VOB', 30 * mb),
        file('$dvd/VTS_02_0.VOB', 600 * mb),
        file('$dvd/VTS_02_3.VOB', 100 * mb),
        file('$dvd/VTS_02_2.VOB', gb),
        file('$dvd/VTS_02_1.VOB', gb),
      ];
    const parts = [
      '$dvd/VTS_02_1.VOB',
      '$dvd/VTS_02_2.VOB',
      '$dvd/VTS_02_3.VOB',
    ];
    final scope = library.addFileSource('s', root: '/share');
    addLoose(library, scope, [...parts, '$dvd/VTS_01_1.VOB']);
    watch(library, parts[1]);
    await library.scan(scope, sources);
    expect(available(library), parts);
    // One card, whose page offers the parts in order.
    final poster = (await library.queryAsync(topLevel: true)).single;
    expect(poster['title'], 'Heat (1995).VOB');
    final detail = MediaDetailController(service: library, media: poster);
    expect(detail.movieParts.map((p) => p.episode ?? 1), [1, 2, 3]);
    expect(detail.extras, isEmpty);
    expect([
      for (final part in detail.movieParts)
        library.versionList(part.id).single.ref.id,
    ], parts);
    // The second part was half watched: go on there, then to the third.
    expect(detail.summary().target, mediaOf(library, parts[1]));
    final resume = (await library.continueWatchingAsync()).single;
    expect(resume['id'], poster['id']);
    final queue = EpisodeQueue.load(
      library,
      const ResourceRef('s', '$dvd/VTS_02_1.VOB'),
    );
    expect(queue.movieParts, isTrue);
    expect(queue.next?.ref.id, parts[1]);
    expect(
      EpisodeQueue.load(library, ResourceRef('s', parts[1])).next?.ref.id,
      parts[2],
    );
    watch(library, parts[0], completed: true);
    expect(library.isWatched(poster['id'] as String), isFalse);
    // A second scan changes nothing.
    await library.scan(scope, sources);
    expect(available(library), parts);
    expect(await library.queryAsync(topLevel: true), hasLength(1));
    detail.dispose();
    library.close();
  });

  test('a disc in a cloud drive is named after its folder', () async {
    await withDrive((drive, library, manager) async {
      drive.files
        ..clear()
        ..addAll({
          'top': ('My Drive', '', true),
          'film': ('Arrival (2016)', 'top', true),
          'bd': ('BDMV', 'film', true),
          'streams': ('STREAM', 'bd', true),
          'menu': ('00001.m2ts', 'streams', false),
          'main': ('00800.m2ts', 'streams', false),
          'heat': ('Heat (1995)', 'top', true),
          'dvd': ('VIDEO_TS', 'heat', true),
          'top menu': ('VIDEO_TS.VOB', 'dvd', false),
          'part 2': ('VTS_01_2.VOB', 'dvd', false),
          'part 1': ('VTS_01_1.VOB', 'dvd', false),
        });
      drive.sizes.addAll({'main': 30 * gb, 'menu': 40 * mb});
      await library.scan(library.addFileSource('g'), manager);
      expect(available(library), ['main', 'part 1', 'part 2']);
      expect(
        row(library, 'main'),
        containsPair('path', 'Arrival (2016)/Arrival (2016).m2ts'),
      );
      expect(
        (await library.queryAsync(topLevel: true)).map((r) => r['title']),
        unorderedEquals(['Arrival (2016).m2ts', 'Heat (1995).VOB']),
      );
    });
  });

  test('camera clips in a BDMV folder are not a film', () async {
    final library = LibraryService(sqlite3.openInMemory());
    final sources = PathSources();
    sources.tree
      ..[''] = [dir('/BDMV')]
      ..['/BDMV'] = [dir('/BDMV/STREAM')]
      ..['/BDMV/STREAM'] = [
        file('/BDMV/STREAM/00001.MTS'),
        file('/BDMV/STREAM/00002.MTS'),
      ];
    await library.scan(library.addFileSource('s'), sources);
    expect(available(library), hasLength(2));
    library.close();
  });

  const tree =
      'content://com.android.externalstorage.documents/tree/primary%3AVideo';
  String doc(String path) =>
      '$tree/document/${Uri.encodeComponent('primary:Video$path')}';

  test('an Android folder is identified by its folder names', () async {
    final library = LibraryService(sqlite3.openInMemory());
    final sources = PathSources(kind: SourceKind.local, address: tree);
    final show = doc('/Breaking Bad'), season = doc('/Breaking Bad/Season 1');
    final episode = doc('/Breaking Bad/Season 1/S01E01.mkv');
    sources.tree
      ..[''] = [dir(show, 'Breaking Bad')]
      ..[show] = [dir(season, 'Season 1')]
      ..[season] = [
        SourceEntry(ResourceRef('s', episode), 'S01E01.mkv', isFolder: false),
      ];
    await library.scan(library.addFileSource('s'), sources);
    expect(
      row(library, episode)['path'],
      'Video/Breaking Bad/Season 1/S01E01.mkv',
    );
    final service = MetadataService(library, sources);
    expect(service.evidence(mediaOf(library, episode)).title, 'Breaking Bad');
    await service.dispose();
    library.close();
  });

  test('a disc in an Android folder is named after its folder', () async {
    final library = LibraryService(sqlite3.openInMemory());
    final sources = PathSources(kind: SourceKind.local, address: tree);
    const film = '/Arrival (2016)', stream = '$film/BDMV/STREAM';
    SourceEntry clip(String name, int size) => SourceEntry(
      ResourceRef('s', doc('$stream/$name')),
      name,
      isFolder: false,
      size: size,
    );
    sources.tree
      ..[''] = [dir(doc(film), 'Arrival (2016)')]
      ..[doc(film)] = [dir(doc('$film/BDMV'), 'BDMV')]
      ..[doc('$film/BDMV')] = [dir(doc(stream), 'STREAM')]
      ..[doc(stream)] = [
        clip('00001.m2ts', 40 * mb),
        clip('00800.m2ts', 30 * gb),
      ];
    await library.scan(library.addFileSource('s'), sources);
    expect(available(library), [doc('$stream/00800.m2ts')]);
    expect(library.query().single['title'], 'Arrival (2016).m2ts');
    library.close();
  });

  test('scopes overlap by Android path and by known cloud ancestors', () {
    final anime = doc('/Anime');
    expect(compareScopeRoots(anime, tree), ScopeOverlapKind.coveredByExisting);
    expect(compareScopeRoots(tree, anime), ScopeOverlapKind.coversExisting);
    expect(compareScopeRoots(doc(''), tree), ScopeOverlapKind.exact);
    expect(compareScopeRoots(doc('/Anime2'), anime), isNull);
    expect(compareScopeRoots('s1', 'show'), isNull);
    expect(
      compareScopeRoots('s1', 'show', candidateAncestors: ['show', 's1']),
      ScopeOverlapKind.coveredByExisting,
    );
    expect(
      compareScopeRoots('show', 's1', existingAncestors: ['show', 's1']),
      ScopeOverlapKind.coversExisting,
    );
  });

  test('the folder of a Windows path', () {
    expect(windowsParentPath(r'C:\Films\a\b.mkv'), r'C:\Films\a');
    expect(windowsParentPath(r'C:\b.mkv'), r'C:\');
    expect(windowsParentPath(r'C:\'), isNull);
    expect(windowsParentPath(r'\\nas\share\a\b.mkv'), r'\\nas\share\a');
    expect(windowsParentPath(r'\\nas\share\b.mkv'), r'\\nas\share\');
    expect(windowsParentPath('/Films/a.mkv'), isNull);
  });

  test('the folder of an Android file comes from the source', () async {
    final service = SourceConfigurationService(sqlite3.openInMemory());
    final manager = SourceManager(configuration: service);
    await manager.save(
      const SourceConfig(
        id: 's',
        kind: SourceKind.local,
        name: 'S',
        address: tree,
      ),
      '',
    );
    expect(
      (await manager.parent(ResourceRef('s', doc('/Anime/a.mkv'))))?.id,
      doc('/Anime'),
    );
    expect((await manager.parent(ResourceRef('s', doc('/a.mkv'))))?.id, tree);
    await manager.dispose();
    service.close();
  });

  test('an existing library file gains the new columns', () {
    final db = sqlite3.openInMemory();
    LibraryDatabase.initialize(db);
    db
      ..execute('ALTER TABLE resources DROP COLUMN path')
      ..execute('ALTER TABLE scan_queue DROP COLUMN path')
      ..execute('ALTER TABLE scan_queue DROP COLUMN skipped')
      ..execute("INSERT INTO media VALUES ('m','T')")
      ..execute(
        "INSERT INTO resources(id,media_id,source,item,name) VALUES ('r','m','s','i','n')",
      );
    LibraryDatabase.initialize(db);
    expect(db.select('SELECT path FROM resources').single['path'], isNull);
    expect(db.select('SELECT path,skipped FROM scan_queue'), isEmpty);
    db.close();
  });
}
