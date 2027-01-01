import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/file_source.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/dlna_source.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:sqlite3/sqlite3.dart';

final _film = Uint8List.fromList(List.generate(200 * 1024, (i) => i % 251));

/// A media server; every item is `/film.mkv`.
class _Dlna {
  _Dlna(this._server) {
    _server.listen((request) async {
      try {
        await _serve(request);
        await request.response.close();
      } catch (_) {}
    });
  }
  final HttpServer _server;
  String get base => 'http://127.0.0.1:${_server.port}';

  /// Children of a folder: (id, refID, title); without a title, a folder
  /// named by its id after the last colon.
  Map<String, List<(String, String?, String?)>> folders = {};

  /// Sizes by item ID, other than that of the film.
  final sizes = <String, int>{};
  bool totals = true, ignoresStart = false;

  /// The total is what is left from the starting index.
  bool countsDown = false;
  int browses = 0;

  int headStatus = 200;
  bool ranges = true;

  /// The next answer with media ends after half of it.
  bool breaks = false;

  /// Ignores ranges and sends for ever; completes when the App hangs up.
  Completer<void>? endless;

  Future<void> _serve(HttpRequest request) async {
    // ignore: close_sinks — the server closes every response.
    final response = request.response;
    if (request.uri.path == '/film.mkv') return _media(request);
    if (request.uri.path == '/desc.xml') {
      response.write('''
<root xmlns="urn:schemas-upnp-org:device-1-0"><device><serviceList><service>
<serviceType>urn:schemas-upnp-org:service:ContentDirectory:1</serviceType>
<controlURL>/ctl</controlURL></service></serviceList></device></root>''');
      return;
    }
    browses++;
    final body = await utf8.decoder.bind(request).join();
    String field(String name) =>
        RegExp('<$name>(.*?)</$name>').firstMatch(body)![1]!;
    final folder = field('ObjectID');
    final all = body.contains('BrowseMetadata')
        ? [(folder, null, 'Film')]
        : folders[folder]!;
    final from = ignoresStart ? 0 : int.parse(field('StartingIndex'));
    final count = int.parse(field('RequestedCount'));
    final page = all.skip(from).take(count == 0 ? all.length : count).toList();
    final didl = [
      for (final (id, ref, title) in page)
        title == null
            ? '<container id="$id">'
                  '<dc:title>${id.split(':').last}</dc:title></container>'
            : '<item id="$id"${ref == null ? '' : ' refID="$ref"'}>'
                  '<dc:title>$title</dc:title>'
                  '<res protocolInfo="http-get:*:video/x-matroska:*" '
                  'size="${sizes[id] ?? _film.length}">$base/film.mkv</res></item>',
    ].join();
    final result = const HtmlEscape().convert(
      '<DIDL-Lite xmlns:dc="http://purl.org/dc/elements/1.1/">$didl</DIDL-Lite>',
    );
    response.write('''
<s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/"><s:Body>
<u:BrowseResponse xmlns:u="urn:schemas-upnp-org:service:ContentDirectory:1">
<Result>$result</Result><NumberReturned>${page.length}</NumberReturned>
${totals ? '<TotalMatches>${all.length - (countsDown ? from : 0)}</TotalMatches>' : ''}
</u:BrowseResponse></s:Body></s:Envelope>''');
  }

  Future<void> _media(HttpRequest request) async {
    // ignore: close_sinks — the server closes every response.
    final response = request.response;
    if (request.method == 'HEAD') {
      response.statusCode = headStatus;
      if (headStatus == 200) {
        response.contentLength = _film.length;
        if (ranges) response.headers.set('accept-ranges', 'bytes');
      }
      return;
    }
    if (endless case final left?) {
      response.bufferOutput = false;
      await response
          .addStream(
            Stream.periodic(
              const Duration(milliseconds: 5),
              (_) => Uint8List(65536),
            ),
          )
          .whenComplete(left.complete);
      return;
    }
    final range = request.headers.value('range');
    var start = 0, end = _film.length - 1;
    if (ranges && range != null) {
      final parts = range.substring(6).split('-');
      start = int.parse(parts[0]);
      if (parts[1].isNotEmpty) end = int.parse(parts[1]);
      response.statusCode = HttpStatus.partialContent;
      response.headers.set(
        'content-range',
        'bytes $start-$end/${_film.length}',
      );
    }
    response.contentLength = end - start + 1;
    if (breaks && end > start) {
      breaks = false;
      end = (start + end) ~/ 2;
    }
    response.add(Uint8List.sublistView(_film, start, end + 1));
  }
}

