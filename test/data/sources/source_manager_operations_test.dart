import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = null;
  late Directory root;
  late SourceManager manager;
  late SourceConfigurationService configuration;
  setUp(() async {
    root = Directory.systemTemp.createTempSync('opx_source_operations');
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('openplayx/source_access'),
      (call) async => call.method == 'restore' ? root.path : 'bookmark',
    );
    configuration = SourceConfigurationService(sqlite3.openInMemory());
    manager = SourceManager(configuration: configuration);
    await manager.save(
      SourceConfig(
        id: 'local',
        kind: SourceKind.local,
        name: 'Folder',
        address: root.path,
      ),
      '',
    );
  });
  tearDown(() async {
    await manager.dispose();
    configuration.close();
    root.deleteSync(recursive: true);
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('openplayx/source_access'),
      null,
    );
  });
  test(
    'local playback retains its stream across edits and releases once',
    () async {
      final media = File('${root.path}/Film.mkv')..writeAsBytesSync([1, 2, 3]);
      File('${root.path}/Film.nfo').writeAsStringSync('<movie/>');
      final page = await manager.featured('local');
      expect(page.map((e) => e.name), contains('Film.mkv'));
      await manager.testConnection('local');
      expect(manager.applicationStatus('local'), SourceApplicationStatus.ready);
      expect(manager.applicationLabel('local'), isNotEmpty);
      expect(manager.configuration, same(configuration));
      expect(manager.bindings, isNotNull);
      expect(manager.configsOwnedBy('unrelated'), isEmpty);
      final stream = await manager.resolve(ResourceRef('local', media.path));
      expect(manager.impact('local').playing, 1);
      await manager.save(manager.configs.single.copyWith(name: 'Renamed'), '');
      expect(manager.impact('local').playing, 1);
      expect(stream.uri.toFilePath(), media.resolveSymbolicLinksSync());
      await stream.release();
      await stream.release();
      expect(manager.impact('local').playing, 0);
      final parent = await manager.parent(ResourceRef('local', media.path));
      expect(parent!.id, root.path);
      expect(
        await manager.parent(const ResourceRef('local', 'filename')),
        isNull,
      );
      expect(
        (await manager.parent(const ResourceRef('local', '/file')))!.id,
        '/',
      );
      expect(
        utf8.decode(
          await manager.readAttachment(
            ResourceRef('local', '${root.path}/Film.nfo'),
          ),
        ),
        '<movie/>',
      );
      await manager.reload();
      expect(manager.configs.single.configuredName, 'Renamed');
    },
  );
  test('Plex versions, metadata, artwork and manager search use scoped server requests', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    var type = 'movie';
    var artworkStatus = 200;
    var artworkType = ContentType('image', 'png');
    var artworkSize = 4;
    final item = <String, dynamic>{
      'ratingKey': '1',
      'key': '/library/metadata/1',
      'type': type,
      'title': 'Movie',
      'Media': [
        {
          'Part': [
            {'key': '/library/parts/one/file', 'container': 'mkv'},
            {'key': '/library/parts/two/file', 'container': 'mp4'},
          ],
        },
      ],
    };
    server.listen((request) async {
      await request.drain<void>();
      expect(request.headers.value('x-plex-token'), 'plex-secret');
      if (request.uri.path.endsWith('/thumb') ||
          request.uri.path.endsWith('/art')) {
        request.response.statusCode = artworkStatus;
        request.response.headers.contentType = artworkType;
        request.response.add(List.filled(artworkSize, 1));
      } else {
        request.response.headers.contentType = ContentType.json;
        request.response.write(
          jsonEncode({
            'MediaContainer': {
              'Metadata': [
                {...item, 'type': type},
              ],
              'size': 1,
              'totalSize': 1,
            },
          }),
        );
      }
      await request.response.close();
    });
    final config = SourceConfig(
      id: 'plex',
      name: 'Plex',
      kind: SourceKind.plex,
      address: 'http://127.0.0.1:${server.port}',
    );
    await manager.save(config, 'plex-secret');
    expect(
      (await manager.search('plex', 'Movie')).entries.single.isFolder,
      isTrue,
    );
    expect((await manager.featured('plex')).single.name, 'Movie');
    final versions = await manager.browse(
      'plex',
      const BrowseRequest(
        node: ResourceRef('plex', 'versions:/library/metadata/1'),
      ),
    );
    expect(versions.entries, hasLength(2));
    final stream = await manager.resolve(versions.entries.first.ref);
    await stream.release();
    for (final (plexType, kind) in [
      ('show', MediaKind.series),
      ('season', MediaKind.season),
      ('episode', MediaKind.episode),
      ('track', MediaKind.movie),
    ]) {
      type = plexType;
      final listed = await manager.search('plex', 'Movie');
      expect(listed.entries.single.media, isNotNull);
      if (plexType != 'track') {
        final metadata = await manager.lookupMetadata(
          'plex',
          MetadataRequest(
            action: MetadataAction.details,
            kind: kind,
            ref: MetadataRef('server:plex', kind, '1'),
          ),
        );
        expect(metadata.records.single.title, 'Movie');
      }
    }
    type = 'movie';
    final artwork = const ResourceRef('plex', 'artwork:poster:1');
    expect(await manager.readAttachment(artwork, maxBytes: 4), [1, 1, 1, 1]);
    artworkSize = 5;
    await expectLater(
      manager.readAttachment(artwork, maxBytes: 4),
      throwsA(isA<PluginException>()),
    );
    artworkSize = 4;
    artworkType = ContentType.text;
    await expectLater(
      manager.readAttachment(artwork),
      throwsA(isA<PluginException>()),
    );
    artworkStatus = 404;
    await expectLater(
      manager.readAttachment(artwork),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      manager.lookupMetadata(
        'plex',
        MetadataRequest(
          action: MetadataAction.details,
          kind: MediaKind.movie,
          ref: const MetadataRef('server:plex', MediaKind.movie, 'wrong'),
        ),
      ),
      throwsA(isA<PluginException>()),
    );
    final http = SourceHttp(config, 'plex-secret');
    final plugin = PlexPlugin(config, http);
    await expectLater(
      plugin.resolve(
        const ResolveRequest(ResourceRef('plex', '/library/metadata/1')),
        CallContext.forInstance('plex'),
      ),
      throwsA(isA<PluginException>()),
    );
    http.close();
    await expectLater(
      http.json('/library/metadata/1'),
      throwsA(isA<PluginException>()),
    );
  });

  test('manager streams uploads and cached files through the provider with exclusive destination writes', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    final payloads = <List<int>>[];
    server.listen((request) async {
      final body = await request.fold<List<int>>([], (a, b) => a..addAll(b));
      if (request.method == 'PUT') payloads.add(body);
      request.response.statusCode = 201;
      await request.response.close();
    });
    await manager.save(
      SourceConfig(
        id: 'dav',
        name: 'DAV',
        kind: SourceKind.webdav,
        address: 'http://127.0.0.1:${server.port}/dav',
      ),
      '',
    );
    final file = File('${root.path}/upload.mp4')..writeAsBytesSync([1, 2, 3]);
    final first = await manager.writeNewStream(
      'dav',
      'stream.mp4',
      Stream.value([4, 5]),
      2,
      folder: '',
    );
    expect(first.name, 'stream.mp4');
    final second = await manager.writeNewStream(
      'dav',
      'cached.mp4',
      const Stream.empty(),
      3,
      cachedFile: file,
      folder: '',
    );
    expect(second.name, 'cached.mp4');
    final third = await manager.writeNewFile(
      const ResourceRef('dav', '/existing.mkv'),
      'file.mp4',
      file,
    );
    expect(third.name, 'file.mp4');
    expect(payloads, [
      [4, 5],
      [1, 2, 3],
      [1, 2, 3],
    ]);
    expect(manager.applicationStatus('dav'), SourceApplicationStatus.ready);
    await expectLater(
      manager.writeNewFile(
        const ResourceRef('local', '/existing.mkv'),
        'file.mp4',
        file,
      ),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      manager.writeNewStream('local', 'stream.mp4', Stream.value([1]), 1),
      throwsA(isA<PluginException>()),
    );
  });

  test('input guards and unsupported capabilities never change saved configuration', () async {
    final revision = manager.configs.single.revision;
    for (final request in [
      const BrowseRequest(offset: -1),
      const BrowseRequest(limit: 0),
      const BrowseRequest(limit: 201),
    ]) {
      await expectLater(
        manager.browse('local', request),
        throwsA(isA<PluginException>()),
      );
    }
    for (final query in ['', 'a' * 201]) {
      await expectLater(
        manager.search('local', query),
        throwsA(isA<PluginException>()),
      );
    }
    await expectLater(
      manager.search('local', 'Film'),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      manager.lookupMetadata(
        'local',
        MetadataRequest(
          action: MetadataAction.search,
          kind: MediaKind.movie,
          query: 'Film',
        ),
      ),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      manager.setScanExtensions(['BAD!']),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      manager.scan('local', limit: 0).toList(),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      manager.browse('unknown', const BrowseRequest()),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      manager.save(
        SourceConfig.fromJson({
          ...manager.configs.single.toJson(),
          'kind': 'webdav',
          'address': 'http://localhost',
        }),
        '',
      ),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      manager.testDraft(manager.configs.single.copyWith(revision: 0), ''),
      throwsA(isA<PluginException>()),
    );
    expect(manager.configs.single.revision, revision);
    await manager.testDraft(manager.configs.single, '');
    final provider = manager.configs.single;
    expect(provider.configuredName, 'Folder');
    expect(manager.connectionUsesLocal('local'), isNull);
  });
  test('provider factory constructs every registered protocol and closes without opening network', () async {
    for (final kind in SourceKind.values) {
      final config = SourceConfig(
        id: 'provider',
        kind: kind,
        name: kind.name,
        address: switch (kind) {
          SourceKind.local => root.path,
          SourceKind.smb => 'smb://localhost/share',
          SourceKind.ftp => 'ftp://localhost/pub',
          SourceKind.sftp => 'sftp://localhost/home',
          _ => 'http://localhost',
        },
      );
      final secret = kind.oauth
          ? CloudTokens(
              'access',
              'refresh',
              DateTime.now().add(const Duration(hours: 1)),
            ).encode()
          : 'secret';
      final provider = createSourceProvider(config, secret);
      expect((provider as Plugin).manifest.id, 'source.${kind.name}');
      await (provider as Plugin).dispose();
    }
  });
  test('only a newly persisted source emits source_added', () async {
    final events = <(String, Map<String, Object>)>[];
    AnalyticsService.instance.forwardTo((event, properties) async {
      events.add((event, properties));
    });
    final source = SourceConfig(
      id: 'extra',
      kind: SourceKind.local,
      name: 'Private name',
      address: root.path,
    );
    await manager.save(source, '');
    final saved = manager.configs.singleWhere((c) => c.id == source.id);
    await manager.save(saved.copyWith(name: 'Renamed'), '');
    await expectLater(manager.save(source, ''), throwsA(isA<PluginException>()));
    final added = events.singleWhere((event) => event.$1 == 'source_added');
    expect(added.$2, {
      'source_type': 'local',
      'connector_source': false,
    });
    final enabled = events.singleWhere((event) => event.$1 == 'builtin_plugin_enabled');
    await manager.testConnection(source.id);
    expect(events.where((event) => event.$1 == 'builtin_plugin_first_use_succeeded'), isEmpty);
    await manager.browse(source.id, const BrowseRequest());
    await manager.browse(source.id, const BrowseRequest());
    final succeeded = events.singleWhere((event) => event.$1 == 'builtin_plugin_first_use_succeeded');
    expect(succeeded.$2, enabled.$2);
    expect(succeeded.$2.toString(), isNot(contains(source.id)));
  });
}
