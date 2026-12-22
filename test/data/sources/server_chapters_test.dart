import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late HttpServer server;
  late Map<String, Object?> item;
  late List<String> requests;

  setUp(() async {
    requests = [];
    item = {
      'Id': 'movie',
      'MediaType': 'Video',
      'MediaSources': [
        {'Id': 'movie', 'Container': 'mkv'},
      ],
      'Chapters': [
        {'StartPositionTicks': 0, 'Name': 'Opening'},
        {'StartPositionTicks': 900000000, 'Name': 'Part 1'},
        {'StartPositionTicks': 'x'},
        {'StartPositionTicks': 1200000000},
      ],
    };
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((r) async {
      requests.add(r.uri.path);
      r.response.headers.contentType = ContentType.json;
      r.response.write(
        jsonEncode(switch (r.uri.path) {
          '/Users/user/Items/movie' => item,
          '/Items/movie/PlaybackInfo' => {
            'PlaySessionId': 'session',
            'MediaSources': [
              for (final source in item['MediaSources']! as List)
                {
                  'Id': (source as Map)['Id'],
                  'Container': 'mkv',
                  'SupportsDirectPlay': true,
                },
            ],
          },
          _ => const <String, Object>{},
        }),
      );
      await r.response.close();
    });
  });
  tearDown(() => server.close(force: true));

  Future<PlayableStream> open(SourceKind kind, [String id = 'movie']) async {
    final config = SourceConfig(
      id: 'server',
      kind: kind,
      name: 'Test',
      address: 'http://127.0.0.1:${server.port}',
      userId: 'user',
    );
    final plugin = JellyfinPlugin(config, SourceHttp(config, 'secret'));
    addTearDown(plugin.dispose);
    final stream = await plugin.resolve(
      ResolveRequest(ResourceRef('server', id)),
      CallContext.forInstance('server'),
    );
    addTearDown(stream.release);
    return stream;
  }

  List<(int, String?)> chapters(PlayableStream stream) => [
    for (final c in stream.chapters) (c.start.inSeconds, c.name),
  ];

  for (final kind in [SourceKind.jellyfin, SourceKind.emby]) {
    test('${kind.name} passes on the chapters it already sent', () async {
      expect(chapters(await open(kind)), [
        (0, 'Opening'),
        (90, 'Part 1'),
        (120, null),
      ]);
      expect(requests.where((r) => r.contains('/Users/')), hasLength(1));
      item['Chapters'] = null;
      expect((await open(kind)).chapters, isEmpty);
    });

    test('${kind.name} chapters belong to one version only', () async {
      item['MediaSources'] = [
        {'Id': 'movie', 'Container': 'mkv'},
        {'Id': 'other', 'Container': 'mkv'},
      ];
      expect(chapters(await open(kind, 'version:movie:movie')), hasLength(3));
      expect((await open(kind, 'version:movie:other')).chapters, isEmpty);
    });
  }

  test('the source manager hands them to the player', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    HttpOverrides.global = null;
    final configuration = SourceConfigurationService(sqlite3.openInMemory());
    final manager = SourceManager(configuration: configuration);
    addTearDown(() async {
      await manager.dispose();
      configuration.close();
    });
    await manager.save(
      SourceConfig(
        id: 'server',
        kind: SourceKind.jellyfin,
        name: 'Test',
        address: 'http://127.0.0.1:${server.port}',
        userId: 'user',
      ),
      'secret',
    );
    final stream = await manager.resolve(const ResourceRef('server', 'movie'));
    expect(chapters(stream), hasLength(3));
    await stream.release();
  });

  test('markers of Emby that are no chapters are left out', () async {
    item['Chapters'] = [
      {'StartPositionTicks': 0, 'Name': 'A', 'MarkerType': 'Chapter'},
      {'StartPositionTicks': 100000000, 'MarkerType': 'IntroStart'},
      {'StartPositionTicks': 300000000, 'MarkerType': 'IntroEnd'},
      {'StartPositionTicks': 600000000, 'Name': 'B', 'MarkerType': 'Chapter'},
      {'StartPositionTicks': 900000000, 'MarkerType': 'CreditsStart'},
    ];
    expect(chapters(await open(SourceKind.emby)), [(0, 'A'), (60, 'B')]);
  });
}