class _Sources extends SourceManager {
  _Sources(this.config, this.plugin);
  final SourceConfig config;
  final DlnaPlugin plugin;

  /// Folders that may not be opened.
  final denied = <String>{};
  int? pageSize;

  /// Pages until the connection fails once.
  int? pagesLeft;
  var pages = 0;
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  List<SourceConfig> get configs => [config];
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    if (pagesLeft case final left?) {
      pagesLeft = left == 0 ? null : left - 1;
      if (left == 0) throw const PluginException('networkUnavailable', 'gone');
    }
    if (denied.contains(request.node?.id)) {
      throw const PluginException('permissionDenied', 'denied');
    }
    pages++;
    return plugin.browse(
      BrowseRequest(
        node: request.node,
        offset: request.offset,
        limit: pageSize ?? request.limit,
        forLibraryScan: request.forLibraryScan,
      ),
      CallContext.forInstance(id),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Dlna server;
  late SourceConfig config;
  late DlnaPlugin plugin;
  final context = CallContext.forInstance('tv');

  setUp(() async {
    HttpOverrides.global = null; // The binding refuses all requests.
    final http = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => http.close(force: true));
    server = _Dlna(http);
    config = SourceConfig(
      id: 'tv',
      kind: SourceKind.dlna,
      name: '',
      address: '${server.base}/desc.xml',
    );
    plugin = DlnaPlugin(
      config,
      cachePool: VideoCachePool(
        directory: () async => fail('The cache is off'),
        limitBytes: 0,
      ),
    );
    addTearDown(plugin.dispose);
  });

  Future<List<String>> listAll() async {
    final ids = <String>[];
    int? offset = 0;
    while (offset != null) {
      final page = await plugin.browse(
        BrowseRequest(offset: offset, limit: 2),
        context,
      );
      ids.addAll(page.entries.map((e) => e.ref.id));
      offset = page.nextOffset;
      if (ids.length > 50) fail('Endless listing');
    }
    return ids;
  }

  test('a folder without a total is listed to its end', () async {
    server
      ..totals = false
      ..folders = {
        '0': [for (var i = 0; i < 5; i++) ('$i', null, 'Film $i')],
      };
    expect(await listAll(), ['i:0', 'i:1', 'i:2', 'i:3', 'i:4']);
  });

  test('a total that counts down does not end the listing early', () async {
    server
      ..countsDown = true
      ..folders = {
        '0': [for (var i = 0; i < 7; i++) ('$i', null, 'Film $i')],
      };
    expect(await listAll(), [for (var i = 0; i < 7; i++) 'i:$i']);
    expect(server.browses, 4);
  });

  test('a server that repeats its first page does not loop', () async {
    server
      ..totals = false
      ..ignoresStart = true
      ..folders = {
        '0': [('0', null, 'A'), ('1', null, 'B')],
      };
    expect(await listAll(), ['i:0', 'i:1']);
    expect(server.browses, 2);
  });

  Future<List<int>> play({String? range}) async {
    final stream = await plugin.resolve(
      const ResolveRequest(ResourceRef('tv', 'i:film')),
      context,
    );
    addTearDown(stream.release);
    expect(stream.uri.toString(), isNot(startsWith(server.base)));
    final player = HttpClient();
    addTearDown(() => player.close(force: true));
    final request = await player.getUrl(stream.uri);
    if (range != null) request.headers.set('range', range);
    final response = await request.close();
    if (range != null) expect(response.statusCode, 206);
    return response.expand((c) => c).toList();
  }

  for (final head in [200, 405]) {
    test('plays through the gateway without cache (HEAD $head)', () async {
      server.headStatus = head;
      expect(await play(range: 'bytes=1000-1999'), _film.sublist(1000, 2000));
    });
  }

  test('a server that refuses HEAD is asked for one byte', () async {
    server
      ..headStatus = 405
      ..breaks = true;
    // Knowing length and ranges, a broken transfer goes on where it ended.
    expect(await play(range: 'bytes=0-'), _film);
  });

