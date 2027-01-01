import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/subtitles/opensubtitles_credentials.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/server_environment.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../../app_test_host.dart';
import '../../support/shown_controls.dart';
import '../../support/temp_paths.dart';
import 'subtitle_alignment_controller_test.dart' show Backend;

/// Records what is asked of OpenSubtitles and finds nothing.
class _Http extends HttpOverrides implements HttpClient {
  final searches = <Uri>[];
  @override
  int? maxConnectionsPerHost;
  @override
  HttpClient createHttpClient(SecurityContext? context) => this;
  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    if (url.path.endsWith('/subtitles')) searches.add(url);
    return _Request();
  }

  @override
  void close({bool force = false}) {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Request implements HttpClientRequest {
  @override
  bool followRedirects = true;
  @override
  final HttpHeaders headers = _Headers();
  @override
  Future<HttpClientResponse> close() async => _Response();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Headers implements HttpHeaders {
  @override
  void set(String name, Object value, {bool preserveHeaderCase = false}) {}
  @override
  String? value(String name) => null;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Response extends StreamView<List<int>> implements HttpClientResponse {
  _Response() : super(Stream.value(utf8.encode('{"data":[]}')));
  @override
  final int statusCode = 200;
  @override
  final HttpHeaders headers = _Headers();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  // The separate window of the desktop gets no library from its host and opens
  // the one on disk by itself (OPENP-413).
  // An episode that was not scanned is known to its server only (OPENP-471).
  for (final scanned in [true, false])
    testWidgets(
      'a player that opens the library itself searches by its ids, '
      '${scanned ? 'scanned' : 'not scanned'}',
      (tester) async {
        final directory = Directory.systemTemp.createTempSync(
          'opx-window-subs-',
        );
        final paths = PathProviderPlatform.instance;
        PathProviderPlatform.instance = TempPaths(directory.path);
        ServerEnvironment.resetForTesting();
        final http = _Http(), previous = HttpOverrides.current;
        HttpOverrides.global = http;
        addTearDown(() {
          HttpOverrides.global = previous;
          ServerEnvironment.resetForTesting();
          PathProviderPlatform.instance = paths;
          directory.deleteSync(recursive: true);
        });
        const episode = ResourceRef('server', 'e2');
        var asked = 0;
        await tester.runAsync(() async {
          final library = await LibraryService.open();
          if (scanned)
            for (final info in const [
              SourceMediaInfo(
                id: 's',
                kind: 'series',
                title: 'Show',
                externalIds: {'tmdb': '1396'},
              ),
              SourceMediaInfo(
                id: 'e2',
                kind: 'episode',
                title: 'Part 2',
                parentId: 's',
                season: 1,
                episode: 2,
              ),
            ]) {
              await library.registerAsync(
                SourceEntry(
                  ResourceRef('server', info.id),
                  info.title,
                  isFolder: info.kind == 'series',
                  media: info,
                ),
              );
            }
          library.metadata.setSettings({
            openSubtitlesModeKey: 'local',
            openSubtitlesApiKeySetting: 'key',
          });
          library.close();
        });

        await tester.pumpWidget(TestApp(home: PlayerPage(backend: Backend())));
        await tester.pumpAndSettle();
        final page = tester.state<PlayerPageState>(find.byType(PlayerPage));
        Future<void> until(bool Function() done) async {
          for (var i = 0; i < 100 && !done(); i++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 20)),
            );
            await tester.pump(const Duration(milliseconds: 20));
          }
          expect(done(), isTrue);
        }

        await page.playSelectionShown(
          SourceSelection(
            'file.mkv',
            PlayableStream(
              Uri.parse('http://127.0.0.1:1/video'),
              work: () async {
                asked++;
                return const SourceWork(
                  tmdbId: 62086,
                  seriesTmdbId: 1396,
                  seriesTitle: 'Show',
                  season: 1,
                  episode: 2,
                );
              },
            ),
            ref: episode,
          ),
        );
        await until(() => page.controller.history.session.sessionId != null);
        for (final key in const [
          ValueKey('player-subtitles'),
          Key('open-online-subtitles'),
        ]) {
          page.showControls();
          await tester.pump(const Duration(milliseconds: 300));
          await tester.tap(find.byKey(key));
          await tester.pump(const Duration(milliseconds: 300));
        }
        await until(() => http.searches.length == 2);

        expect({...http.searches.first.queryParameters}..remove('languages'), {
          'parent_tmdb_id': '1396',
          'season_number': '1',
          'episode_number': '2',
        });
        expect(http.searches.last.queryParameters['query'], 'show');
        expect(asked, scanned ? 0 : 1);
        // With the viewer's own key, which is a setting of the library as well.
        expect(http.searches.first.host, 'api.opensubtitles.com');

        await tester.pumpWidget(const SizedBox());
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 200)),
        );
        await tester.pump(const Duration(seconds: 20));
      },
      variant: const TargetPlatformVariant({
        TargetPlatform.macOS,
        TargetPlatform.linux,
      }),
    );
}
