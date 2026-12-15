import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/presentation/shell/navigation/app_destination.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;
import '../support/preview_library.dart';
import '../support/tv_remote_audit.dart';

/// Controls the walk does not press: they leave the page, finish a form, play,
/// or need a native plugin.
const _skipped = [
  '返回',
  '上一级',
  '还剩',
  '导入',
  '开始语音输入',
  '将文件夹加入媒体库',
  'detail-back',
  'detail-play',
  'hero-play',
  'tv-episode',
  '.mkv',
];

/// These pages can be read-only before signing in. Header controls are still
/// reachable with the remote, but nothing in the body takes initial focus.
const _textOnly = ['同步内容', '订阅', '远程访问', 'Relay 连接与诊断'];

/// Opens every page it can find with the remote alone and checks each one.
void main() {
  for (final (tab, pages) in [
    (AppDestination.home, 7),
    (AppDestination.sources, 12),
    (AppDestination.plugins, 2),
    (AppDestination.settings, 20),
  ]) {
    testWidgets('the remote can use every page under ${tab.name}', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.physicalSize = const Size(1920, 1080);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final seeded = await seedPreviewLibrary(tester, '');
      addTearDown(seeded.library.close);
      await tester.pumpWidget(
        AppExperience(
          television: true,
          child: TestApp(
            home: AppShell(
              library: seeded.library,
              sources: PreviewSources(seeded.images),
              backend: FakeBackend(),
            ),
          ),
        ),
      );
      final audit = TvRemoteAudit(tester);
      await audit.settle();
      if (tab != AppDestination.home) {
        await audit.press(LogicalKeyboardKey.arrowLeft);
        for (var i = 0; i < tab.index; i++) {
          await audit.press(LogicalKeyboardKey.arrowDown);
        }
        await audit.press(LogicalKeyboardKey.select);
      }

      final visited = <String>{};
      final problems = <String>[];
      String title() {
        for (final element in find.byType(Text).evaluate()) {
          final text = (element.widget as Text).data;
          if (text != null && ModalRoute.of(element) == audit.route) {
            return text;
          }
        }
        return '';
      }

      Future<void> walk(String path, int depth) async {
        final route = audit.route;
        final name = title();
        // Every source type has its own form under the same title.
        final form = route?.settings.name == 'SourceInstanceForm' ? path : '';
        if (!visited.add(
          '${route.runtimeType} ${route?.settings.name} $name $form',
        )) {
          return;
        }
        final textOnly =
            _textOnly.contains(name) &&
            audit.targets().every(
              (node) =>
                  node.context!.findAncestorWidgetOfExactType<TvPageChrome>() !=
                  null,
            );
        for (final problem in (await audit.page()).toSet()) {
          if (textOnly && problem.startsWith('initial focus')) {
            continue;
          }
          problems.add('$path: $problem');
        }
        for (var i = 0; depth < 6 && i < audit.targets().length; i++) {
          final node = audit.targets()[i];
          final control = TvRemoteAudit.describe(node);
          // The assistant in page headers is the one under its own tab.
          if (_skipped.any(control.contains) || control.startsWith('问问 ')) {
            continue;
          }
          node.requestFocus();
          await audit.settle();
          await audit.press(LogicalKeyboardKey.select);
          if (!(route?.isActive ?? false)) return;
          if (audit.route == route) continue;
          await walk('$path > $control', depth + 1);
          for (var n = 0; n < 4 && audit.route != route; n++) {
            await audit.menu();
          }
          if (audit.route != route) {
            problems.add('$path: no way back from $control');
            return;
          }
        }
      }

      await walk(tab.name, 0);
      debugPrint('${tab.name}: ${visited.length} pages');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 30));
      debugDefaultTargetPlatformOverride = null;
      expect(problems, isEmpty);
      expect(visited.length, greaterThanOrEqualTo(pages));
    }, timeout: const Timeout(Duration(minutes: 5)));
  }
}
