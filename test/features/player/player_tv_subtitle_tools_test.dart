import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/data/configuration/server_environment.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_ui_state.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/remote_select.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../capabilities/subtitles/subtitle_alignment_test.dart' show fixture;
import '../../support/temp_paths.dart';
import 'player_page_test.dart' show FakeBackend;
import 'subtitle_alignment_controller_test.dart' show Backend;

const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;
const _up = LogicalKeyboardKey.arrowUp;
const _down = LogicalKeyboardKey.arrowDown;
const _ok = LogicalKeyboardKey.select;
const _back = LogicalKeyboardKey.goBack;

const _online = 'open-online-subtitles';
const _align = 'open-subtitle-alignment';
const _scope = 'subtitle-scope';
const _query = 'online-subtitles-query';

// The player keeps downloads in one directory of the system, which tests that
// run at the same time share.
final _file = 'tv_tools_$pid.srt';

/// OpenSubtitles as the player's own transport sees it.
class _Http extends HttpOverrides implements HttpClient {
  final searches = <String>[];
  final downloads = <int>[];
  int results = 12;
  bool fails = false;
  @override
  int? maxConnectionsPerHost;

  @override
  HttpClient createHttpClient(SecurityContext? context) => this;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    if (!url.path.endsWith('/subtitles')) {
      return _Request(200, utf8.encode(fixture()));
    }
    searches.add(url.queryParameters['query'] ?? '');
    if (fails) return _Request(403, utf8.encode('{}'));
    return _Request(
      200,
      utf8.encode(
        jsonEncode({
          'data': [
            for (var i = 0; i < results; i++)
              {
                'id': '$i',
                'attributes': {
                  'language': 'en',
                  'release': 'Release $i',
                  'download_count': 9,
                  'files': [
                    {'file_id': 700 + i, 'file_name': 'tv_tools_$i.srt'},
                  ],
                },
              },
          ],
        }),
      ),
    );
  }

  @override
  Future<HttpClientRequest> postUrl(Uri url) async => _Request(
    200,
    utf8.encode(
      jsonEncode({
        'link': 'https://files.example.test/file',
        'file_name': _file,
        'remaining': 3,
      }),
    ),
    onBody: (body) => downloads.add(
      (jsonDecode(utf8.decode(body)) as Map<String, dynamic>)['file_id'] as int,
    ),
  );

  @override
  void close({bool force = false}) {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Request implements HttpClientRequest {
  _Request(this.status, this.bytes, {this.onBody});
  final int status;
  final List<int> bytes;
  final void Function(List<int>)? onBody;
  @override
  bool followRedirects = true;
  @override
  int maxRedirects = 5;
  @override
  final HttpHeaders headers = _Headers();
  @override
  void add(List<int> data) => onBody?.call(data);
  @override
  Future<HttpClientResponse> close() async => _Response(status, bytes);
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
  _Response(this.statusCode, List<int> bytes) : super(Stream.value(bytes));
  @override
  final int statusCode;
  @override
  final HttpHeaders headers = _Headers();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Media as long as the subtitles of [fixture].
class _LongBackend extends Backend {
  @override
  Future<void> open(Uri uri) async {
    await super.open(uri);
    value = const PlayerSnapshot(
      status: PlaybackStatus.playing,
      duration: Duration(seconds: 500),
      canSeek: true,
    );
  }
}

/// Key of the focused row, action or field.
String? _focused() {
  String? found;
  FocusManager.instance.primaryFocus?.context?.visitAncestorElements((e) {
    final widget = e.widget;
    if (widget is TvAction ||
        widget is PlayerMenuRow ||
        widget.key == const Key(_query)) {
      if (widget.key case ValueKey<String>(:final value)) found = value;
    }
    return found == null;
  });
  return found;
}

/// The focused control is on screen and in the panel's window.
void _expectVisible(WidgetTester tester) {
  final context = FocusManager.instance.primaryFocus!.context!;
  final box = context.findRenderObject()! as RenderBox;
  final list =
      Scrollable.of(context, axis: Axis.vertical).context.findRenderObject()!
          as RenderBox;
  final window = list.localToGlobal(Offset.zero) & list.size;
  final center = box.localToGlobal(box.size.center(Offset.zero));
  expect(window.contains(center), isTrue, reason: '$center in $window');
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Lets real file work finish.
Future<void> _io(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 100 && !done(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
  expect(done(), isTrue);
  await _settle(tester);
}

Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(
    key,
    physicalKey: key == _back ? PhysicalKeyboardKey.escape : null,
  );
  await _settle(tester);
}

/// Presses [key] until [target] has the focus.
Future<void> _moveTo(
  WidgetTester tester,
  String target, {
  LogicalKeyboardKey key = _down,
}) async {
  final path = <String?>[];
  for (var i = 0; i < 40; i++) {
    if (_focused() == target) return _expectVisible(tester);
    path.add(_focused());
    await _press(tester, key);
  }
  fail('$target is out of reach: $path');
}

bool _shows(String key) => find.byKey(ValueKey(key)).evaluate().isNotEmpty;
bool _panel(PlayerPanel panel) => _shows('tv-panel-scope-${panel.name}');

Future<void> _openPlayer(
  WidgetTester tester,
  FakeBackend backend, {
  LibraryService? library,
}) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(1280, 720);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    AppExperience(
      television: true,
      child: TestApp(
        home: RemoteSelectAsEnter(
          child: TvFocusGuard(
            child: PlayerPage(
              backend: backend,
              libraryService: library,
              pickMedia: () async =>
                  LocalMedia(Uri.file('/demo.mp4'), 'demo.mp4'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.state<PlayerPageState>(find.byType(PlayerPage)).openFile();
  // Tracking resolves the local path with real file IO.
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 100)),
  );
  await _settle(tester);
}

/// Opens a panel from its button in the control bar.
Future<void> _open(WidgetTester tester, String control) async {
  if (!_shows('tv-player-$control')) await _press(tester, _down);
  tester
      .widget<TvAction>(find.byKey(ValueKey('tv-player-$control')))
      .focusNode!
      .requestFocus();
  await tester.pump();
  await _press(tester, _ok);
}

Future<void> _end(WidgetTester tester) async {
  // Saving the choice is real database work.
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 100)),
  );
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 20));
}