  test('a server that ignores the range is hung up on', () async {
    final left = Completer<void>();
    server
      ..headStatus = 405
      ..endless = left;
    const patience = Duration(seconds: 1);
    final stream = await plugin
        .resolve(const ResolveRequest(ResourceRef('tv', 'i:film')), context)
        .timeout(patience);
    addTearDown(stream.release);
    await left.future.timeout(patience);
  });

  test('a server without ranges plays from the start', () async {
    server.ranges = false;
    expect(await play(), _film);
  });

  /// Discs as MiniDLNA lists them: no extensions, and every file also in
  /// views below the folder [views]. Folders are read in the order of names.
  void serveDiscs({String views = 'video'}) {
    const mb = 1024 * 1024;
    final discs = {
      'Arrival (2016):BDMV:STREAM': {
        '00000': 2 * mb,
        '00001': 40 * mb,
        '00800': 30720 * mb,
      },
      'Heat (1995):VIDEO_TS': {
        'VIDEO_TS': 5 * mb,
        'VTS_01_1': 30 * mb,
        'VTS_02_0': 600 * mb,
        'VTS_02_1': 1024 * mb,
        'VTS_02_2': 100 * mb,
      },
      // The clips of a camera are no disc.
      'AVCHD:BDMV:STREAM': {'00000': mb, '00001': 900 * mb},
      // Nor are these, and no folder but a view lists the last one.
      'Clips': {'00007': mb},
    };
    final folders = <String, List<(String, String?, String?)>>{
      '0': [(views, null, null), ('files', null, null)],
      views: [('$views:all', null, null), ('$views:tree', null, null)],
      '$views:all': [('$views:all:x', 'lost', '00009')],
    };
    void folder(String parent, String id) {
      final list = folders[parent] ??= [];
      if (!list.any((e) => e.$1 == id)) list.add((id, null, null));
    }

    var n = 0;
    for (final MapEntry(key: path, value: clips) in discs.entries) {
      for (final root in ['files', '$views:tree']) {
        var at = root;
        for (final name in path.split(':')) {
          folder(at, '$at:$name');
          at = '$at:$name';
        }
        for (final MapEntry(key: name, value: size) in clips.entries) {
          final original = 'files:$path:$name';
          final view = root != 'files';
          (folders[at] ??= []).add(('$at:$name', view ? original : null, name));
          server.sizes['$at:$name'] = size;
          if (!view) continue;
          folders['$views:all']!.add(('$views:all:${n++}', original, name));
        }
      }
    }
    server.folders = folders;
  }

  test('a disc enters as its titles, whatever the views list', () async {
    serveDiscs();
    Future<(List<String>, List<String>)> scan(String root) async {
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      addTearDown(library.close);
      final sources = _Sources(config, plugin);
      addTearDown(sources.dispose);
      // From an earlier version: a view of a menu, and one of the film.
      for (final (id, name) in [
        ('video:tree:Heat (1995):VIDEO_TS:VTS_02_0', 'VTS_02_0'),
        ('files:Arrival (2016):BDMV:STREAM:00001', '00001'),
      ]) {
        library.register(
          SourceEntry(ResourceRef('tv', 'i:$id'), name, isFolder: false),
        );
      }
      final scope = await library.addFileSourceAsync('tv', root: root);
      late List<String> files, cards;
      for (var i = 0; i < 2; i++) {
        await library.scan(scope, sources);
        files = [
          for (final r in library.db.select(
            'SELECT r.name FROM evidence e JOIN resources r '
            'ON r.id=e.resource_id WHERE e.available=1 ORDER BY r.name',
          ))
            r['name'] as String,
        ];
        cards = [
          for (final r in await library.queryAsync(topLevel: true))
            r['title'] as String,
        ]..sort();
      }
      return (files, cards);
    }

    const films = ['Arrival (2016)', 'Heat (1995)'];
    const clips = ['00000', '00001', '00007'];
    final (files, cards) = await scan('c:0');
    expect(files, [...clips, '00009', ...films, 'Heat (1995) part 2']);
    expect(cards, [...clips, '00009', ...films]);
    // Without the folders themselves, a view that shows them does as well.
    final (_, viewed) = await scan('c:video:tree');
    expect(viewed, [...clips, ...films]);
  });

