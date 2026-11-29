import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';
import 'dart:developer' as developer;
import 'dart:math';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/features/library/view/metadata_artwork.dart';

import '../../test/app_test_host.dart';

class NetworkArtworkSources extends SourceManager {
  NetworkArtworkSources(this.config, this.plugin);
  final SourceConfig config;
  final JellyfinPlugin plugin;
  @override
  List<SourceConfig> get configs => [config];
  @override
  Future<List<int>> readAttachment(
    ResourceRef ref, {
    int maxBytes = 1024 * 1024,
  }) => plugin.readAttachment(
    ref,
    CallContext.forInstance(config.id),
    maxBytes: maxBytes,
  );
}

Future<Map<String, int>> createPosters(String path) async {
  final hashes = <String>{};
  var totalBytes = 0;
  const width = 780, height = 1170;
  final crcTable = List<int>.generate(256, (i) {
    var value = i;
    for (var bit = 0; bit < 8; bit++) {
      value = (value & 1) != 0 ? 0xedb88320 ^ (value >> 1) : value >> 1;
    }
    return value;
  });
  List<int> chunk(String name, List<int> data) {
    final body = [...name.codeUnits, ...data];
    var crc = 0xffffffff;
    for (final byte in body) {
      crc = crcTable[(crc ^ byte) & 255] ^ (crc >> 8);
    }
    final head = ByteData(4)..setUint32(0, data.length);
    final tail = ByteData(4)..setUint32(0, (crc ^ 0xffffffff) & 0xffffffff);
    return [
      ...head.buffer.asUint8List(),
      ...body,
      ...tail.buffer.asUint8List(),
    ];
  }

  final header = ByteData(13)
    ..setUint32(0, width)
    ..setUint32(4, height)
    ..setUint8(8, 8)
    ..setUint8(9, 6);
  final pixels = Uint32List(width * height);
  final raw = Uint8List((width * 4 + 1) * height);
  for (var id = 0; id < 2000; id++) {
    final random = Random(id);
    pixels.fillRange(0, pixels.length, 0xff000000 | random.nextInt(0xffffff));
    for (var n = 0; n < 150; n++) {
      final x = random.nextInt(width), y = random.nextInt(height);
      final endX = min(width, x + 20 + random.nextInt(180));
      final endY = min(height, y + 20 + random.nextInt(180));
      final color = 0xff000000 | random.nextInt(0xffffff);
      for (var row = y; row < endY; row++) {
        pixels.fillRange(row * width + x, row * width + endX, color);
      }
    }
    final bytes = pixels.buffer.asUint8List();
    for (var row = 0; row < height; row++) {
      raw.setRange(
        row * (width * 4 + 1) + 1,
        (row + 1) * (width * 4 + 1),
        bytes,
        row * width * 4,
      );
    }
    final png = BytesBuilder(copy: false)
      ..add([137, 80, 78, 71, 13, 10, 26, 10])
      ..add(chunk('IHDR', header.buffer.asUint8List()))
      ..add(chunk('IDAT', ZLibCodec(level: 1).encode(raw)))
      ..add(chunk('IEND', []));
    final encoded = png.takeBytes();
    hashes.add(crypto.sha256.convert(encoded).toString());
    totalBytes += encoded.length;
    await File('$path/$id.png').writeAsBytes(encoded);
    if ((id + 1) % 250 == 0) {
      print('ARTWORK_FIXTURES ${id + 1}/2000');
    }
  }
  return {'unique_posters': hashes.length, 'fixture_bytes': totalBytes};
}

