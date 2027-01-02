import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/remote_downloads.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/app_platform.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/fake_download_service.dart';

final _url = Uri.parse('https://www.youtube.com/watch?v=UXqq0ZvbOnk');

ExternalService _service(List<Map<String, dynamic>> defs) => ExternalService(
  id: 'x',
  name: 'x',
  baseUrl: '',
  endpoint: '',
  serverName: '',
  toolDefs: defs,
  available: true,
);

void main() {
  group('tools', () {
    test('are recognised by what they take', () {
      final tools = RemoteDownloadTools.of(_service(downloadToolDefs))!;
      expect(tools.start, 'start_download');
      expect(tools.qualityKey, 'preset');
      expect(tools.defaultQuality, '1080p');
      expect(tools.subtitlesKey, 'subtitles');
      expect(tools.info, 'get_media_info');
      expect(tools.get, 'get_download');
      expect(tools.list, 'list_downloads');
      // Never the one that also deletes files.
      expect(tools.cancel, 'cancel_download');
    });

    test('a service that only takes an address is enough', () {
      final tools = RemoteDownloadTools.of(
        _service([downloadToolDefs[3]..['x'] = 0]),
      )!;
      expect(tools.reports, isFalse);
      expect(tools.info, isNull);
      expect(tools.cancel, isNull);
    });

    test('torrents and tools that need more than an address are not', () {
      Map<String, dynamic> def(String name, String about, List<String> needs) =>
          {
            'name': name,
            'description': about,
            'inputSchema': {
              'properties': {
                for (final n in needs) n: {'type': 'string'},
              },
              'required': needs,
            },
          };
      for (final d in [
        def('start_download', 'Downloads a torrent or magnet link', ['url']),
        def('start_download', 'Starts a plan', ['plan_ref']),
        def('download', 'Downloads', ['url', 'folder']),
      ]) {
        expect(RemoteDownloadTools.of(_service([d])), isNull);
      }
      expect(
        RemoteDownloadTools.of(
          _service([
            {
              ...downloadToolDefs[3],
              'annotations': {'readOnlyHint': true},
            },
          ]),
        ),
        isNull,
      );
    });
  });

  group('offer', () {
    final tools = RemoteDownloadTools.of(_service(downloadToolDefs))!;

    test('the best for most first, then from large to small', () {
      final offer = RemoteDownloadOffer.from(tools, chargeInfo());
      expect(offer.qualities.map((q) => q.id), [
        '1080p',
        '2160p',
        '720p',
        '480p',
      ]);
      expect(offer.preferred, '1080p');
      expect(offer.sizes['720p'], 51244131);
      expect(offer.subtitles, isEmpty);
      expect(offer.refusal, isNull);
    });

    test('qualities that are the same file are offered once', () {
      final offer = RemoteDownloadOffer.from(tools, {
        ...chargeInfo(),
        'available_heights': [720, 480],
      });
      expect(offer.qualities.map((q) => q.id), ['720p', '480p']);
      expect(offer.preferred, '720p');
    });

    test('live streams and playlists are refused', () {
      expect(
        RemoteDownloadOffer.from(tools, chargeInfo(live: 'is_live')).refusal,
        'live_not_supported',
      );
      expect(
        RemoteDownloadOffer.from(tools, const {'kind': 'playlist'}).refusal,
        'playlist_not_supported',
      );
    });
  });

  group('downloads', () {
    late FakeDownloadService service;
    late RemoteDownloads downloads;
    void listener() {}

    setUp(() async {
      service = FakeDownloadService();
      await service.connect();
      downloads = service.open()..addListener(listener);
    });
    tearDown(() {
      downloads.dispose();
      service.dispose();
    });

    Future<void> until(bool Function() reached) async {
      for (var i = 0; !reached(); i++) {
        if (i > 200) fail('Not reached');
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    }

    Future<RemoteDownload> start() async => (await downloads.start(
      _url,
      title: 'CHARGE',
      quality: '1080p',
      subtitles: const ['en'],
      sizes: const {'2160p': 400, '1080p': 200, '720p': 50, '480p': 20},
    )).item;

    test('progress only moves forwards, then the file is found', () async {
      service.sources.tree = {
        'Films': {
          'job': {'CHARGE.mp4': null},
        },
      };
      final item = await start();
      expect(service.calls.first.$2, {
        'url': '$_url',
        'preset': '1080p',
        'subtitles': ['en'],
      });
      expect(item.state, RemoteDownloadState.queued);

      // The picture is complete (100 %), the sound still missing.
      service.progress('job1', 150);
      await until(() => item.state == RemoteDownloadState.running);
      expect(item.fraction, 0.75);
      expect(item.secondsLeft, 5);
      service.progress('job1', 210);
      await until(() => item.done == 210);
      expect(item.fraction, lessThan(1));

      service.progress('job1', 210, phase: 'postprocessing');
      await until(() => item.state == RemoteDownloadState.finishing);
      service.complete('job1');
      await until(() => item.file != null);
      expect(item.file!.ref.id, '/Films/job/CHARGE.mp4');
      // Nothing is asked any more.
      final asked = service.calls.length;
      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(service.calls, hasLength(asked));
    });

    test('a file of another size is not the download', () async {
      service.sources.tree = {
        'job': {'CHARGE.mp4': null},
      };
      final item = await start();
      service.complete('job1');
      (service.jobs['job1']!['files'] as List).last['bytes'] = 99;
      await until(() => item.search == RemoteFileSearch.missing);
      expect(item.file, isNull);
    });

    test('a file out of reach is found after a source changed', () async {
      final item = await start();
      service.complete('job1');
      await until(() => item.search == RemoteFileSearch.missing);
      service.sources.tree = {'CHARGE.mp4': null};
      await downloads.locate(item);
      expect(item.file?.name, 'CHARGE.mp4');
    });

    test('a file is found once its folder is added as a source', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      final folder = await Directory.systemTemp.createTemp('opx-downloads-');
      await Directory('${folder.path}/job').create();
      await File('${folder.path}/job/CHARGE.mp4')
          .writeAsBytes(List.filled(100, 0));
      final configuration = sqlite3.openInMemory();
      final sources = SourceManager(
        configuration: SourceConfigurationService(configuration),
      );
      await sources.load();
      downloads.dispose();
      downloads = RemoteDownloads(
        db: service.db,
        services: service.registry,
        sources: sources,
        call: service.call,
        pollInterval: const Duration(milliseconds: 20),
      )..addListener(() {});
      addTearDown(() async {
        await sources.dispose();
        configuration.close();
        await folder.delete(recursive: true);
      });
      final item = await start();
      service.complete('job1');
      await until(() => item.search == RemoteFileSearch.missing);
      await sources.save(
        SourceConfig(
          id: 'folder',
          kind: SourceKind.local,
          name: 'Downloads',
          address: folder.path,
        ),
        '',
      );
      await until(() => item.file != null);
      expect(item.file!.ref.instanceId, 'folder');
    });

    test('a path that leaves the folder is never followed', () {
      for (final path in ['../a.mp4', '/a.mp4', 'a//b.mp4', r'a\b.mp4', '']) {
        expect(RemoteDownload.isPlainPath(path), isFalse, reason: path);
      }
      expect(RemoteDownload.isPlainPath('a b/c.mp4'), isTrue);
    });

    test('survives a restart of the App', () async {
      await start();
      downloads.dispose();
      service.progress('job1', 100);
      downloads = service.open();
      final item = downloads.items.single;
      expect(item.title, 'CHARGE - Blender Open Movie');
      expect(item.quality, '1080p');
      downloads.addListener(listener);
      await until(() => item.fraction == 0.5);
    });

    test('a job the service forgot is interrupted, and starts again', () async {
      final item = await start();
      service.jobs.clear();
      await until(() => item.state == RemoteDownloadState.interrupted);
      await downloads.again(item);
      expect(item.state.active, isTrue);
      expect(downloads.items, [item]);
      expect(service.calls.last.$2['preset'], '1080p');
    });

    test('no room: the next smaller quality', () async {
      final item = await start();
      service.fail('job1', 'insufficient_space');
      await until(() => item.state == RemoteDownloadState.failed);
      expect(item.error, 'insufficient_space');
      expect(item.smaller, (id: '720p', bytes: 50));
      await downloads.again(item, quality: '720p');
      expect(item.quality, '720p');
      expect(item.error, isNull);
      expect(item.job, 'job2');
    });

    test('cancelling is what the service says', () async {
      final item = await start();
      await downloads.cancel(item);
      expect(item.state, RemoteDownloadState.cancelled);
      expect(service.calls.last.$1, 'cancel_download');
    });

    test('a service that does not answer is asked again later', () async {
      final item = await start();
      service.failures['get_download'] = 'external_unreachable';
      await until(() => item.unreachable);
      expect(item.state.active, isTrue);
      service.failures.clear();
      service.progress('job1', 20);
      await until(() => !item.unreachable);
      expect(item.done, 20);
    });

    test('nobody looks, nothing is asked', () async {
      await start();
      downloads.removeListener(listener);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      final asked = service.calls.length;
      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(service.calls, hasLength(asked));
    });

    test('the list holds what others started, without keeping it', () async {
      await service.call('video', 'start_download', {'url': '$_url'});
      await downloads.refresh();
      expect(downloads.items.single.foreign, isTrue);
      expect(service.db.select('SELECT * FROM remote_downloads'), isEmpty);
    });

    test('which service takes downloads', () async {
      expect(downloads.service?.$1.id, 'video');
      await service.connect(available: false, error: 'unauthorized');
      expect(downloads.service, isNull);
      expect(downloads.unavailable?.status, ExternalServiceStatus.needsAuth);
      await service.registry.remove('video');
      expect(downloads.unavailable, isNull);
      await expectLater(
        downloads.start(_url, title: 'x'),
        throwsA(isA<ToolFailure>()),
      );
    });
  });

  test('Apple devices offer none', () {
    addTearDown(() => AppPlatform.debugOperatingSystem = null);
    for (final (os, offered) in const [
      ('ios', false),
      ('tvos', false),
      ('android', true),
      ('macos', true),
      ('windows', true),
      ('linux', true),
    ]) {
      AppPlatform.debugOperatingSystem = os;
      expect(RemoteDownloads.supported, offered, reason: os);
    }
  });
}
