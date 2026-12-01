import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_queue_runner.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/library/library_repository.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/features/library/view/home_page.dart';
import 'package:openplayx/features/library/view/media_detail_page.dart';
import 'package:openplayx/features/library/view/media_tiles.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../test/app_test_host.dart';
import '../../test/metadata/metadata_test.dart' show FixtureSources;
import '../../test_integration/support/test_video.dart';

Future<void> seed(List<String> paths) async {
  final db = sqlite3.open(paths[0]), config = sqlite3.open(paths[1]);
  final repo = LibraryRepository.reader(db, config);
  try {
    // All fixture creation is off the UI isolate, too.
    db.execute('PRAGMA foreign_keys=ON');
    db.execute('BEGIN IMMEDIATE');
    config.execute(
      "INSERT INTO file_sources(id,source_id,root,name,enabled,created) VALUES ('benchmark','files','','Benchmark',1,1)",
    );
    db.execute(
      """WITH RECURSIVE n(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM n WHERE i<100000)
      INSERT INTO media SELECT printf('m%06d',i),printf('Benchmark Film %06d',i) FROM n""",
    );
    db.execute(
      "INSERT INTO resources SELECT 'r'||id,id,'files',id,title,1000 FROM media",
    );
    db.execute(
      'INSERT INTO resource_locators SELECT source,item,id FROM resources',
    );
    db.execute(
      "INSERT INTO metadata_state(media_id,fallback_title,association) SELECT id,title,json_object('provider','tmdb','kind','movie','id',id) FROM media",
    );
    db.execute(
      "INSERT INTO metadata_projection SELECT id,json_object('title',title,'kind','movie','year',2020,'overview','Synthetic device benchmark'),'{}' FROM media",
    );
    db.execute('INSERT INTO memberships SELECT id,rowid FROM media');
    db.execute(
      "INSERT INTO evidence SELECT 'benchmark',id,'fixture',1 FROM resources",
    );
    db.execute(
      "INSERT INTO metadata_queue(media_id,state) SELECT id,'completed' FROM media",
    );
    final statement = db.prepare(
      'INSERT INTO artwork_selections VALUES (?,\'poster\',?,0)',
    );
    for (var i = 1; i <= 100000; i++) {
      final id = 'm${i.toString().padLeft(6, '0')}';
      statement.execute([
        id,
        jsonEncode(
          ArtworkDescriptor(
            id: 'poster-$id',
            type: 'poster',
            source: ResourceRef('files', paths[2]),
          ).toJson(),
        ),
      ]);
    }
    statement.dispose();
    db.execute('COMMIT');
  } finally {
    repo.close();
  }
}