Future<Map<String, int>> createPostersInIsolate(String path) =>
    Isolate.run(() => createPosters(path));

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('network artwork: cold rapid scrolling, warm cache and quota', (
    tester,
  ) async {
    final root = await Directory.systemTemp.createTemp(
      'openplayx-network-artwork-',
    );
    await tester.pumpWidget(
      TestApp(
        home: const Scaffold(
          body: Center(child: Text('Preparing 2000 test posters')),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final fixtures = Directory('${root.path}/fixtures')..createSync();
    final fixtureStats = await createPostersInIsolate(fixtures.path);
    expect(fixtureStats['unique_posters'], 2000);
    debugPrint('ARTWORK_FIXTURES 2000/2000 ready');
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    var requests = 0, sentBytes = 0, live = 0, peakConnections = 0;
    server.listen((request) async {
      requests++;
      live++;
      peakConnections = max(peakConnections, live);
      try {
        if (request.headers.value('authorization')?.contains('fixture-token') !=
            true) {
          throw StateError('Missing synthetic artwork authentication');
        }
        final id = int.parse(request.uri.pathSegments[1]);
        await Future<void>.delayed(const Duration(milliseconds: 100));
        final bytes = await File('${fixtures.path}/${id % 2000}.png')
            .readAsBytes();
        request.response.headers.contentType = ContentType('image', 'png');
        for (var offset = 0; offset < bytes.length; offset += 4096) {
          final end = min(offset + 4096, bytes.length);
          request.response.add(bytes.sublist(offset, end));
          sentBytes += end - offset;
          await request.response.flush();
          await Future<void>.delayed(const Duration(milliseconds: 4));
        }
        await request.response.close();
      } catch (error) {
        debugPrint('ARTWORK_SERVER_ERROR $error');
        unawaited(request.response.close());
        // A transport cancellation may close this synthetic response early.
      } finally {
        live--;
      }
    });
    final config = SourceConfig(
      id: 'fixture-jellyfin',
      kind: SourceKind.jellyfin,
      name: 'Artwork load fixture',
      address: 'http://127.0.0.1:${server.port}',
      userId: 'fixture',
    );
    final plugin = JellyfinPlugin(config, SourceHttp(config, 'fixture-token'));
    final sources = NetworkArtworkSources(config, plugin);
    final art = ArtworkService(
      sources,
      directory: Directory('${root.path}/cache'),
      cacheQuotaBytes: 64 * 1024 * 1024,
    );
    final report = <String, dynamic>{
      ...fixtureStats,
      'poster_width': 780,
      'poster_height': 1170,
      'distinct_posters': 2000,
      'server_latency_ms': 100,
      'chunk_bytes': 4096,
      'chunk_delay_ms': 4,
    };
    final frames = <ui.FrameTiming>[];
    void timings(List<ui.FrameTiming> values) => frames.addAll(values);
    WidgetsBinding.instance.addTimingsCallback(timings);
    Future<void> waitFor(
      bool Function() ready, {
      Duration timeout = const Duration(minutes: 6),
    }) async {
      final until = DateTime.now().add(timeout);
      while (!ready()) {
        if (DateTime.now().isAfter(until)) fail('Artwork scenario timeout');
        await tester.pump(const Duration(milliseconds: 20));
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    }

    int visibleDecoded() {
      final screen = Rect.fromLTWH(
        0,
        0,
        tester.view.physicalSize.width / tester.view.devicePixelRatio,
        tester.view.physicalSize.height / tester.view.devicePixelRatio,
      );
      return find.byType(RawImage).evaluate().where((element) {
        final render = element.renderObject;
        return render is RenderImage &&
            render.image != null &&
            (render.localToGlobal(Offset.zero) & render.size).overlaps(screen);
      }).length;
    }

    var finalOffset = 0.0;
    developer.registerExtension(
      'ext.openplayx.artworkMetrics',
      (method, arguments) async => developer.ServiceExtensionResponse.result(
        jsonEncode({
          'requests': requests,
          'sent_bytes': sentBytes,
          'active': art.loadStats.active,
          'queued': art.loadStats.queued,
          'pending': art.loadStats.pending,
        }),
      ),
    );
    final preflight = ArtworkService(
      sources,
      directory: Directory('${root.path}/preflight'),
    );
    Object? preflightError;
    var preflightDone = false;
    final checking = preflight
        .load(
          ArtworkDescriptor(
            id: 'probe',
            type: 'poster',
            source: ResourceRef(config.id, 'artwork:poster:0'),
          ),
        )
        .then<void>(
          (_) {
            preflightDone = true;
          },
          onError: (Object error, StackTrace _) {
            preflightError = error;
            preflightDone = true;
          },
        );
    await waitFor(() => preflightDone, timeout: const Duration(seconds: 30));
    await checking;
    if (preflightError != null)
      fail('Network artwork preflight failed: $preflightError');
    await preflight.waitForIdle();
    preflight.dispose();
    debugPrint('ARTWORK_PREFLIGHT passed');
    Future<void> scenario(String name, {bool cachedViewport = false}) async {
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
      final scroll = ScrollController(
        initialScrollOffset: cachedViewport ? finalOffset : 0,
      );
      final beforeRequests = requests, beforeBytes = sentBytes;
      var peakPending = 0, peakQueued = 0, peakRss = ProcessInfo.currentRss;
      final monitor = Timer.periodic(const Duration(milliseconds: 20), (_) {
        peakPending = max(peakPending, art.loadStats.pending);
        peakQueued = max(peakQueued, art.loadStats.queued);
        peakRss = max(peakRss, ProcessInfo.currentRss);
      });
      frames.clear();
      final watch = Stopwatch()..start();
      late int scrollEnd, visibleEnd;
      var scrollFrameCount = 0;
      await binding.watchPerformance(() async {
        await tester.pumpWidget(
          TestApp(
            key: UniqueKey(),
            home: Scaffold(
              body: GridView.builder(
                controller: scroll,
                itemCount: 2000,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 2 / 3,
                ),
                itemBuilder: (_, id) => MetadataArtwork(
                  key: ValueKey(id),
                  service: art,
                  artwork: ArtworkDescriptor(
                    id: 'poster-$id',
                    type: 'poster',
                    source: ResourceRef(config.id, 'artwork:poster:$id'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 20));
        if (!cachedViewport) {
          final increment = scroll.position.viewportDimension * .75;
          for (
            var offset = increment;
            offset < scroll.position.maxScrollExtent + increment;
            offset += increment
          ) {
            scroll.jumpTo(min(scroll.position.maxScrollExtent, offset));
            await tester.pump(const Duration(milliseconds: 20));
            await Future<void>.delayed(const Duration(milliseconds: 10));
          }
          finalOffset = scroll.offset;
        }
        scrollEnd = watch.elapsedMilliseconds;
        scrollFrameCount = frames.length;
        debugPrint(
          'ARTWORK_SCROLL_END $name requests=$requests queue=${art.loadStats.queued}',
        );
        await waitFor(() => visibleDecoded() >= 6);
        visibleEnd = watch.elapsedMilliseconds;
      }, reportKey: '${name}_performance');
      var idle = false;
      final draining = art.waitForIdle().then((_) => idle = true);
      await waitFor(() => idle);
      await draining;
      monitor.cancel();
      final durations =
          frames.map((f) => f.totalSpan.inMicroseconds / 1000).toList()..sort();
      final currentRss = ProcessInfo.currentRss;
      peakRss = max(peakRss, currentRss);
      report[name] = {
        'scroll_ms': scrollEnd,
        'scroll_frame_count': scrollFrameCount,
        'scroll_frame_p95_ms': (() {
          final values =
              frames
                  .take(scrollFrameCount)
                  .map((f) => f.totalSpan.inMicroseconds / 1000)
                  .toList()
                ..sort();
          return values.isEmpty
              ? null
              : values[(values.length * .95).floor().clamp(
                  0,
                  values.length - 1,
                )];
        })(),
        'visible_after_stop_ms': visibleEnd - scrollEnd,
        'drained_ms': watch.elapsedMilliseconds,
        'requests': requests - beforeRequests,
        'sent_bytes': sentBytes - beforeBytes,
        'peak_pending': peakPending,
        'peak_queued': peakQueued,
        'rss_bytes': currentRss,
        'peak_rss_bytes': peakRss,
        'image_cache_bytes':
            PaintingBinding.instance.imageCache.currentSizeBytes,
        'frames': frames.length,
        'frame_p95_ms': durations.isEmpty
            ? null
            : durations[(durations.length * .95).floor().clamp(
                0,
                durations.length - 1,
              )],
      };
      debugPrint('ARTWORK_PERF $name=${jsonEncode(report[name])}');
      await tester.pumpWidget(TestApp(home: const SizedBox()));
      scroll.dispose();
    }

    try {
      await scenario('cold');
      await scenario('warm_disk', cachedViewport: true);
      expect(
        (report['cold'] as Map)['peak_queued'],
        lessThanOrEqualTo(ArtworkService.maxQueuedLoads),
      );
      expect(
        (report['cold'] as Map)['peak_pending'],
        lessThanOrEqualTo(ArtworkService.maxQueuedLoads + 2),
      );
      expect((report['warm_disk'] as Map)['requests'], 0);
      // Also exercise every poster, independently of offscreen cancellation.
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
      final fullWatch = Stopwatch()..start();
      final fullRequests = requests, fullBytes = sentBytes;
      var fullPeakPending = 0, fullPeakRss = ProcessInfo.currentRss;
      final fullMonitor = Timer.periodic(const Duration(milliseconds: 20), (_) {
        fullPeakPending = max(fullPeakPending, art.loadStats.pending);
        fullPeakRss = max(fullPeakRss, ProcessInfo.currentRss);
      });
      var completed = 0;
      for (var start = 0; start < 2000; start += 8) {
        var done = false;
        Object? failure;
        final work =
            Future.wait([
              for (var id = start; id < min(start + 8, 2000); id++)
                art.load(
                  ArtworkDescriptor(
                    id: 'poster-$id',
                    type: 'poster',
                    source: ResourceRef(config.id, 'artwork:poster:$id'),
                  ),
                ),
            ]).then<void>(
              (files) {
                completed += files.length;
                done = true;
              },
              onError: (Object error, StackTrace _) {
                failure = error;
                done = true;
              },
            );
        await waitFor(() => done, timeout: const Duration(seconds: 30));
        await work;
        if (failure != null) fail('Full artwork download failed: $failure');
        if (completed % 400 == 0)
          debugPrint('ARTWORK_FULL_DOWNLOAD $completed/2000');
      }
      await art.waitForIdle();
      fullMonitor.cancel();
      report['full_download'] = {
        'completed': completed,
        'elapsed_ms': fullWatch.elapsedMilliseconds,
        'requests': requests - fullRequests,
        'sent_bytes': sentBytes - fullBytes,
        'peak_pending': fullPeakPending,
        'rss_bytes': ProcessInfo.currentRss,
        'peak_rss_bytes': max(fullPeakRss, ProcessInfo.currentRss),
        'cache_bytes': await art.cacheBytes(),
      };
      expect(completed, 2000);
      expect(fullPeakPending, lessThanOrEqualTo(8));
      expect(
        (report['full_download'] as Map)['cache_bytes'],
        lessThanOrEqualTo(art.cacheQuotaBytes),
      );
      debugPrint(
        'ARTWORK_PERF full_download=${jsonEncode(report['full_download'])}',
      );
      final quota = ArtworkService(
        sources,
        directory: Directory('${root.path}/cache'),
        cacheQuotaBytes: 1024 * 1024,
      );
      await quota.trim();
      report['trimmed_cache_bytes'] = await quota.cacheBytes();
      expect(report['trimmed_cache_bytes'], lessThanOrEqualTo(1024 * 1024));
      report['peak_server_connections'] = peakConnections;
      quota.dispose();
      binding.reportData = {...report, ...?binding.reportData};
      debugPrint('ARTWORK_PERF report=${jsonEncode(report)}');
    } finally {
      WidgetsBinding.instance.removeTimingsCallback(timings);
      art.dispose();
      await plugin.dispose();
      await server.close(force: true);
      // The independent benchmark package owns all of these temporary files.
    }
  }, timeout: const Timeout(Duration(minutes: 15)));
}
