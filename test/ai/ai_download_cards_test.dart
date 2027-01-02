import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/assistant/remote_downloads_page.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_download_sheet.dart';

import '../support/fake_download_service.dart';
import 'ai_result_cards_test.dart' show ResultChat, blenderVideos;

const _charge = 'https://www.youtube.com/watch?v=UXqq0ZvbOnk';
const _looks = [
  (Size(402, 874), ThemeMode.dark),
  (Size(402, 874), ThemeMode.light),
  (Size(834, 1194), ThemeMode.dark),
  (Size(834, 1194), ThemeMode.light),
  (Size(1280, 800), ThemeMode.dark),
  (Size(1280, 800), ThemeMode.light),
];

Finder _key(String key) => find.byKey(ValueKey(key));

void main() {
  late FakeDownloadService service;

  setUp(() => service = FakeDownloadService());

  /// The results of a web search, with [service] connected unless told not to.
  Future<ResultChat> search(
    WidgetTester tester, {
    Size size = const Size(402, 874),
    ThemeMode mode = ThemeMode.dark,
    bool television = false,
    bool connected = true,
    bool offered = true,
  }) async {
    if (connected) await service.connect();
    final chat = ResultChat(tester)
      ..tool('mcp_abc123_search_videos', () => blenderVideos);
    if (offered) {
      final downloads = chat.downloads = service.open();
      addTearDown(service.dispose);
      addTearDown(downloads.dispose);
    }
    await chat.start(
      calls: ['mcp_abc123_search_videos'],
      reply: '网上有这些：',
      question: '从网上找几部 Blender 的开源短片',
      size: size,
      mode: mode,
      television: television,
    );
    return chat;
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.ensureVisible(_key(key));
    await tester.pump();
    await tester.tap(_key(key));
    await settle(tester);
  }

  /// Nobody has to know which tool does the work.
  void namesNoTool() {
    for (final name in ['yt-dlp', 'yt_dlp', 'MCP', 'job1']) {
      expect(find.textContaining(name), findsNothing);
    }
  }

  for (final (size, mode) in _looks) {
    final look = '${size.width.toInt()}-${mode.name}';
    testWidgets('confirm, follow, play: $look', (tester) async {
      final chat = await search(tester, size: size, mode: mode);
      expect(find.text('下载'), findsNWidgets(2));
      expect(_key('ai-download-no-service'), findsNothing);
      await chat.shot('download-1-results-$look');

      await tap(tester, 'ai-download-$_charge');
      expect(find.text('来自 YouTube'), findsOneWidget);
      expect(find.text('推荐，适合大多数屏幕'), findsOneWidget);
      expect(find.text('能访问到文件就能播放'), findsOneWidget);
      expect(find.text('让服务下载 · 约 174.5 MB'), findsOneWidget);
      // Looking costs nothing: nothing was started yet.
      expect(service.calls.map((c) => c.$1), ['get_media_info']);
      await chat.shot('download-2-confirm-$look');

      await tap(tester, 'ai-quality-720p');
      expect(find.text('让服务下载 · 约 48.9 MB'), findsOneWidget);
      await tap(tester, 'ai-download-start');
      expect(find.byType(Dialog), findsNothing);
      expect(service.calls.firstWhere((c) => c.$1 == 'start_download').$2, {
        'url': _charge,
        'preset': '720p',
      });
      expect(find.text('下载《CHARGE - Blender Open Movie》，720p'), findsOneWidget);
      expect(find.text('好的，已交给下载服务。'), findsOneWidget);
      expect(find.text('在下载服务那边排队'), findsOneWidget);
      // The model was not asked, but will know.
      expect(chat.coordinator.turns, hasLength(2));
      expect(chat.coordinator.busy, isFalse);

      service.progress('job1', 84);
      await settle(tester);
      expect(find.text('下载服务正在下载 42%'), findsOneWidget);
      expect(find.textContaining('剩余'), findsOneWidget);
      expect(find.textContaining('关掉 App 也会继续'), findsOneWidget);
      await chat.shot('download-3-running-$look');

      service.sources.tree = {
        'job': {'CHARGE.mp4': null},
      };
      service.complete('job1');
      await settle(tester);
      expect(find.text('可以播放'), findsOneWidget);
      expect(find.textContaining('来源「客厅 NAS」'), findsOneWidget);
      await chat.shot('download-4-ready-$look');
      await tap(tester, 'ai-task-play');
      expect(chat.entries.single.ref.id, '/job/CHARGE.mp4');
      namesNoTool();
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final (size, mode) in _looks.take(2)) {
    testWidgets('what went wrong and what next: ${mode.name}', (tester) async {
      final chat = await search(tester, size: size, mode: mode);
      await tap(tester, 'ai-download-$_charge');
      await tap(tester, 'ai-download-start');

      service.fail('job1', 'insufficient_space');
      await settle(tester);
      expect(find.text('下载服务空间不够'), findsOneWidget);
      expect(find.text('改用 720p · 约 48.9 MB'), findsOneWidget);
      await chat.shot('problem-space-${mode.name}');
      await tap(tester, 'ai-task-quality');
      expect(_key('ai-download-sheet'), findsOneWidget);
      await tap(tester, 'ai-download-dismiss');
      await tap(tester, 'ai-task-smaller');
      expect(service.jobs['job2']!['preset'], '720p');

      service.fail('job2', 'extraction_failed');
      await settle(tester);
      expect(find.text('下载失败'), findsOneWidget);
      expect(find.textContaining('没有从 YouTube 取到视频'), findsOneWidget);
      await chat.shot('problem-failed-${mode.name}');
      namesNoTool();
      await tap(tester, 'ai-task-retry');
      await tap(tester, 'ai-task-cancel');
      expect(find.text('已取消'), findsOneWidget);
      await chat.shot('problem-cancelled-${mode.name}');

      await tap(tester, 'ai-task-again');
      service.failures['get_download'] = 'external_unreachable';
      await settle(tester);
      expect(find.textContaining('暂时连不上下载服务'), findsOneWidget);
      service.failures.clear();
      service.jobs.clear();
      await tester.pump(const Duration(milliseconds: 300));
      await settle(tester);
      expect(find.text('已中断'), findsOneWidget);
      await chat.shot('problem-interrupted-${mode.name}');

      await tap(tester, 'ai-task-again');
      service.complete(service.jobs.keys.single);
      await settle(tester);
      expect(find.text('下载完了，还不能播放'), findsOneWidget);
      await chat.shot('problem-missing-${mode.name}');
      await tap(tester, 'ai-task-add-source');
      expect(chat.sourcesAdded, 1);
      service.sources.tree = {'CHARGE.mp4': null};
      await tap(tester, 'ai-task-locate');
      expect(find.text('可以播放'), findsOneWidget);
      // One card through all of it.
      expect(chat.coordinator.turns, hasLength(2));
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a page that cannot be downloaded says why', (tester) async {
    final chat = await search(tester);
    service.info = chargeInfo(live: 'is_live');
    await tap(tester, 'ai-download-$_charge');
    expect(find.text('下载服务不能下载直播。'), findsOneWidget);
    expect(_key('ai-download-start'), findsNothing);
    expect(_key('ai-download-open'), findsOneWidget);
    await chat.shot('confirm-live');
    await tap(tester, 'ai-download-dismiss');

    service.failures['get_media_info'] = 'external_unreachable';
    await tap(tester, 'ai-download-$_charge');
    expect(find.textContaining('连不上下载服务'), findsOneWidget);
    service.failures.clear();
    service.info = chargeInfo(subtitles: ['de', 'en', 'zh-Hans']);
    await tap(tester, 'ai-download-inspect-again');
    expect(find.textContaining('英语'), findsOneWidget);
    expect(find.textContaining('德语'), findsNothing);
    service.failures['start_download'] = 'queue_full';
    await tap(tester, 'ai-download-start');
    expect(find.textContaining('任务已满'), findsOneWidget);
    await chat.shot('confirm-full');
    service.failures.clear();
    await tap(tester, 'ai-download-start');
    expect(service.calls.last.$1, isNot('get_media_info'));
    expect(find.text('在下载服务那边排队'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a service that only takes an address', (tester) async {
    service = FakeDownloadService(
      tools: [
        {
          'name': 'download',
          'description': 'Downloads a video',
          'inputSchema': {
            'properties': {
              'url': {'type': 'string'},
            },
            'required': ['url'],
          },
        },
      ],
    );
    final chat = await search(tester);
    await tap(tester, 'ai-download-$_charge');
    expect(find.text('由下载服务决定'), findsNWidgets(2));
    expect(find.text('让服务下载'), findsOneWidget);
    await chat.shot('confirm-simple');
    await tester.pumpWidget(const SizedBox());
  });

  for (final mode in [ThemeMode.dark, ThemeMode.light]) {
    testWidgets('no service, or one out of reach: ${mode.name}', (
      tester,
    ) async {
      final chat = await search(tester, mode: mode, connected: false);
      expect(find.text('下载'), findsNothing);
      expect(find.text('没有可用的下载服务'), findsOneWidget);
      await chat.shot('service-none-${mode.name}');
      await tester.tap(find.text('去连接'));
      expect(chat.openedTools, 1);

      await service.connect(available: false, error: 'unauthorized');
      await settle(tester);
      expect(find.text('下载服务需要授权'), findsOneWidget);
      await chat.shot('service-auth-${mode.name}');
      await service.connect(available: false, error: 'unreachable');
      await settle(tester);
      expect(find.text('连不上下载服务'), findsOneWidget);
      await tester.tap(find.text('重试'));
      expect(chat.rechecked, 1);
      await service.connect();
      await settle(tester);
      expect(find.text('下载'), findsNWidgets(2));
      namesNoTool();
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('where downloads are not offered, nothing mentions them', (
    tester,
  ) async {
    final chat = await search(tester, offered: false);
    expect(find.textContaining('下载'), findsNothing);
    await chat.shot('not-offered');
    await tester.pumpWidget(const SizedBox());
  });

  for (final (size, mode) in _looks) {
    final look = '${size.width.toInt()}-${mode.name}';
    testWidgets('the list of downloads: $look', (tester) async {
      await service.call('video', 'start_download', {
        'url': 'https://www.youtube.com/watch?v=WhWc3b3KhnY',
        'preset': '1080p',
      });
      service.jobs['job1']!['title'] = 'Spring - Blender Open Movie';
      service.complete('job1', path: 'Spring.mp4');
      service.sources.tree = {'Spring.mp4': null};
      await service.call('video', 'start_download', {
        'url': _charge,
        'preset': '1080p',
      });
      service.progress('job2', 36);
      final chat = await search(tester, size: size, mode: mode);
      await tester.tap(find.byTooltip('更多'));
      await settle(tester);
      await tester.tap(find.text('远程下载任务'));
      await settle(tester);
      expect(find.byType(RemoteDownloadsPage), findsOneWidget);
      expect(find.text('进行中'), findsOneWidget);
      expect(find.text('已结束'), findsOneWidget);
      expect(find.text('下载服务正在下载 18%'), findsOneWidget);
      await chat.shot('tasks-$look');
      await tap(tester, 'ai-task-play');
      expect(chat.entries.single.name, 'Spring.mp4');
      namesNoTool();
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final mode in [ThemeMode.dark, ThemeMode.light]) {
    testWidgets('with a remote: ${mode.name}', (tester) async {
      final chat = await search(
        tester,
        size: const Size(960, 540),
        television: true,
        mode: mode,
      );
      Future<void> press(LogicalKeyboardKey key) async {
        await tester.sendKeyEvent(key);
        await settle(tester);
      }

      await tester.tap(_key('ai-web-$_charge'));
      await settle(tester);
      expect(find.text('用手机去 YouTube 看'), findsOneWidget);
      await chat.shot('tv-1-choice-${mode.name}');
      await press(LogicalKeyboardKey.arrowDown);
      await press(LogicalKeyboardKey.select);
      expect(find.text('推荐，适合大多数屏幕'), findsOneWidget);
      await chat.shot('tv-2-quality-${mode.name}');
      // The recommended quality has the focus; OK hands it over at once.
      await press(LogicalKeyboardKey.select);
      expect(service.jobs['job1']!['preset'], '1080p');
      service.progress('job1', 84);
      await settle(tester);
      await chat.shot('tv-3-running-${mode.name}');

      // OK pressed once more by accident does not stop it.
      await press(LogicalKeyboardKey.select);
      expect(
        service.calls.map((c) => c.$1),
        isNot(contains('cancel_download')),
      );
      await press(LogicalKeyboardKey.escape);
      service.sources.tree = {'CHARGE.mp4': null};
      service.complete('job1');
      await settle(tester);
      await chat.shot('tv-4-ready-${mode.name}');
      await press(LogicalKeyboardKey.select);
      expect(chat.entries.single.name, 'CHARGE.mp4');
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a television only says where to connect a service', (
    tester,
  ) async {
    final chat = await search(
      tester,
      size: const Size(960, 540),
      television: true,
      connected: false,
    );
    await tester.scrollUntilVisible(
      find.text('没有可用的下载服务'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('在手机或电脑的 OpenPlayX 里连接'), findsOneWidget);
    expect(find.text('去连接'), findsNothing);
    await chat.shot('tv-no-service');
    await tester.pumpWidget(const SizedBox());
  });

  test('subtitles in the language of the App and English', () {
    const offered = ['de', 'en', 'zh-Hant', 'zh-Hans', 'fr'];
    expect(aiDownloadSubtitles(offered, 'zh'), ['zh-Hant', 'en']);
    expect(aiDownloadSubtitles(offered, 'zh_Hans'), ['zh-Hans', 'en']);
    expect(aiDownloadSubtitles(offered, 'zh_Hant'), ['zh-Hant', 'en']);
    expect(aiDownloadSubtitles(offered, 'en'), ['en']);
    expect(aiDownloadSubtitles(const ['de'], 'fr'), isEmpty);
  });
}