Future<void> seedInIsolate(List<String> paths) =>
    Isolate.run(() => seed(paths));

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'Pixel device: 100k library, scroll, metadata, cache, playback and SMB',
    (tester) async {
      final report = <String, dynamic>{
        'items': 100000,
        'mode': const String.fromEnvironment(
          'FLUTTER_BUILD_MODE',
          defaultValue: 'profile',
        ),
        'platform': Platform.operatingSystem,
      };
      final root = await Directory.systemTemp.createTemp(
        'openplayx-device-perf-',
      );
      late LibraryService library;
      var opened = false;
      final sources = FixtureSources(root);
      final frames = <ui.FrameTiming>[];
      void timings(List<ui.FrameTiming> batch) => frames.addAll(batch);
      Future<void> waitFor(
        bool Function() ready, {
        Duration timeout = const Duration(seconds: 60),
      }) async {
        final until = DateTime.now().add(timeout);
        while (!ready()) {
          if (DateTime.now().isAfter(until))
            fail('Device benchmark wait timed out');
          await tester.pump(const Duration(milliseconds: 50));
          await Future<void>.delayed(const Duration(milliseconds: 10));
        }
      }

      Future<T> measure<T>(String name, Future<T> Function() body) async {
        final watch = Stopwatch()..start();
        final value = await body();
        report[name] = watch.elapsedMilliseconds;
        debugPrint('PERF $name=${watch.elapsedMilliseconds}ms');
        return value;
      }

      await tester.pumpWidget(
        TestApp(
          home: const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
        ),
      );
      WidgetsBinding.instance.addTimingsCallback(timings);
      try {
        // A real-sized generated poster; no external artwork service is involved.
        final recorder = ui.PictureRecorder();
        final drawing = Canvas(recorder);
        drawing.drawRect(
          const Rect.fromLTWH(0, 0, 480, 720),
          Paint()
            ..shader = const LinearGradient(
              colors: [Colors.blue, Colors.deepPurple],
            ).createShader(const Rect.fromLTWH(0, 0, 480, 720)),
        );
        final picture = recorder.endRecording();
        final image = await picture.toImage(480, 720);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        image.dispose();
        picture.dispose();
        final poster = File('${root.path}/poster.png');
        await poster.writeAsBytes(bytes!.buffer.asUint8List());
        final dbPath = '${root.path}/library.sqlite3',
            configPath = '${root.path}/configuration.sqlite3';
        library = await measure(
          'open_empty_ms',
          () => LibraryService.openPaths(dbPath, configPath, startSync: false),
        );
        opened = true;
        await measure(
          'seed_100k_ms',
          () => seedInIsolate([dbPath, configPath, poster.path]),
        );
        library.checkExternalChanges();
        final service = library;
        final art = ArtworkService(
          sources,
          directory: Directory('${root.path}/artwork'),
          cacheQuotaBytes: (await poster.length()) * 24,
          retainedLibraryPath: dbPath,
        );
        addTearDown(art.dispose);
        await measure('home_visible_ms', () async {
          await tester.pumpWidget(
            TestApp(
              home: HomePage(
                sources: sources,
                service: service,
                onPlay: (_) {},
                onResume: (_) {},
              ),
            ),
          );
          await waitFor(
            () => find.byType(LibraryPosterTile).evaluate().isNotEmpty,
          );
        });
        final pages = <int>[];
        await measure('sql_100_pages_ms', () async {
          for (var i = 0; i < 100; i++) {
            final watch = Stopwatch()..start();
            final rows = await service.queryAsync(
              contentType: 'movie',
              offset: i * 60,
              limit: 60,
            );
            expect(rows, hasLength(60));
            pages.add(watch.elapsedMilliseconds);
          }
        });
        report['sql_page100_ms'] = pages.last;
        await measure('search_ms', () async {
          expect(
            await service.queryAsync(search: 'Benchmark Film 099999'),
            hasLength(1),
          );
        });
        var fetches = 0;
        await tester.pumpWidget(
          TestApp(
            key: UniqueKey(),
            home: LibraryGridPage(
              title: '100k benchmark',
              service: service,
              posterQuery: true,
              contentType: 'movie',
              fetch: (offset, limit) async {
                fetches++;
                return service.queryAsync(
                  contentType: 'movie',
                  offset: offset,
                  limit: limit,
                );
              },
              tileBuilder: (context, row) => LibraryPosterTile(
                service: service,
                artwork: art,
                media: row,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => MediaDetailPage(
                      service: service,
                      sources: sources,
                      artwork: art,
                      media: row,
                      play: (_, __) async {},
                      resourceLabel: (_) => 'Benchmark fixture',
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await waitFor(
          () => find.byType(LibraryPosterTile).evaluate().isNotEmpty,
        );
        frames.clear();
        final worker = MetadataQueueRunner(
          service,
          sources,
          credentials: () async => null,
        );
        late Future<int> background;
        await binding.watchPerformance(
          () => measure('ui_100_pages_ms', () async {
            background = measure(
              'metadata_full_reconcile_ms',
              () => worker.reconcile(),
            );
            for (var i = 1; i < 100; i++) {
              final scroll = tester.state<ScrollableState>(
                find
                    .descendant(
                      of: find.byType(CustomScrollView).first,
                      matching: find.byType(Scrollable),
                    )
                    .first,
              );
              scroll.position.jumpTo(scroll.position.maxScrollExtent);
              await tester.pump(const Duration(milliseconds: 30));
              await waitFor(
                () =>
                    tester
                        .widget<AdaptiveTileGrid>(find.byType(AdaptiveTileGrid))
                        .itemCount >=
                    (i + 1) * 60,
              );
            }
            await background;
          }),
          reportKey: 'scroll_performance',
        );
        await worker.dispose();
        report['page_fetches'] = fetches;
        expect(fetches, 100);
        final frameDurations =
            frames.map((f) => f.totalSpan.inMicroseconds / 1000).toList()
              ..sort();
        report['scroll_frames'] = {
          'count': frames.length,
          'p50_ms': frameDurations.isEmpty
              ? null
              : frameDurations[frameDurations.length ~/ 2],
          'p95_ms': frameDurations.isEmpty
              ? null
              : frameDurations[(frameDurations.length * .95).floor().clamp(
                  0,
                  frameDurations.length - 1,
                )],
          'over_16_7_ms': frameDurations.where((v) => v > 16.7).length,
          'max_ms': frameDurations.isEmpty ? null : frameDurations.last,
        };
        debugPrint('PERF scroll_frames=${jsonEncode(report['scroll_frames'])}');
        final gridScroll = tester.state<ScrollableState>(
          find
              .descendant(
                of: find.byType(CustomScrollView).first,
                matching: find.byType(Scrollable),
              )
              .first,
        );
        gridScroll.position.jumpTo(0);
        await tester.pump(const Duration(milliseconds: 100));
        await measure('detail_visible_ms', () async {
          await tester.tap(find.byType(LibraryPosterTile).hitTestable().first);
          await waitFor(
            () => find.byType(MediaDetailPage).evaluate().isNotEmpty,
          );
        });
        var artworkIdle = false;
        final artworkWork = art.waitForIdle().then((_) => artworkIdle = true);
        await measure('artwork_drain_ms', () async {
          // Image decoding completes on rendered frames in an integration test.
          await waitFor(() => artworkIdle, timeout: const Duration(minutes: 3));
          await artworkWork;
        });
        report['artwork_quota_bytes'] = art.cacheQuotaBytes;
        await measure('artwork_trim_ms', () => art.trim());
        report['artwork_bytes'] = await art.cacheBytes();
        expect(report['artwork_bytes'], lessThanOrEqualTo(art.cacheQuotaBytes));
        report['rss_bytes'] = ProcessInfo.currentRss;
        report['max_rss_bytes'] = ProcessInfo.maxRss;
        final backend = LibVlcBackend();
        try {
          final video = await createTestVideo(root);
          final duringPlayback = MetadataQueueRunner(
            service,
            sources,
            credentials: () async => null,
          );
          final playbackWork = duringPlayback.reconcile();
          await tester.pumpWidget(
            TestApp(
              home: Scaffold(body: PlayerVideoView(backend: backend)),
            ),
          );
          await tester.pump(const Duration(seconds: 1));
          await measure('playback_open_ms', () => backend.open(video.uri));
          await waitFor(
            () =>
                backend.value.position > const Duration(milliseconds: 500) &&
                backend.value.videoSize != null,
          );
          await measure('playback_pause_ms', () async {
            await backend.pause();
            await waitFor(() => backend.value.status == PlaybackStatus.paused);
          });
          await measure('playback_seek_ms', () async {
            await backend.seek(const Duration(seconds: 4));
            await waitFor(
              () => (backend.value.position.inMilliseconds - 4000).abs() < 1000,
            );
          });
          report['playback_position_ms'] =
              backend.value.position.inMilliseconds;
          await measure('local_progress_write_ms', () async {
            final session = await service.beginSessionAsync('rm100000');
            await service.saveProgressAsync(
              'rm100000',
              session,
              const Duration(seconds: 4),
              const Duration(seconds: 12),
            );
          });
          await playbackWork;
          await duringPlayback.dispose();
        } finally {
          backend.dispose();
        }
        const address = String.fromEnvironment('MOVIE_SMB_ADDRESS');
        if (address.isEmpty)
          fail('MOVIE_SMB_ADDRESS is required for real SMB validation');
        final smb = SmbPlugin(
          const SourceConfig(
            id: 'perf-smb',
            kind: SourceKind.smb,
            name: 'Device SMB test',
            address: address,
            username: String.fromEnvironment('MOVIE_SMB_USER'),
          ),
          const String.fromEnvironment('MOVIE_SMB_PASSWORD'),
          background: true,
        );
        try {
          final first = await measure(
            'smb_first_page_ms',
            () => smb.browse(
              const BrowseRequest(limit: 60),
              CallContext.forInstance('perf-smb'),
            ),
          );
          report['smb_first_page_count'] = first.entries.length;
          var directoryCount = first.entries.length, page = first;
          if (first.nextOffset != null) {
            final next = await measure(
              'smb_next_page_ms',
              () => smb.browse(
                BrowseRequest(offset: first.nextOffset!, limit: 60),
                CallContext.forInstance('perf-smb'),
              ),
            );
            report['smb_next_page_count'] = next.entries.length;
            directoryCount += next.entries.length;
            page = next;
          }
          while (page.nextOffset != null) {
            page = await smb.browse(
              BrowseRequest(offset: page.nextOffset!, limit: 60),
              CallContext.forInstance('perf-smb'),
            );
            directoryCount += page.entries.length;
          }
          report['smb_directory_entries'] = directoryCount;
          expect(directoryCount, 100001);
        } finally {
          await smb.dispose();
        }
        debugPrint('DEVICE_LIBRARY_PERFORMANCE ${jsonEncode(report)}');
        report.addAll(binding.reportData ?? {});
        binding.reportData = report;
      } finally {
        debugPrint('PERF partial_report=${jsonEncode(report)}');
        WidgetsBinding.instance.removeTimingsCallback(timings);
        await tester.pumpWidget(const SizedBox());
        if (opened) library.close();
        await sources.dispose();
        // Process exit also releases any outstanding UI artwork requests.
      }
    },
    timeout: const Timeout(Duration(minutes: 15)),
  );
}
