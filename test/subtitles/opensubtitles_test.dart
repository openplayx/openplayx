import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/speech/recognized_subtitles.dart';
import 'package:openplayx/capabilities/subtitles/online_subtitle_store.dart';
import 'package:openplayx/capabilities/subtitles/opensubtitles_credentials.dart';
import 'package:openplayx/capabilities/subtitles/opensubtitles_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/player/widgets/online_subtitle_panel.dart';
import 'package:openplayx/presentation/settings/opensubtitles_settings_section.dart';
import 'package:sqlite3/sqlite3.dart';

import '../app_test_host.dart';

class _RealHttpOverrides extends HttpOverrides {}

void main() {
  test('OpenSubtitlesConfig defaults to cloud and respects local key', () {
    final settings = <String, String>{};
    OpenSubtitlesConfig config() =>
        OpenSubtitlesConfig.fromSettings((k) => settings[k] ?? '');
    expect(config().usePlatform, isTrue);
    expect(config().configured, isTrue);

    settings[openSubtitlesApiKeySetting] = 'my-key';
    expect(config().usePlatform, isFalse);
    expect(config().configured, isTrue);

    settings[openSubtitlesModeKey] = 'cloud';
    expect(config().usePlatform, isTrue);

    settings[openSubtitlesModeKey] = 'local';
    settings[openSubtitlesApiKeySetting] = '';
    expect(config().configured, isFalse);
  });

  test('OpenSubtitlesTransport searches, downloads, and maps quota errors', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));

    var downloadStatus = 200;
    server.listen((req) async {
      if (req.method == 'GET' && req.uri.path == '/api/v1/subtitles') {
        expect(req.headers.value('api-key'), 'test-key');
        expect(req.headers.value('user-agent'), OpenSubtitlesTransport.userAgent);
        // Canonical alphabetical order & lowercase query.
        expect(req.uri.query, 'languages=en&query=fight+club');
        req.response
          ..statusCode = 200
          ..headers.contentType = ContentType.json
          ..write(
            jsonEncode({
              'data': [
                {
                  'id': '12004658',
                  'attributes': {
                    'subtitle_id': '12004658',
                    'language': 'en',
                    'download_count': 253,
                    'hd': true,
                    'release': 'Fight.Club.1999.2160p.BluRay',
                    'files': [
                      {
                        'file_id': 12883653,
                        'file_name': 'Fight.Club.1999.en.srt',
                      },
                    ],
                  },
                },
              ],
            }),
          );
        await req.response.close();
        return;
      }
      if (req.method == 'POST' && req.uri.path == '/api/v1/download') {
        if (downloadStatus == 406) {
          req.response
            ..statusCode = 406
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'message': 'quota reached'}));
          await req.response.close();
          return;
        }
        final body = jsonDecode(await utf8.decoder.bind(req).join()) as Map;
        expect(body['file_id'], 12883653);
        req.response
          ..statusCode = 200
          ..headers.contentType = ContentType.json
          ..write(
            jsonEncode({
              'link': 'http://127.0.0.1:${server.port}/files/fight.srt',
              'file_name': 'Fight.Club.1999.en.srt',
              'remaining': 4,
            }),
          );
        await req.response.close();
        return;
      }
      if (req.method == 'GET' && req.uri.path == '/files/fight.srt') {
        req.response
          ..statusCode = 200
          ..write('1\n00:00:01,000 --> 00:00:03,000\nHello world\n');
        await req.response.close();
        return;
      }
      req.response.statusCode = 404;
      await req.response.close();
    });

    final transport = HttpOverrides.runWithHttpOverrides(
      () => OpenSubtitlesTransport(
        'test-key',
        directBase: Uri.parse('http://127.0.0.1:${server.port}/api/v1'),
      ),
      _RealHttpOverrides(),
    );
    addTearDown(transport.close);

    final results = await transport.search(
      query: 'Fight Club',
      languages: 'EN',
    );
    expect(results, hasLength(1));
    expect(results.first.fileId, 12883653);
    expect(results.first.hd, isTrue);

    final dl = await transport.requestDownload(12883653);
    expect(dl.remaining, 4);
    final tempDir = await Directory.systemTemp.createTemp('opx_sub_test_');
    addTearDown(() => tempDir.delete(recursive: true));
    final fileUri = await transport.downloadToFile(dl, targetDir: tempDir);
    expect(File.fromUri(fileUri).readAsStringSync(), contains('Hello world'));

    downloadStatus = 406;
    await expectLater(
      () => transport.requestDownload(12883653),
      throwsA(
        isA<PluginException>().having((e) => e.code, 'code', 'quotaExceeded'),
      ),
    );
  });

  testWidgets('OpenSubtitlesSettingsSection verifies before saving custom key', (
    tester,
  ) async {
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    var allow = false;
    await tester.pumpWidget(
      TestApp(
        home: Scaffold(
          body: OpenSubtitlesSettingsSection(
            library: library,
            verifyApiKey: (key) async {
              expect(key, 'custom-os-key');
              if (!allow) throw StateError('rejected');
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('opensubtitles-configure')));
    await tester.pumpAndSettle();

    final input = find.descendant(
      of: find.byKey(const ValueKey('opensubtitles-api-key')),
      matching: find.byType(EditableText),
    );
    await tester.enterText(input, 'custom-os-key');
    await tester.tap(find.byKey(const ValueKey('opensubtitles-save')));
    await tester.pumpAndSettle();
    expect(library.metadata.setting(openSubtitlesModeKey), isEmpty);

    allow = true;
    await tester.tap(find.byKey(const ValueKey('opensubtitles-save')));
    await tester.pumpAndSettle();
    expect(library.metadata.setting(openSubtitlesModeKey), 'local');
    expect(library.metadata.setting(openSubtitlesApiKeySetting), 'custom-os-key');
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('OnlineSubtitlePanel searches and applies downloaded subtitle', (
    tester,
  ) async {
    final transport = _FakeOpenSubtitlesTransport();
    Uri? appliedUri;
    var closed = false;

    await tester.pumpWidget(
      TestApp(
        home: Scaffold(
          backgroundColor: Colors.black,
          body: OnlineSubtitlePanel(
            transport: transport,
            initialQuery: 'Inception',
            onApplySubtitle: (uri, label) async {
              appliedUri = uri;
              return true;
            },
            close: () => closed = true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Inception.2010.1080p'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('online-sub-item-777')));
    await tester.pumpAndSettle();

    expect(appliedUri, Uri.file('/tmp/inception.srt'));
    expect(closed, isTrue);
  });

  test('OnlineSubtitleStore persists subtitles in library storage and bindings', () async {
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    final rootDir = await Directory.systemTemp.createTemp('opx_lib_sub_');
    addTearDown(() => rootDir.delete(recursive: true));
    const ref = ResourceRef('local-source', '/movies/inception.mkv');
    const item = OpenSubtitlesResult(
      subtitleId: '1',
      fileId: 9001,
      fileName: 'inception.zh.srt',
      release: 'Inception.2010.BluRay',
      language: 'zh-cn',
    );
    final download = OpenSubtitlesDownload(
      link: Uri.parse('https://example.invalid/inception.zh.srt'),
      fileName: 'inception.zh.srt',
    );

    expect(OnlineSubtitleStore.findExisting(library, ref, 9001), isNull);

    final saved = await OnlineSubtitleStore.save(
      library: library,
      ref: ref,
      item: item,
      download: download,
      bytes: utf8.encode('1\n00:00:01,000 --> 00:00:03,000\n你好\n'),
      rootDir: rootDir,
    );
    expect(saved.backend, OnlineSubtitleStore.backendId);
    expect(saved.path, contains('/subtitles/online/'));
    expect(File(saved.path).readAsStringSync(), contains('你好'));

    final cached = OnlineSubtitleStore.findExisting(library, ref, 9001);
    expect(cached, isNotNull);
    expect(cached!.bindingId, saved.bindingId);

    final listed = recognizedSubtitles(library.db, ref);
    expect(listed, hasLength(1));
    expect(listed.first.bindingId, saved.bindingId);
    expect(listed.first.modelId, 'Inception.2010.BluRay');
  });
}

class _FakeOpenSubtitlesTransport extends OpenSubtitlesTransport {
  _FakeOpenSubtitlesTransport() : super('fake-key');

  @override
  Future<List<OpenSubtitlesResult>> search({
    String? query,
    int? tmdbId,
    int? parentTmdbId,
    int? imdbId,
    int? seasonNumber,
    int? episodeNumber,
    int? year,
    String? languages,
    String? type,
    int page = 1,
  }) async => const [
    OpenSubtitlesResult(
      subtitleId: '1',
      fileId: 777,
      fileName: 'inception.srt',
      release: 'Inception.2010.1080p',
      language: 'en',
      downloadCount: 99,
      hd: true,
    ),
  ];

  @override
  Future<OpenSubtitlesDownload> requestDownload(
    int fileId, {
    String? subFormat,
  }) async => OpenSubtitlesDownload(
    link: Uri.parse('https://example.invalid/inception.srt'),
    fileName: 'inception.srt',
    remaining: 4,
  );

  @override
  Future<Uri> downloadToFile(
    OpenSubtitlesDownload download, {
    Directory? targetDir,
  }) async => Uri.file('/tmp/inception.srt');
}