void _bind(LibraryService library, String id, String path) {
  library.db
    ..execute('INSERT INTO media_artifacts VALUES (?,?,?,?,?,?,?)', [
      'a-$id', 't', 'subtitle', path, '$id.srt', 10, 0, //
    ])
    ..execute(
      '''INSERT INTO subtitle_bindings (id,task_id,subtitle_artifact_id,
         resource_source,resource_item,range_start_ms,range_end_ms,partial,
         language,backend,model_id,format,created)
         VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)''',
      [
        id, 't', 'a-$id', '@local', '/demo.mp4', 0, 60000, 0, 'en', //
        'embedded', 'whisper-base-multilingual', 'srt', 1700000000000,
      ],
    );
}

void main() {
  late _Http http;
  setUp(() {
    http = _Http();
    final previous = HttpOverrides.current;
    HttpOverrides.global = http;
    addTearDown(() => HttpOverrides.global = previous);
  });

  testWidgets('tools follow what the player supports', (tester) async {
    await _openPlayer(tester, FakeBackend());
    await _open(tester, 'subtitles');
    expect(_panel(PlayerPanel.subtitles), isTrue);
    expect(_shows(_online), isFalse);
    expect(_shows(_align), isFalse);
    await _end(tester);

    await _openPlayer(tester, Backend());
    await _open(tester, 'subtitles');
    await _moveTo(tester, _online);
    await _moveTo(tester, _align);
    // A television has no files to load.
    expect(find.text('加载本地字幕'), findsNothing);
    await _end(tester);
  });

  testWidgets('search, choose and apply with the remote', (tester) async {
    final backend = Backend();
    await _openPlayer(tester, backend);
    await _open(tester, 'subtitles');
    await _moveTo(tester, _online);
    await _press(tester, _ok);
    expect(_panel(PlayerPanel.onlineSubtitles), isTrue);
    // The title was searched already: the first match has the focus.
    expect(http.searches, ['demo']);
    expect(_focused(), 'online-sub-item-700');
    _expectVisible(tester);

    // Every match, each scrolled into view.
    for (var i = 1; i < 12; i++) {
      await _press(tester, _down);
      expect(_focused(), 'online-sub-item-${700 + i}');
      _expectVisible(tester);
    }
    // Playback updates neither search again nor move the focus.
    await tester.pump(const Duration(seconds: 2));
    expect(http.searches, hasLength(1));
    expect(_focused(), 'online-sub-item-711');

    // Through the languages to the field; the arrows leave it again.
    await _moveTo(tester, _query, key: _up);
    await _press(tester, _right);
    expect(_focused(), 'online-subtitles-search-btn');
    await _press(tester, _left);
    expect(_focused(), _query);
    tester.testTextInput.hide();
    await _press(tester, _ok);
    expect(tester.testTextInput.isVisible, isTrue);
    tester.testTextInput.enterText('Inception');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await _settle(tester);
    expect(http.searches, ['demo', 'inception']);
    expect(_focused(), 'online-sub-item-700');

    await _press(tester, _down);
    await _press(tester, _ok);
    await _io(tester, () => backend.files.isNotEmpty);
    expect(http.downloads, [701]);
    expect(backend.files.single.pathSegments.last, _file);
    File.fromUri(backend.files.single).deleteSync();
    expect(_panel(PlayerPanel.onlineSubtitles), isFalse);
    await _end(tester);
  });

  testWidgets('a language searches again and keeps the focus', (tester) async {
    await _openPlayer(tester, Backend());
    await _open(tester, 'subtitles');
    await _moveTo(tester, _online);
    await _press(tester, _ok);
    await _press(tester, _up);
    final node = FocusManager.instance.primaryFocus;
    expect(node?.context?.findAncestorWidgetOfExactType<TvAction>(), isNotNull);
    await _press(tester, _ok);
    expect(http.searches, hasLength(2));
    expect(FocusManager.instance.primaryFocus, node);
    await _end(tester);
  });

  testWidgets('a failed search can be retried', (tester) async {
    http.fails = true;
    await _openPlayer(tester, Backend());
    await _open(tester, 'subtitles');
    await _moveTo(tester, _online);
    await _press(tester, _ok);
    await _moveTo(tester, 'online-subtitles-retry');
    http.fails = false;
    await _press(tester, _ok);
    expect(_focused(), 'online-sub-item-700');
    await _end(tester);
  });

  testWidgets('Back leaves one level at a time', (tester) async {
    await _openPlayer(tester, Backend());
    await _open(tester, 'subtitles');
    for (final (row, panel) in [
      (_online, PlayerPanel.onlineSubtitles),
      (_align, PlayerPanel.alignment),
    ]) {
      await _moveTo(tester, row);
      await _press(tester, _ok);
      expect(_panel(panel), isTrue);
      await _press(tester, _back);
      expect(_panel(PlayerPanel.subtitles), isTrue);
      expect(_focused(), row);
      _expectVisible(tester);
    }
    await _press(tester, _back);
    expect(_panel(PlayerPanel.subtitles), isFalse);
    expect(_focused(), 'tv-player-subtitles');
    await _end(tester);
  });

  testWidgets('Back returns through the settings menu too', (tester) async {
    await _openPlayer(tester, Backend());
    await _open(tester, 'more');
    await _moveTo(tester, 'playback-menu-subtitles');
    await _press(tester, _ok);
    await _moveTo(tester, _online);
    await _press(tester, _ok);
    expect(_panel(PlayerPanel.onlineSubtitles), isTrue);
    await _press(tester, _back);
    expect(_focused(), _online);
    await _press(tester, _back);
    expect(_panel(PlayerPanel.more), isTrue);
    expect(_focused(), 'playback-menu-subtitles');
    await _press(tester, _back);
    expect(_panel(PlayerPanel.more), isFalse);
    expect(_focused(), 'tv-player-more');
    await _end(tester);
  });

  group('with saved subtitles', () {
    late Directory tmp;
    late LibraryService library;
    late File source, reference;
    setUp(() {
      tmp = Directory.systemTemp.createTempSync('opx-tv-tools-');
      final paths = PathProviderPlatform.instance;
      PathProviderPlatform.instance = TempPaths(tmp.path);
      addTearDown(() => PathProviderPlatform.instance = paths);
      // Its result would belong to the test that asked first.
      ServerEnvironment.resetForTesting();
      addTearDown(ServerEnvironment.resetForTesting);
      library = LibraryService(sqlite3.openInMemory());
      source = File('${tmp.path}/source.srt')..writeAsStringSync(fixture());
      reference = File('${tmp.path}/reference.srt')
        ..writeAsStringSync(fixture(offset: 2500));
    });
    tearDown(() {
      library.close();
      tmp.deleteSync(recursive: true);
    });

    testWidgets('groups are labelled once there are several', (tester) async {
      await _openPlayer(tester, Backend(), library: library);
      await _open(tester, 'subtitles');
      expect(find.text('内嵌字幕'), findsNothing);
      await _end(tester);

      _bind(library, 'b1', source.path);
      await _openPlayer(tester, Backend(), library: library);
      await _open(tester, 'subtitles');
      expect(find.text('内嵌字幕'), findsOneWidget);
      expect(find.text('识别字幕'), findsOneWidget);
      expect(find.text('外部字幕'), findsNothing); // empty
      expect(
        tester.getTopLeft(find.text('内嵌字幕')).dy,
        lessThan(tester.getTopLeft(find.text('识别字幕')).dy),
      );
      await _end(tester);
    });

    testWidgets('OK switches what the choice is remembered for', (
      tester,
    ) async {
      await _openPlayer(tester, Backend(), library: library);
      await _open(tester, 'subtitles');
      await _moveTo(tester, _scope);
      String label() =>
          tester.widget<PlayerMenuRow>(find.byKey(const Key(_scope))).label;
      final before = label();
      await _press(tester, _ok);
      expect(label(), isNot(before));
      expect(_focused(), _scope);
      await _press(tester, _ok);
      expect(label(), before);
      await _end(tester);
    });

    testWidgets('alignment is reached and run with the remote', (tester) async {
      _bind(library, 'b1', source.path);
      _bind(library, 'b2', reference.path);
      final backend = _LongBackend();
      await _openPlayer(tester, backend, library: library);
      final page = tester.state<PlayerPageState>(find.byType(PlayerPage));
      final subtitles = page.controller.subtitles;
      final option = subtitles.state.recognized.firstWhere(
        (o) => o.key.contains('b1'),
      );
      await subtitles.choose(option.key);
      await _settle(tester);
      final other = subtitles.state.recognized.firstWhere(
        (o) => o.key.contains('b2'),
      );
      await _open(tester, 'subtitles');
      await _moveTo(tester, _align);
      await _press(tester, _ok);
      expect(_panel(PlayerPanel.alignment), isTrue);
      // Nothing that needs a file picker.
      expect(_shows('alignment-add'), isFalse);
      expect(_shows('alignment-reference'), isFalse);

      await _moveTo(tester, 'alignment-reference-${other.key}');
      await _press(tester, _ok);
      expect(page.controller.alignment.reference, reference.uri);
      await _moveTo(tester, 'alignment-primary');
      await _press(tester, _ok);
      await _io(tester, () => page.controller.alignment.result != null);
      expect(page.controller.alignment.result!.safe, isTrue);
      await _moveTo(tester, 'alignment-preview');
      await _moveTo(tester, 'alignment-primary');
      expect(page.controller.alignment.applied, isFalse);
      await _press(tester, _ok);
      await _io(tester, () => page.controller.alignment.applied);
      await _end(tester);
    });

    testWidgets('a download is kept in the library and used again', (
      tester,
    ) async {
      await _openPlayer(tester, Backend(), library: library);
      final subtitles = tester
          .state<PlayerPageState>(find.byType(PlayerPage))
          .controller
          .subtitles;
      for (var round = 0; round < 2; round++) {
        await _open(tester, 'subtitles');
        await _moveTo(tester, _online);
        await _press(tester, _ok);
        expect(_focused(), 'online-sub-item-700');
        await _press(tester, _ok);
        await _io(tester, () => !_panel(PlayerPanel.onlineSubtitles));
        final row = library.db.select(
          '''SELECT b.id, a.path FROM subtitle_bindings b
             JOIN media_artifacts a ON a.id = b.subtitle_artifact_id
             WHERE b.task_id = 'opensubtitles:700' ''',
        ).single;
        expect(File(row['path'] as String).readAsStringSync(), fixture());
        expect(subtitles.state.selected?.key, contains(row['id'] as String));
        // The second time costs no download.
        expect(http.downloads, [700]);
      }
      await _end(tester);
    });

    testWidgets('the subtitle to align is chosen with the remote', (
      tester,
    ) async {
      _bind(library, 'b1', source.path);
      await _openPlayer(tester, Backend(), library: library);
      final subtitles = tester
          .state<PlayerPageState>(find.byType(PlayerPage))
          .controller
          .subtitles;
      await _open(tester, 'subtitles');
      await _moveTo(tester, _align);
      await _press(tester, _ok);
      final dropdown = tester.element(
        find.byKey(const Key('alignment-source')),
      );
      bool inDropdown() {
        var inside = false;
        FocusManager.instance.primaryFocus?.context?.visitAncestorElements((e) {
          inside = e == dropdown;
          return !inside;
        });
        return inside;
      }

      for (var i = 0; i < 8 && !inDropdown(); i++) {
        await _press(tester, _down);
      }
      expect(inDropdown(), isTrue);
      final before = subtitles.state.selected?.key;
      await _press(tester, _ok);
      for (var i = 0; i < 6; i++) {
        await _press(tester, _down);
      }
      await _press(tester, _ok);
      expect(subtitles.state.selected?.key, isNot(before));
      expect(_panel(PlayerPanel.alignment), isTrue);
      expect(inDropdown(), isTrue);
      await _press(tester, _back);
      expect(_panel(PlayerPanel.subtitles), isTrue);
      await _end(tester);
    });
  });

  testWidgets('alignment without a reference says so; manual offset works', (
    tester,
  ) async {
    final backend = Backend();
    await _openPlayer(tester, backend);
    await _open(tester, 'subtitles');
    await _moveTo(tester, _align);
    await _press(tester, _ok);
    expect(find.textContaining('参考字幕'), findsWidgets);
    // From the first tab, which has the focus, to the second.
    await _press(tester, _right);
    await _press(tester, _ok);
    await _moveTo(tester, 'alignment-delay--1');
    await _press(tester, _right);
    expect(_focused(), 'alignment-delay-1');
    await _press(tester, _ok);
    expect(backend.subtitleDelays.last, const Duration(milliseconds: 250));
    expect(_focused(), 'alignment-delay-1');
    await _end(tester);
  });
}
