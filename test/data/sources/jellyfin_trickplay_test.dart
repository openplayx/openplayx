import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

const _item = '11111111111111111111111111111111';
const _version = '22222222222222222222222222222222';

Map<String, Object?> _info(int width, {Object? interval = 10000}) => {
  'Width': width,
  'Height': width * 9 ~/ 16,
  'TileWidth': 10,
  'TileHeight': 10,
  'ThumbnailCount': 250,
  'Interval': interval,
  'Bandwidth': 1,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = null;
  late HttpServer server;
  late SourceConfig config;
  late JellyfinPlugin plugin;
  late List<HttpRequest> sheets;
  Object? trickplay;
  late FutureOr<void> Function(HttpRequest request) answer;

  setUp(() async {
    sheets = [];
    trickplay = {
      _item: {'320': _info(320)},
      _version: {'320': _info(320)},
    };
    answer = (r) {
      r.response.headers.contentType = ContentType('image', 'jpeg');
      r.response.add([1, 2, 3]);
    };
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    config = SourceConfig(
      id: 'jf',
      kind: SourceKind.jellyfin,
      name: 'Test',
      address: 'http://127.0.0.1:${server.port}/base',
      userId: 'user',
    );
    plugin = JellyfinPlugin(config, SourceHttp(config, 'secret'));
    server.listen((r) async {
      try {
        if (r.uri.path.contains('/Trickplay/')) {
          sheets.add(r);
          await answer(r);
        } else {
          final sources = [
            for (final id in [_item, _version])
              {
                'Id': id,
                'Container': 'mp4',
                'SupportsDirectPlay': true,
                'SupportsTranscoding': true,
                'TranscodingSubProtocol': 'http',
                'TranscodingUrl': '/base/Videos/$_item/stream.ts',
              },
          ];
          r.response.headers.contentType = ContentType.json;
          r.response.write(
            jsonEncode(
              r.uri.path == '/base/Users/user/Items/$_item'
                  ? {
                      'Id': _item,
                      'Name': 'Film',
                      'Type': 'Movie',
                      'MediaType': 'Video',
                      'MediaSources': sources,
                      'Trickplay': ?trickplay,
                    }
                  : {'PlaySessionId': 'session', 'MediaSources': sources},
            ),
          );
        }
        await r.response.close();
      } catch (_) {
        // The client is gone.
      }
    });
  });
  tearDown(() async {
    await plugin.dispose();
    await server.close(force: true);
  });

  Future<PlayableStream> resolve([String version = _version]) => plugin.resolve(
    ResolveRequest(ResourceRef('jf', 'version:$_item:$version')),
    CallContext.forInstance('jf'),
  );
  final never = Completer<void>().future;

  test('describes the sheets of the played version', () async {
    final stream = await resolve();
    final previews = stream.previews!;
    expect(previews.id, 'jf/$_item/$_version/320');
    expect(previews.grid.width, 320);
    expect(previews.grid.height, 180);
    expect(previews.grid.count, 250);
    expect(previews.grid.interval, const Duration(seconds: 10));
    // Nothing is loaded before someone asks.
    expect(sheets, isEmpty);

    expect(await previews.load(2, never), [1, 2, 3]);
    final request = sheets.single;
    // Servers before 12 ignore MediaSourceId here, so the version, which is
    // an item of its own, is also the one in the path.
    expect(request.uri.path, '/base/Videos/$_version/Trickplay/320/2.jpg');
    expect(request.uri.queryParameters, {'MediaSourceId': _version});
    expect(request.uri.toString(), isNot(contains('secret')));
    expect(request.headers.value('authorization'), contains('Token="secret"'));
    expect(previews.id, isNot(contains('secret')));
    await stream.release();
  });

  test('the compatible stream of the same version keeps them', () async {
    final direct = await resolve();
    final next = (await direct.retry())!;
    expect(next.previews!.id, direct.previews!.id);
    await next.release();
    await direct.release();
  });

  test('has none without a usable description', () async {
    for (final value in [
      null,
      <String, Object?>{},
      'unexpected',
      {
        // Only another version has them.
        _item: {'320': _info(320)},
      },
      {_version: null},
      {
        _version: {'320': null},
      },
      {
        _version: {'320': _info(320, interval: 0)},
      },
      {
        _version: {'320': _info(320, interval: null)},
      },
      {
        _version: {'320': _info(320, interval: '10000')},
      },
      {
        _version: {'320': _info(0)},
      },
    ]) {
      trickplay = value;
      final stream = await resolve();
      expect(stream.previews, isNull, reason: '$value');
      await stream.release();
    }
  });

  test('takes the width that suits a small picture', () async {
    Future<int> chosen(List<Object?> infos) async {
      trickplay = {
        _version: {for (final (i, info) in infos.indexed) '$i': info},
      };
      final stream = await resolve();
      await stream.release();
      return stream.previews!.grid.width;
    }

    expect(await chosen([_info(640), _info(320), _info(160)]), 320);
    expect(await chosen([_info(160), _info(640)]), 640);
    expect(await chosen([_info(160), _info(80)]), 160);
    // Too large to decode, or broken: the others are still good.
    expect(await chosen([_info(160), _info(2560)]), 160);
    expect(await chosen([_info(640), _info(320, interval: 0)]), 640);
  });

  test('reports a missing, refused, foreign or oversized picture', () async {
    final previews = (await resolve()).previews!;
    for (final reply in <void Function(HttpRequest)>[
      (r) => r.response.statusCode = 404,
      (r) => r.response.statusCode = 401,
      (r) => r.response
        ..statusCode = 302
        ..headers.set('location', 'https://foreign.invalid/'),
      (r) => r.response.write('<html>'),
      (r) => r.response
        ..headers.contentType = ContentType('image', 'jpeg')
        ..add(List.filled(9 * 1024 * 1024, 0)),
    ]) {
      answer = reply;
      await expectLater(
        previews.load(0, never),
        throwsA(
          isA<PluginException>().having(
            (e) => '$e',
            'text',
            isNot(contains('secret')),
          ),
        ),
      );
    }
    expect(sheets, hasLength(5));
  });

  test('cancelling ends the request before and during the answer', () async {
    final previews = (await resolve()).previews!;
    for (final begun in [false, true]) {
      final arrived = Completer<void>(), gone = Completer<void>();
      answer = (r) async {
        final socket = await r.response.detachSocket(writeHeaders: false);
        socket.listen(
          (_) {},
          onDone: () {
            if (!gone.isCompleted) gone.complete();
          },
          onError: (_) {
            if (!gone.isCompleted) gone.complete();
          },
        );
        if (begun) {
          socket.write(
            'HTTP/1.1 200 OK\r\nContent-Type: image/jpeg\r\n'
            'Content-Length: 100\r\n\r\nabc',
          );
          await socket.flush();
        }
        arrived.complete();
        await gone.future;
        socket.destroy();
        throw const SocketException('closed');
      };
      final cancel = Completer<void>();
      final load = previews.load(0, cancel.future);
      final failed = expectLater(load, throwsA(isA<PluginException>()));
      await arrived.future;
      await Future<void>.delayed(const Duration(milliseconds: 20));
      cancel.complete();
      await failed;
      await gone.future.timeout(const Duration(seconds: 5));
    }
  });

  test('a closed source answers nothing', () async {
    final previews = (await resolve()).previews!;
    await plugin.dispose();
    await expectLater(previews.load(0, never), throwsA(isA<PluginException>()));
    expect(sheets, isEmpty);
  });

  test('sheets do not wait for the connections of playback', () async {
    final gate = Completer<void>();
    addTearDown(() {
      if (!gate.isCompleted) gate.complete();
    });
    final http = SourceHttp(
      config.copyWith(maxConcurrentRequests: 1),
      'secret',
    );
    final one = JellyfinPlugin(config, http);
    addTearDown(one.dispose);
    final previews = (await one.resolve(
      const ResolveRequest(ResourceRef('jf', 'version:$_item:$_version')),
      CallContext.forInstance('jf'),
    )).previews!;
    answer = (r) async {
      await gate.future;
      r.response.headers.contentType = ContentType('image', 'jpeg');
    };
    unawaited(previews.load(0, never));
    while (sheets.isEmpty) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    // The only connection of the source is still free.
    await http
        .json('Users/user/Items/$_item')
        .timeout(const Duration(seconds: 5));
    gate.complete();
  });

  test('the source manager passes them on to the player', () async {
    final configuration = SourceConfigurationService(sqlite3.openInMemory());
    final manager = SourceManager(configuration: configuration);
    addTearDown(() async {
      await manager.dispose();
      configuration.close();
    });
    await manager.save(config, 'secret');
    final stream = await manager.resolve(
      const ResourceRef('jf', 'version:$_item:$_version'),
    );
    expect(await stream.previews!.load(1, never), [1, 2, 3]);
    final next = (await stream.retry())!;
    expect(next.previews, isNotNull);
    await next.release();
    await stream.release();
  });
}
