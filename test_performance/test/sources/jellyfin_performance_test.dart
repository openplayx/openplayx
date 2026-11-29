import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';

void main() {
  late HttpServer server;
  late JellyfinPlugin plugin;
  final context = CallContext.forInstance('jf');
  final calls = <Uri>[];
  Map<String, dynamic> item(int i) => {
    'Id': 'm$i',
    'Name': 'Movie $i',
    'Type': 'Movie',
    'MediaType': 'Video',
    'Overview': List.filled(300, 'x').join(),
    'MediaSourceCount': i == 42 ? 2 : 1,
    'MediaSources': [
      {'Id': 'v$i'},
      if (i == 42) {'Id': 'alternate'},
    ],
    'ImageTags': {'Primary': 'tag$i'},
  };
  setUp(() async {
    calls.clear();
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final config = SourceConfig(
      id: 'jf',
      kind: SourceKind.jellyfin,
      name: '',
      address: 'http://127.0.0.1:${server.port}',
      userId: 'u',
    );
    plugin = JellyfinPlugin(config, SourceHttp(config, 'test-token'));
    server.listen((request) async {
      expect(request.headers.value('authorization'), contains('test-token'));
      calls.add(request.uri);
      final q = request.uri.queryParameters;
      if (request.uri.path.contains('/Images/')) {
        request.response.headers.contentType = ContentType('image', 'jpeg');
        request.response.add([255, 216, 255]);
      } else if (request.uri.path.endsWith('/Items')) {
        final offset = int.parse(q['StartIndex']!),
            limit = int.parse(q['Limit']!);
        request.response.write(
          jsonEncode({
            'Items': [
              for (var i = offset; i < 100000 && i < offset + limit; i++)
                {...item(i)}..remove('MediaSources'),
            ],
            'TotalRecordCount': 0,
          }),
        );
      } else {
        await Future<void>.delayed(const Duration(milliseconds: 5));
        request.response.write(
          jsonEncode(
            item(int.parse(request.uri.path.split('/').last.substring(1))),
          ),
        );
      }
      await request.response.close();
    });
  });
  tearDown(() async {
    await plugin.dispose();
    await server.close(force: true);
  });
  MetadataRequest details(int i) => MetadataRequest(
    action: MetadataAction.details,
    kind: MediaKind.movie,
    ref: MetadataRef('server:jf', MediaKind.movie, 'm$i'),
  );

  test('100k Jellyfin items page completely without count queries or duplicates', () async {
    final timer = Stopwatch()..start();
    var offset = 0, pages = 0;
    final ids = <String>{};
    while (true) {
      final page = await plugin.browse(
        BrowseRequest(offset: offset, limit: 200),
        context,
      );
      pages++;
      expect(page.entries, hasLength(200));
      for (final entry in page.entries) {
        expect(ids.add(entry.ref.id), isTrue);
      }
      if (page.nextOffset == null) break;
      expect(page.nextOffset, offset + 200);
      offset = page.nextOffset!;
    }
    expect(ids, hasLength(100000));
    expect(pages, 500);
    expect(
      calls.every(
        (u) => u.queryParameters['EnableTotalRecordCount'] == 'false',
      ),
      isTrue,
    );
    expect(
      calls.every((u) => u.queryParameters['EnableUserData'] == 'false'),
      isTrue,
    );
    expect(calls.every((u) => u.queryParameters['Limit'] == '201'), isTrue);
    expect(
      calls.every(
        (u) =>
            !u.queryParameters['Fields']!.split(',').contains('MediaSources'),
      ),
      isTrue,
    );
    final before = calls.length;
    await plugin.lookup(details(99999), context);
    expect(calls, hasLength(before));
    await plugin.lookup(
      details(0),
      context,
    ); // Evicted from bounded metadata cache.
    expect(calls, hasLength(before + 1));
    // ignore: avoid_print
    print(
      'Jellyfin synthetic 100k: pages=$pages elapsed_ms=${timer.elapsedMilliseconds}',
    );
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('simultaneous pages/details share requests; refreshing fetches current data', () async {
    await Future.wait(
      List.generate(
        8,
        (_) => plugin.browse(const BrowseRequest(limit: 60), context),
      ),
    );
    expect(calls, hasLength(1));
    await plugin.lookup(details(0), context);
    expect(calls, hasLength(1));
    await Future.wait(
      List.generate(8, (_) => plugin.lookup(details(9000), context)),
    );
    expect(calls, hasLength(2));
    await plugin.browse(const BrowseRequest(limit: 60), context);
    expect(calls, hasLength(3));
    final page = await plugin.browse(const BrowseRequest(limit: 60), context);
    expect(
      page.entries.firstWhere((e) => e.ref.id == 'versions:m42').isFolder,
      isTrue,
    );
    final versions = await plugin.browse(
      const BrowseRequest(node: ResourceRef('jf', 'versions:m42')),
      context,
    );
    expect(
      versions.entries.map((e) => e.ref.id),
      unorderedEquals(['version:m42:v42', 'version:m42:alternate']),
    );
  });

  test(
    'server artwork requests a bounded display size with authentication',
    () async {
      await plugin.readAttachment(
        const ResourceRef('jf', 'artwork:poster:m1'),
        context,
        maxBytes: 1000,
      );
      expect(calls.single.queryParameters, {
        'MaxWidth': '780',
        'Quality': '85',
      });
      await plugin.readAttachment(
        const ResourceRef('jf', 'artwork:backdrop:m1'),
        context,
        maxBytes: 1000,
      );
      expect(calls.last.queryParameters['MaxWidth'], '1920');
    },
  );
}