  /// What a scan leaves in the library.
  Future<List<String>> shelf(LibraryService library) async => [
    for (final r in library.db.select(
      'SELECT r.item,r.name,r.path,s.parent_key FROM evidence e '
      'JOIN resources r ON r.id=e.resource_id '
      'LEFT JOIN source_media s ON s.media_id=r.media_id '
      'WHERE e.available=1 ORDER BY r.item,s.parent_key',
    ))
      r.values.join(' | '),
    for (final title in [
      for (final r in await library.queryAsync(topLevel: true))
        r['title'] as String,
    ]..sort())
      'card $title',
  ];

  for (final (order, views) in [
    ('views first', 'all'),
    ('folders first', 'video'),
  ]) {
    for (final root in ['c:0', 'c:$views']) {
      test(
        'an interrupted scan ends like a whole one ($order, $root)',
        () async {
          serveDiscs(views: views);
          Future<(LibraryService, _Sources, String)> open() async {
            final library = LibraryService(
              sqlite3.openInMemory(),
              startSync: false,
            );
            addTearDown(library.close);
            final sources = _Sources(config, plugin)..pageSize = 3;
            addTearDown(sources.dispose);
            final scope = await library.addFileSourceAsync('tv', root: root);
            return (library, sources, scope);
          }

          final (library, sources, scope) = await open();
          await library.scan(scope, sources);
          final whole = await shelf(library), pages = sources.pages;
          expect(whole, contains('card Arrival (2016)'));
          expect(pages, greaterThan(10));

          // Lost once, after any number of pages.
          for (var after = 0; after < pages; after++) {
            final (library, sources, scope) = await open();
            sources.pagesLeft = after;
            await expectLater(library.scan(scope, sources), throwsA(anything));
            await library.scan(scope, sources);
            expect(await shelf(library), whole, reason: 'lost after $after');
            // What was read stays read, but for the pages of one disc folder.
            expect(sources.pages, lessThan(pages + 3));
            expect(library.db.select('SELECT * FROM scan_notes'), isEmpty);
          }
          // Lost again and again.
          final (again, flaky, all) = await open();
          for (var tries = 0; ; tries++) {
            expect(tries, lessThan(pages));
            flaky.pagesLeft = 4;
            try {
              await again.scan(all, flaky);
              break;
            } on PluginException catch (error) {
              expect(error.code, 'networkUnavailable');
            }
          }
          expect(await shelf(again), whole);
        },
      );
    }
  }

  test('a scan an earlier version left unfinished starts again', () async {
    serveDiscs(views: 'all');
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    final sources = _Sources(config, plugin)..pagesLeft = 8;
    addTearDown(sources.dispose);
    final scope = await library.addFileSourceAsync('tv', root: 'c:0');
    await expectLater(library.scan(scope, sources), throwsA(anything));
    library.db.execute('DELETE FROM scan_notes');
    await library.scan(scope, sources);
    final resumed = await shelf(library);
    await library.scan(scope, sources);
    expect(resumed, await shelf(library));
    expect(resumed, contains('i:lost | 00009 | null | null'));
  });

  for (final views in ['all', 'video']) {
    test('a disc that cannot be read leaves no scraps ($views)', () async {
      serveDiscs(views: views);
      // Only "All Video" shows its files now.
      server.folders[views]!.removeWhere((e) => e.$1 == '$views:tree');
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      addTearDown(library.close);
      final sources = _Sources(config, plugin);
      addTearDown(sources.dispose);
      const disc = 'c:files:Arrival (2016):BDMV:STREAM';
      final scope = await library.addFileSourceAsync('tv', root: 'c:0');
      await library.scan(scope, sources);
      final before = await shelf(library);
      sources.denied.add(disc);
      await library.scan(scope, sources);
      expect(await shelf(library), before);

      final fresh = LibraryService(sqlite3.openInMemory(), startSync: false);
      addTearDown(fresh.close);
      final all = await fresh.addFileSourceAsync('tv', root: 'c:0');
      await fresh.scan(all, sources);
      final without = (await shelf(fresh)).join('\n');
      expect(without, isNot(contains('Arrival')));
      expect(without, contains('card Heat (1995)'));
      // It enters once it can be read.
      sources.denied.clear();
      await fresh.scan(all, sources);
      expect(await shelf(fresh), before);
    });
  }

