import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/assistant/conversation/conversation_coordinator.dart';
import 'package:openplayx/assistant/plugins/external/remote_downloads.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/models/text_model.dart';
import 'package:openplayx/presentation/assistant/ai_chat_view.dart';
import 'package:openplayx/presentation/assistant/controllers/ai_chat_controller.dart';
import 'package:openplayx/presentation/assistant/state/ai_results.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_result_cards.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/media/media_shelf.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/fake_sources.dart';
import '../support/library_test_helpers.dart';
import '../support/preview_library.dart';
import '../support/tv_remote_audit.dart';
import 'conversation_test.dart' show FakeModel;

const _output = String.fromEnvironment('OPX_PREVIEW_DIR');
const _font = String.fromEnvironment('OPX_PREVIEW_FONT');

/// Never reaches the network.
class _NoArtwork extends ArtworkService {
  _NoArtwork(super.sources);
  final requested = <Uri?>[];
  @override
  ArtworkLoad acquire(ArtworkDescriptor artwork) {
    requested.add(artwork.remote);
    return ArtworkLoad.unmanaged(
      Future.error(PluginException('invalidArtwork', 'none')),
    );
  }

  @override
  File? cachedFile(ArtworkDescriptor artwork) => null;
}

/// A chat with one scripted reply and the cards below it.
class ResultChat {
  ResultChat(this.tester) {
    addTearDown(library.close);
    addTearDown(sources.dispose);
  }

  final WidgetTester tester;
  final library = LibraryService(sqlite3.openInMemory(), startSync: false);
  final sources = Sources();
  late final artwork = _NoArtwork(sources);
  final registry = ToolRegistry();
  final played = <(String, bool)>[];
  final files = <String>[];
  final searched = <AiFailedSource>[];
  final boundary = GlobalKey();
  RemoteDownloads? downloads;
  final entries = <SourceEntry>[];
  var openedTools = 0, sourcesAdded = 0, rechecked = 0;
  late final ConversationCoordinator coordinator;
  late final AiChatController controller;

  /// A title with one file per entry of [versions].
  String film(String title, List<String> versions) {
    final id = library.register(
      SourceEntry(
        ResourceRef('s', '/${versions.first}'),
        versions.first,
        isFolder: false,
      ),
    );
    library.db.execute('UPDATE media SET title=? WHERE id=?', [title, id]);
    for (final name in versions.skip(1)) {
      library.db.execute(
        'INSERT INTO resources(id,media_id,source,item,name,size) VALUES (?,?,?,?,?,?)',
        ['r-$name', id, 's', '/$name', name, 382 << 20],
      );
      library.repository.insertLocator('s', '/$name', 'r-$name');
    }
    addToLibrary(library, id);
    return id;
  }

  void watch(String media, String name, int minutes, int total) {
    final resource = library
        .versionList(media)
        .firstWhere((v) => v.name == name)
        .id;
    library.saveProgress(
      resource,
      library.beginSession(resource),
      Duration(minutes: minutes),
      Duration(minutes: total),
    );
  }

  void tool(String name, FutureOr<Map<String, dynamic>> Function() result) =>
      registry.register(
        RegisteredTool(name, name, const {
          'query': ToolField('string'),
        }, (_) async => await result()),
      );

  Future<void> start({
    required List<String> calls,
    required String reply,
    Size size = const Size(402, 874),
    bool television = false,
    String question = '找一部电影',
    bool settle = true,
    ThemeMode mode = ThemeMode.dark,
    ModelFailure? failure,
  }) async {
    await open(
      calls: calls,
      reply: reply,
      size: size,
      television: television,
      mode: mode,
      failure: failure,
    );
    unawaited(coordinator.send(question, toolsEnabled: true));
    if (settle) await tester.pumpAndSettle();
  }

