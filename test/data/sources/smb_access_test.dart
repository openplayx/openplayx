import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:smb_connect/smb_connect.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/remote_access/remote_transport.dart';
// SmbTransport is not exported by the package barrel.
// ignore: implementation_imports
import 'package:smb_connect/src/connect/smb_transport.dart';

class _FakeTransport implements SmbTransport {
  @override
  bool isClosed = false;
  @override
  Duration idleFor = Duration.zero;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeConnect implements SmbConnect {
  _FakeConnect(this.id, [this.media]);
  final int id;
  final File? media;
  bool closed = false;
  int echoes = 0;
  final requestedPaths = <String>[];

  /// A half-open socket: requests are sent but never answered.
  bool silent = false;
  @override
  Future<void> echo() {
    echoes++;
    return silent ? Completer<void>().future : Future.value();
  }

  @override
  Future<SmbFile> file(String path) async {
    requestedPaths.add(path);
    final size = media?.lengthSync() ?? 0;
    return SmbFile(path, path, 'share', 0, 0, 0, 0, size, true);
  }

  @override
  Future<RandomAccessFile> open(
    SmbFile file, {
    FileMode mode = FileMode.read,
    SmbReadRamp? readRamp,
  }) async {
    if (transport.isClosed) throw StateError('StreamSink is closed');
    return media!.open();
  }

  @override
  final _FakeTransport transport = _FakeTransport();
  @override
  Future<void> close() async {
    closed = true;
    transport.isClosed = true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  const config = SourceConfig(
    id: 'smb-1',
    kind: SourceKind.smb,
    name: 'NAS',
    address: 'smb://nas.test/share',
  );
  late List<_FakeConnect> opened;
  late void Function(SmbConnect) disconnect;
  late SmbAccess access;

  setUp(() {
    opened = [];
    access = SmbAccess(
      config,
      'secret',
      connector: (onDisconnect) async {
        disconnect = onDisconnect;
        final connection = _FakeConnect(opened.length);
        opened.add(connection);
        return connection;
      },
    );
  });

  test('share listing preserves a Relay startup failure', () async {
    final source = config.copyWith(address: 'smb://nas.test');
    const failure = PluginException(
      'remoteCoreUnavailable',
      'Relay core unavailable',
    );
    final plugin = SmbPlugin.withAccess(
      source,
      SmbAccess(source, 'secret', connector: (_) async => throw failure),
    );
    addTearDown(plugin.dispose);
    await expectLater(
      plugin.browse(const BrowseRequest(), CallContext.forInstance(source.id)),
      throwsA(same(failure)),
    );
  });

  for (final address in ['smb://nas.test', 'smb://nas.test/share']) {
    test(
      'plays a space history path without a leading slash ($address)',
      () async {
        final folder = await Directory.systemTemp.createTemp('smb-history-');
        addTearDown(() => folder.delete(recursive: true));
        final media = File('${folder.path}/movie.mp4');
        await media.writeAsBytes([1, 2, 3, 4]);
        final connection = _FakeConnect(0, media);
        final sourceConfig = config.copyWith(address: address);
        final plugin = SmbPlugin.withAccess(
          sourceConfig,
          SmbAccess(sourceConfig, 'secret', connector: (_) async => connection),
        );
        addTearDown(plugin.dispose);
        final stream = await plugin.resolve(
          const ResolveRequest(ResourceRef('smb-1', 'share/电影/movie.mp4')),
          CallContext.forInstance('smb-1'),
        );
        addTearDown(stream.release);
        expect(connection.requestedPaths, ['/share/电影/movie.mp4']);
        final client = HttpClient();
        addTearDown(client.close);
        final response = await (await client.getUrl(stream.uri)).close();
        expect(response.statusCode, 200);
        expect(await response.fold<List<int>>([], (a, b) => a..addAll(b)), [
          1,
          2,
          3,
          4,
        ]);
      },
    );
  }

  test(
    'space paths still enforce the configured share and reject traversal',
    () async {
      final plugin = SmbPlugin.withAccess(config, access);
      addTearDown(plugin.dispose);
      for (final path in [
        'other/movie.mp4',
        'share/../other/movie.mp4',
        'share/./movie.mp4',
        r'share\movie.mp4',
      ]) {
        await expectLater(
          plugin.resolve(
            ResolveRequest(ResourceRef('smb-1', path)),
            CallContext.forInstance('smb-1'),
          ),
          throwsA(
            isA<PluginException>().having(
              (e) => e.code,
              'code',
              'permissionDenied',
            ),
          ),
        );
      }
      expect(opened, isEmpty);
    },
  );

  test('reuses one live connection', () async {
    expect(await access.run((c) async => (c as _FakeConnect).id), 0);
    expect(await access.run((c) async => (c as _FakeConnect).id), 0);
    expect(opened, hasLength(1));
  });

  test('a failed call discards the connection and retries once', () async {
    final seen = <int>[];
    final result = await access.run((c) async {
      seen.add((c as _FakeConnect).id);
      if (c.id == 0) throw StateError('StreamSink is closed');
      return 'ok';
    });
    expect(result, 'ok');
    expect(seen, [0, 1]);
    expect(opened.first.closed, isTrue);
  });

  test('a closed socket is replaced before the next call', () async {
    await access.run((c) async {});
    opened.first.transport.isClosed = true;
    expect(await access.run((c) async => (c as _FakeConnect).id), 1);
  });

  test('a disconnect callback drops the cached connection', () async {
    await access.run((c) async {});
    disconnect(opened.first);
    expect(await access.run((c) async => (c as _FakeConnect).id), 1);
  });

  test('plugin answers are not retried', () async {
    var calls = 0;
    await expectLater(
      access.run((c) async {
        calls++;
        throw const PluginException('notFound', 'missing');
      }),
      throwsA(isA<PluginException>()),
    );
    expect(calls, 1);
    expect(opened, hasLength(1));
  });

  test('a stalled quick call times out and retries', () async {
    final seen = <int>[];
    final result = await access
        .run((c) {
          seen.add((c as _FakeConnect).id);
          // A half-open socket: the first connection never answers.
          return c.id == 0 ? Completer<String>().future : Future.value('ok');
        }, quick: true)
        .timeout(SmbAccess.staleCallTimeout * 2);
    expect(result, 'ok');
    expect(seen, [0, 1]);
  }, timeout: const Timeout(Duration(seconds: 30)));

  test(
    'playback reads reopen on a new connection after a disconnect',
    () async {
      final dir = await Directory.systemTemp.createTemp('smb_access_test');
      addTearDown(() => dir.delete(recursive: true));
      final media = File('${dir.path}/episode.mkv')
        ..writeAsBytesSync(List.generate(4096, (i) => i % 251));
      final connections = <_FakeConnect>[];
      final plugin = SmbPlugin.withAccess(
        config,
        SmbAccess(
          config,
          'secret',
          connector: (_) async {
            final connection = _FakeConnect(connections.length, media);
            connections.add(connection);
            return connection;
          },
        ),
      );
      final stream = await plugin.resolve(
        const ResolveRequest(ResourceRef('smb-1', '/share/episode.mkv')),
        CallContext.forInstance('smb-1'),
      );
      addTearDown(stream.release);
      // The OS drops the socket while playback is paused in the background.
      connections.single.transport.isClosed = true;

      final client = HttpClient();
      addTearDown(client.close);
      final response = await (await client.getUrl(stream.uri)).close();
      final body = await response.fold<List<int>>([], (a, b) => a..addAll(b));
      expect(response.statusCode, 200);
      expect(body, media.readAsBytesSync());
      expect(connections, hasLength(2));
    },
  );

  test('a fresh connection is used without probing', () async {
    await access.run((c) async {});
    await access.run((c) async {});
    expect(opened.single.echoes, 0);
  });

  test('an idle connection that still answers is kept', () async {
    await access.run((c) async {});
    opened.single.transport.idleFor = const Duration(minutes: 3);
    expect(await access.run((c) async => (c as _FakeConnect).id), 0);
    expect(opened.single.echoes, 1);
  });

  test('an idle half-open connection is replaced after the probe', () async {
    await access.run((c) async {});
    opened.single
      ..transport.idleFor = const Duration(minutes: 3)
      ..silent = true;
    final watch = Stopwatch()..start();
    expect(await access.run((c) async => (c as _FakeConnect).id), 1);
    expect(watch.elapsed, lessThan(SmbAccess.probeTimeout * 2));
    expect(opened.first.closed, isTrue);
  });

  test(
    'ping opens the shared connection; keepAlive only freshens an open one',
    () async {
      // Nothing open yet: keepAlive must not open a connection.
      await access.keepAlive();
      expect(opened, isEmpty);
      expect(access.isLive, isFalse);

      await access.ping();
      expect(opened, hasLength(1));
      expect(opened.first.echoes, 1);
      expect(access.isLive, isTrue);

      // Recently active: no extra round trip.
      await access.keepAlive();
      expect(opened.first.echoes, 1);

      // Quiet for a while: one ECHO keeps it from being probed before use.
      opened.first.transport.idleFor = const Duration(seconds: 9);
      await access.keepAlive();
      expect(opened.first.echoes, 2);

      // A half-open connection is dropped, so the next use reconnects.
      opened.first.silent = true;
      await access.keepAlive();
      expect(access.isLive, isFalse);
      expect(opened.first.closed, isTrue);
    },
  );

  test('warm-up is a no-op for a source reached without a Relay', () async {
    final plugin = SmbPlugin.withAccess(config, access);
    addTearDown(plugin.dispose);
    await plugin.warmUp();
    expect(opened, isEmpty);
    await plugin.coolDown();
  });

  test('metered index preparation honors session authorization and never bypasses Relay', () async {
    final original = RemoteTransport.openManagedSession;
    addTearDown(() => RemoteTransport.openManagedSession = original);
    var sessions = 0, directSockets = 0;
    RemoteTransport.openManagedSession = (route) async {
      sessions++;
      expect(route.managedSession!['serviceId'], 'metered-smb');
      throw const PluginException('quotaExceeded', 'fixture quota');
    };
    final metered = config.copyWith(
      remoteAccess: const RemoteAccessConfig(
        proxy: 'metered-smb',
        remotePort: 18000,
        credential: {'uuid': '00000000-0000-0000-0000-000000000001'},
        outbound: {
          'type': 'vless',
          'server': 'relay.test',
          'server_port': 443,
          'tls': {'enabled': true, 'server_name': 'relay.test'},
        },
        managedSession: {
          'spaceId': 'space-test',
          'nodeId': 'node-test',
          'serviceId': 'metered-smb',
        },
      ),
    );
    final plugin = SmbPlugin(metered, 'fixture');
    addTearDown(plugin.dispose);
    await IOOverrides.runZoned(
      () => plugin.preparePlayback(
        const ResourceRef('smb-1', '/share/movie.mp4'),
        CallContext.forInstance('smb-1'),
        PlaybackPreparationCancellation(),
      ),
      socketConnect:
          (
            host,
            port, {
            sourceAddress,
            int sourcePort = 0,
            Duration? timeout,
          }) async {
            directSockets++;
            throw StateError('Must not dial directly');
          },
    );
    expect(sessions, 1);
    expect(directSockets, 0);
  });
}