  test('a file listed in several folders is kept once', () async {
    server.folders = {
      '0': [('all', null, null), ('files', null, null)],
      'all': [('all/1', 'files/1', 'Film'), ('all/2', 'files/2', 'Other')],
      'files': [('files/1', null, 'Film'), ('files/2', null, 'Other')],
    };
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    final sources = _Sources(config, plugin);
    addTearDown(sources.dispose);
    // From a version that kept every listing: its progress belongs to it.
    const old = ResourceRef('tv', 'i:all/2');
    final media = library.register(
      const SourceEntry(old, 'Other', isFolder: false),
    );
    final resource = library.resourceFor(old)!['id'];
    final root = await library.addFileSourceAsync('tv', root: 'c:0');
    Set<String> kept() => {
      for (final id in ['all/1', 'all/2', 'files/1', 'files/2'])
        if (library.resourceFor(ResourceRef('tv', 'i:$id')) != null) id,
    };
    for (var scan = 0; scan < 2; scan++) {
      await library.scan(root, sources);
      expect(kept(), {'all/2', 'files/1', 'files/2'});
      expect(library.resourceFor(old)!['id'], resource);
      expect(library.resources(media), isNotEmpty);
    }
  });

  test('an episode is identified by the folders of the server', () async {
    server.folders = {
      '0': [('Video', null, null), ('Folders', null, null)],
      'Video': [
        ('All Video', null, null),
        ('View', null, null),
        ('Recent', null, null),
      ],
      'All Video': [
        ('all/1', '64-1', 'S01E01'),
        ('all/2', '64-2', 'Making Of'),
      ],
      'Recent': [('new/1', '64-1', 'S01E01'), ('new/2', '64-2', 'Making Of')],
      'View': [('v:Breaking Bad', null, null)],
      'v:Breaking Bad': [('v:Season 1', null, null)],
      'v:Season 1': [('v/1', '64-1', 'S01E01'), ('v:Extras', null, null)],
      'v:Extras': [('v/2', '64-2', 'Making Of')],
      'Folders': [('Breaking Bad', null, null)],
      'Breaking Bad': [('Season 1', null, null)],
      'Season 1': [('64-1', null, 'S01E01'), ('Extras', null, null)],
      'Extras': [('64-2', null, 'Making Of')],
    };
    Future<void> check(
      String root,
      List<ScopeStep> trail,
      String path, {
      String? older,
    }) async {
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      final sources = _Sources(config, plugin);
      final service = MetadataService(library, sources);
      final episode = ResourceRef('tv', older ?? 'i:64-1');
      const clip = 'i:64-2';
      if (older != null) {
        library.register(SourceEntry(episode, 'S01E01', isFolder: false));
        library.db.execute("UPDATE metadata_queue SET state='unmatched'");
      }
      final scope = library.addFileSource('tv', root: root, rootTrail: trail);
      // The second scan changes nothing.
      for (var scan = 0; scan < 2; scan++) {
        await library.scan(scope, sources);
        final row = library.db.select('SELECT * FROM resources WHERE item=?', [
          episode.id,
        ]).single;
        expect(row['path'], path);
        final media = row['media_id'] as String;
        final evidence = service.evidence(media);
        expect([evidence.title, evidence.season], ['Breaking Bad', 1]);
        expect(
          library.db.select(
            'SELECT state FROM metadata_queue WHERE media_id=?',
            [media],
          ).single['state'],
          'queued',
        );
        final extra = library.resourceFor(const ResourceRef('tv', clip))!;
        expect(service.evidence(extra['media_id'] as String).extra, isTrue);
      }
      await service.dispose();
      await sources.dispose();
      library.close();
    }

    const below = 'Breaking Bad/Season 1/S01E01';
    await check('', const [], 'Folders/$below');
    await check('', const [], 'Folders/$below', older: 'i:64-1');
    await check('c:Season 1', const [
      (id: 'c:Folders', name: 'Folders'),
      (id: 'c:Breaking Bad', name: 'Breaking Bad'),
      (id: 'c:Season 1', name: 'Season 1'),
    ], 'Folders/$below');
    // Here every file refers to one outside the chosen folder.
    const video = [(id: 'c:Video', name: 'Video')];
    await check('c:Video', video, 'Video/View/$below');
    await check('c:Video', video, 'Video/View/$below', older: 'i:v/1');
  });
}