  /// The chat before the first question.
  Future<void> open({
    required List<String> calls,
    required String reply,
    Size size = const Size(402, 874),
    bool television = false,
    ThemeMode mode = ThemeMode.dark,
    ModelFailure? failure,
    Future<void>? thinking,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    final store = AssistantStore(db, configuration: sqlite3.openInMemory());
    await store.saveConfig(
      const AssistantConfig(usePlatform: true, cloudAllowed: true),
      '',
    );
    var round = 0;
    coordinator = ConversationCoordinator(
      store: store,
      gateway: ToolGateway(registry),
      model: () async => FakeModel((_) async* {
        if (round++ == 0) {
          await thinking;
          for (final name in calls) {
            yield ModelToolDelta(
              ModelToolCall('call-$name', name, '{"query":"Sintel"}'),
            );
          }
          yield const ModelCompleted('toolCalls');
        } else {
          if (failure != null) throw failure;
          yield ModelTextDelta(reply);
          yield const ModelCompleted('stop');
        }
      }),
      context: () => const {},
    );
    addTearDown(coordinator.dispose);
    controller = AiChatController(coordinator);
    addTearDown(controller.dispose);
    await tester.runAsync(() => loadPreviewFonts(_font));
    await tester.pumpWidget(
      RepaintBoundary(
        key: boundary,
        child: AppExperience(
          television: television,
          child: OpenPlayXApp(
            appearance: AppThemeController(
              initialMode: mode,
              initialLanguage: 'zh-Hans',
            ),
            home: Scaffold(
              body: AiChatView(
                coordinator: coordinator,
                controller: controller,
                toolsEnabled: () => true,
                onSettings: () {},
                onOpenTools: (_) => openedTools++,
                resultActions: AiResultActions(
                  library: library,
                  artwork: artwork,
                  sourceName: (id) => id == 's' ? '客厅 NAS' : null,
                  play: (version, {fromBeginning = false}) async =>
                      played.add((version.name, fromBeginning)),
                  downloads: downloads,
                  playEntry: (entry) async => entries.add(entry),
                  addSource: () async => sourcesAdded++,
                  recheckService: (_) async => rechecked++,
                  playFile: (file) async => files.add('${file['ref']}'),
                  searchSource: (source) async {
                    searched.add(source);
                    return [
                      {'ref': 'ref-1', 'title': 'Sintel.mkv', 'source_id': 's'},
                    ];
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> shot(String name) async {
    expect(tester.takeException(), isNull);
    if (_output.isEmpty) return;
    await tester.runAsync(() async {
      final render =
          boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await render.toImage();
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      await Directory(_output).create(recursive: true);
      await File('$_output/$name.png')
          .writeAsBytes(bytes!.buffer.asUint8List());
      image.dispose();
    });
  }
}

const blenderVideos = {
  'results': [
    {
      'title': 'CHARGE - Blender Open Movie',
      'url': 'https://www.youtube.com/watch?v=UXqq0ZvbOnk',
      'duration': 263,
      'view_count': 2600000,
    },
    {
      'title': 'Spring - Blender Open Movie',
      'url': 'https://www.youtube.com/watch?v=WhWc3b3KhnY',
      'duration': 464,
      'view_count': 11100000,
    },
    {
      'title': 'Sprite Fright',
      'url': 'https://studio.blender.org/films/sprite-fright/',
    },
  ],
};

void main() {
  List<MethodCall> captureLaunches() {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    return calls;
  }

  for (final (size, mode) in const [
    (Size(402, 874), ThemeMode.dark),
    (Size(402, 874), ThemeMode.light),
    (Size(834, 1194), ThemeMode.dark),
    (Size(834, 1194), ThemeMode.light),
    (Size(1280, 800), ThemeMode.dark),
    (Size(1280, 800), ThemeMode.light),
  ]) {
    final look = '${size.width.toInt()}-${mode.name}';
    testWidgets('library first, then the web: $look', (tester) async {
      final launches = captureLaunches();
      final chat = ResultChat(tester);
      final id = chat.film('Sintel', ['Sintel.2010.1080p.mkv']);
      chat
        ..tool(
          'search_media',
          () => {
            'library': [
              {'media_id': id, 'title': 'Sintel'},
            ],
          },
        )
        ..tool('mcp_abc123_search_videos', () => blenderVideos);
      await chat.start(
        calls: ['search_media', 'mcp_abc123_search_videos'],
        reply: '片库里有《Sintel》，可以直接看。网上还有几部：',
        question: '从网上找几部 Blender 的开源短片',
        size: size,
        mode: mode,
      );
      await chat.shot('results-$look');

      final play = find.byKey(ValueKey('ai-play-$id'));
      final row = find.byKey(
        const ValueKey('ai-web-https://www.youtube.com/watch?v=UXqq0ZvbOnk'),
      );
      expect(tester.getTopLeft(play).dy, lessThan(tester.getTopLeft(row).dy));
      expect(find.text('去 YouTube 看'), findsNWidgets(2));
      expect(find.text('去 studio.blender.org 看'), findsOneWidget);
      // The App's own buttons act without another request to the model.
      await tester.tap(play);
      await tester.pumpAndSettle();
      expect(chat.played, [('Sintel.2010.1080p.mkv', false)]);

      expect(find.text('刚刚打开过'), findsNothing);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(launches, isNotEmpty);
      expect(find.byType(Dialog), findsNothing);
      expect(find.text('刚刚打开过'), findsOneWidget);
      expect(chat.coordinator.turns, hasLength(1));
      expect(
        chat.artwork.requested.whereType<Uri>().map((u) => u.host).toSet(),
        {'i.ytimg.com'},
      );
      await chat.shot('opened-$look');
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('long results leave the answer and the first card in view', (
    tester,
  ) async {
    final chat = ResultChat(tester);
    final id = chat.film('Sintel', ['Sintel.mkv']);
    final found = Completer<void>();
    chat
      ..tool(
        'search_media',
        () => {
          'library': [
            {'media_id': id, 'title': 'Sintel'},
          ],
        },
      )
      ..tool('mcp_abc123_web_search', () async {
        await found.future;
        return {
          'results': [
            for (var i = 0; i < 8; i++)
              {'title': 'Page $i', 'url': 'https://example.com/$i'},
            for (var i = 0; i < 4; i++)
              {'title': 'Video $i', 'url': 'https://youtu.be/UXqq0ZvbOn$i'},
          ],
        };
      });
    await chat.start(
      calls: ['search_media', 'mcp_abc123_web_search'],
      reply: '片库里有《Sintel》，网上还有几部：',
      size: const Size(402, 700),
      settle: false,
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.byType(AiResultPlaceholder), findsOneWidget);
    found.complete();
    await tester.pumpAndSettle();
    await chat.shot('long-results');
    final view = tester.getRect(find.byType(CustomScrollView).first);
    final position = tester
        .state<ScrollableState>(
          find
              .descendant(
                of: find.byType(CustomScrollView),
                matching: find.byType(Scrollable),
              )
              .first,
        )
        .position;
    expect(position.extentAfter, greaterThan(80));
    final answer = tester.getRect(find.textContaining('网上还有几部').first);
    final play = tester.getRect(find.byKey(ValueKey('ai-play-$id')));
    expect(answer.top, greaterThanOrEqualTo(view.top));
    expect(play.bottom, lessThanOrEqualTo(view.bottom));
    // The next question is followed again.
    unawaited(chat.coordinator.send('谢谢', toolsEnabled: true));
    await tester.pumpAndSettle();
    expect(position.extentAfter, lessThan(1));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('versions keep their own progress', (tester) async {
    final chat = ResultChat(tester);
    final id = chat.film('Tears of Steel', [
      'Tears.of.Steel.1080p.mkv',
      'Tears.of.Steel.720p.mkv',
    ]);
    chat
      ..watch(id, 'Tears.of.Steel.1080p.mkv', 5, 12)
      ..tool(
        'progress_query',
        () => {
          'progress': [
            {'media_id': id, 'title': 'Tears of Steel'},
          ],
        },
      );
    await chat.start(calls: ['progress_query'], reply: '有 1 部没看完：');
    expect(find.textContaining('还剩 7 分钟'), findsOneWidget);
    await chat.shot('resume');

    // Goes on with the started version without asking.
    await tester.tap(find.byKey(ValueKey('ai-play-$id')));
    await tester.pumpAndSettle();
    expect(chat.played.single, ('Tears.of.Steel.1080p.mkv', false));

    Future<void> choose(Key key) async {
      await tester.tap(find.byKey(ValueKey('ai-versions-$id')));
      await tester.pumpAndSettle();
      await chat.shot('versions');
      expect(find.textContaining('已看 5 / 12 分钟'), findsOneWidget);
      expect(find.textContaining('未观看'), findsOneWidget);
      await tester.tap(find.byKey(key));
      await tester.pumpAndSettle();
    }

    // The started version is listed first.
    await choose(const ValueKey('ai-version-1'));
    expect(chat.played.last, ('Tears.of.Steel.720p.mkv', false));
    await choose(const ValueKey('ai-version-from-beginning'));
    expect(chat.played.last, ('Tears.of.Steel.1080p.mkv', true));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('asks for the version when none was started', (tester) async {
    final chat = ResultChat(tester);
    final id = chat.film('Sintel', ['Sintel.1080p.mkv', 'Sintel.720p.mkv']);
    chat.tool('media_get', () => {'media_id': id, 'title': 'Sintel'});
    await chat.start(calls: ['media_get'], reply: 'Sintel');
    await tester.tap(find.byKey(ValueKey('ai-play-$id')));
    await tester.pumpAndSettle();
    expect(chat.played, isEmpty);
    expect(find.byKey(const ValueKey('ai-version-1')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('several library titles are posters', (tester) async {
    final chat = ResultChat(tester);
    final films = [
      for (final title in ['Tears of Steel', 'Elephants Dream', 'Sintel'])
        {
          'media_id': chat.film(title, ['$title.mkv']),
          'title': title,
        },
    ];
    chat.tool('library_query', () => {'media': films});
    await chat.start(
      calls: ['library_query'],
      reply: '你的片库里有《Tears of Steel》和《Elephants Dream》。',
    );
    await chat.shot('library');
    expect(find.byType(PosterTile), findsNWidgets(2));
    await tester.tap(find.byType(PosterTile).first);
    await tester.pumpAndSettle();
    expect(chat.played, [('Tears of Steel.mkv', false)]);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'placeholders while searching, suggestions when nothing is found',
    (tester) async {
      final chat = ResultChat(tester);
      final answer = Completer<Map<String, dynamic>>();
      chat.tool('search_media', () => answer.future);
      await chat.start(
        calls: ['search_media'],
        reply: '没有找到匹配内容。',
        settle: false,
      );
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.byType(AiResultPlaceholder), findsOneWidget);
      await chat.shot('searching');
      answer.complete({'library': <Object>[]});
      await tester.pumpAndSettle();
      expect(find.byType(AiResultPlaceholder), findsNothing);
      await chat.shot('nothing');
      await tester.tap(find.text('从网上找几部开源短片'));
      await tester.pumpAndSettle();
      expect(chat.coordinator.turns, hasLength(2));
      // Only the latest answer offers them.
      expect(find.text('换个说法试试：'), findsNothing);
      await tester.pumpWidget(const SizedBox());
      // The chat list defers its scroll to the end by one timer.
      await tester.pump(Duration.zero);
    },
  );

  testWidgets('a source that did not answer can be tried again', (
    tester,
  ) async {
    final chat = ResultChat(tester);
    chat.tool(
      'search_media',
      () => {
        'library': <Object>[],
        'sources': [
          {'source_id': 's', 'error_code': 'sourceUnavailable'},
          {'source_id': 'removed', 'error_code': 'sourceUnavailable'},
        ],
      },
    );
    await chat.start(calls: ['search_media'], reply: '片库里没有。');
    expect(find.textContaining('「客厅 NAS」没有响应'), findsOneWidget);
    await chat.shot('partial');
    await tester.tap(find.text('重试这个来源'));
    await tester.pumpAndSettle();
    expect(chat.searched, [(id: 's', query: 'Sintel')]);
    expect(find.textContaining('「客厅 NAS」没有响应'), findsNothing);
    await tester.tap(find.text('播放'));
    await tester.pumpAndSettle();
    expect(chat.files, ['ref-1']);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('says when the web searches are used up', (tester) async {
    final chat = ResultChat(tester);
    chat.tool(
      'mcp_tavily_web_search',
      () => throw const ToolFailure('quota_exceeded'),
    );
    await chat.start(calls: ['mcp_tavily_web_search'], reply: '暂时不能联网搜索。');
    expect(find.textContaining('今天的联网搜索次数已用完'), findsOneWidget);
    await chat.shot('quota');
    await tester.pumpWidget(const SizedBox());
  });

  for (final mode in const [ThemeMode.dark, ThemeMode.light]) {
    testWidgets('long titles and large text fit: ${mode.name}', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final chat = ResultChat(tester);
      final long = 'The Extraordinarily Long Title of a Film ' * 5;
      final id = chat.film(long, ['${'long.name.' * 20}a.mkv', 'b.mkv']);
      chat
        ..tool('media_get', () => {'media_id': id, 'title': long})
        ..tool(
          'mcp_abc123_search_videos',
          () => {
            'results': [
              {
                'title': long,
                'url': 'https://${'very-long-name.' * 6}example.com/film',
                'duration': 36061,
                'view_count': 1,
              },
              {'title': '', 'url': 'https://vimeo.com/12345'},
            ],
          },
        );
      await chat.start(
        calls: ['media_get', 'mcp_abc123_search_videos'],
        reply: '找到了：',
        size: const Size(320, 700),
        mode: mode,
      );
      await chat.shot('long-${mode.name}');
      final versions = find.byKey(ValueKey('ai-versions-$id'));
      await tester.ensureVisible(versions);
      await tester.pumpAndSettle();
      await tester.tap(versions);
      await tester.pumpAndSettle();
      await chat.shot('long-versions-${mode.name}');
      // Neither site offers stills, so nothing was requested for them.
      expect(chat.artwork.requested, isEmpty);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a failed web search leaves the answer to explain it', (
    tester,
  ) async {
    final chat = ResultChat(tester);
    chat.tool(
      'mcp_tavily_web_search',
      () => throw const ToolFailure('external_unreachable'),
    );
    await chat.start(calls: ['mcp_tavily_web_search'], reply: '现在连不上网络。');
    expect(find.byType(AiResultPlaceholder), findsNothing);
    expect(find.byType(AiResultCards), findsNothing);
    expect(find.text('现在连不上网络。'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('what was found stays when the connection drops afterwards', (
    tester,
  ) async {
    final chat = ResultChat(tester);
    final id = chat.film('Sintel', ['Sintel.mkv']);
    chat.tool(
      'search_media',
      () => {
        'library': [
          {'media_id': id, 'title': 'Sintel'},
        ],
      },
    );
    await chat.start(
      calls: ['search_media'],
      reply: '',
      failure: const ModelFailure('networkError'),
    );
    expect(chat.coordinator.turns.single.error, isNotNull);
    await chat.shot('offline');
    await tester.tap(find.byKey(ValueKey('ai-play-$id')));
    await tester.pumpAndSettle();
    expect(chat.played, [('Sintel.mkv', false)]);
    await tester.pumpWidget(const SizedBox());
  });

  for (final mode in const [ThemeMode.dark, ThemeMode.light]) {
    testWidgets(
      'a television shows a code instead of leaving the App: ${mode.name}',
      (tester) async {
        final launches = captureLaunches();
        final chat = ResultChat(tester);
        final id = chat.film('Sintel', ['Sintel.2010.1080p.mkv']);
        chat
          ..tool(
            'search_media',
            () => {
              'library': [
                {'media_id': id, 'title': 'Sintel'},
              ],
            },
          )
          ..tool('mcp_abc123_search_videos', () => blenderVideos);
        await chat.start(
          calls: ['search_media', 'mcp_abc123_search_videos'],
          reply: '片库里有《Sintel》。网上还有几部：',
          size: const Size(1280, 720),
          television: true,
          mode: mode,
        );
        await chat.shot('tv-${mode.name}');
        // Nothing but the remote: from the input up to the first video.
        final audit = TvRemoteAudit(tester);
        final reached = <String>{};
        Future<bool> walk(String label) async {
          for (final key in [
            for (var i = 0; i < 12; i++) LogicalKeyboardKey.arrowUp,
            for (var i = 0; i < 12; i++) LogicalKeyboardKey.arrowDown,
          ]) {
            final focus = FocusManager.instance.primaryFocus!;
            reached.add(TvRemoteAudit.describe(focus));
            if (reached.last.contains(label)) return true;
            await audit.press(key);
          }
          return false;
        }

        audit.targets().last.requestFocus();
        await audit.settle();
        expect(await walk('播放'), isTrue, reason: '$reached');
        expect(await walk('CHARGE'), isTrue, reason: '$reached');
        await chat.shot('tv-focused-${mode.name}');
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('external-link-code')),
          findsOneWidget,
        );
        expect(find.text('用手机去 YouTube 看'), findsOneWidget);
        expect(launches, isEmpty);
        await chat.shot('tv-code-${mode.name}');
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('external-link-code')), findsNothing);
        expect(find.text('刚刚打开过'), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  testWidgets('a suggestion picked with the remote opens no keyboard', (
    tester,
  ) async {
    final chat = ResultChat(tester);
    final thought = Completer<void>();
    chat.tool('mcp_abc123_search_videos', () => blenderVideos);
    await chat.open(
      calls: ['mcp_abc123_search_videos'],
      reply: '网上有几部：',
      size: const Size(1280, 720),
      television: true,
      thinking: thought.future,
    );
    await tester.pumpAndSettle();
    final remote = TvRemoteAudit(tester);
    bool typing() =>
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorStateOfType<EditableTextState>() !=
        null;
    for (var i = 0; i < 6; i++) {
      if (TvRemoteAudit.describe(remote.focused).contains('从网上找')) break;
      await remote.press(LogicalKeyboardKey.arrowDown);
    }
    await remote.press(LogicalKeyboardKey.select);
    expect(chat.coordinator.busy, isTrue);
    expect(remote.focused, isNotNull);
    expect(typing(), isFalse, reason: 'while it thinks');
    thought.complete();
    await tester.pumpAndSettle();
    await remote.settle();
    expect(find.byType(AiResultCards), findsOneWidget);
    expect(remote.focused, isNotNull);
    expect(typing(), isFalse, reason: 'after the answer');
    await tester.pumpWidget(const SizedBox());
  });
}
