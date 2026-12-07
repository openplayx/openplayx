// scratch: crawl every page with the remote
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;
import '../support/preview_library.dart';
import '../support/tv_remote_audit.dart';

void main() {
  for (final tab in ['home', 'sources', 'plugins', 'settings']) {
    testWidgets('crawl $tab', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      tester.view.physicalSize = const Size(1920, 1080);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final seeded = await seedPreviewLibrary(tester, 'docs/design/tv-redesign/mockup/art');
      await tester.pumpWidget(AppExperience(television: true, child: TestApp(
        home: AppShell(library: seeded.library, sources: PreviewSources(seeded.images), backend: FakeBackend()))));
      final audit = TvRemoteAudit(tester);
      await audit.settle();
      debugPrint('STARTUP focus=${TvRemoteAudit.describe(FocusManager.instance.primaryFocus)} nav=${TvRemoteAudit.inNavigation(FocusManager.instance.primaryFocus!)}');
      if (tab != 'home') {
        await audit.press(LogicalKeyboardKey.arrowLeft);
        for (var i = 0; i < ['home','sources','plugins','settings'].indexOf(tab); i++) {
          await audit.press(LogicalKeyboardKey.arrowDown);
        }
        await audit.press(LogicalKeyboardKey.select);
        await audit.press(LogicalKeyboardKey.arrowRight);
      }
      String signature() {
        final t = audit.targets();
        return t.map(TvRemoteAudit.describe).take(12).join('|');
      }
      final visited = <String>{};
      Future<void> crawl(String path, int depth) async {
        final here = signature();
        if (!visited.add(here)) return;
        final problems = await audit.page();
        debugPrint('PAGE $path targets=${audit.targets().length}');
        for (final p in problems.toSet()) debugPrint('   !! $p');
        final e = tester.takeException();
        if (e != null) debugPrint('   EXC ${e.toString().split('\n').first}');
        if (depth >= 5) return;
        final count = audit.targets().length.clamp(0, 40);
        for (var i = 0; i < count; i++) {
          final list = audit.targets();
          if (i >= list.length) break;
          final name = TvRemoteAudit.describe(list[i]);
          if (name.contains('上一级') || name.contains('返回')) continue;
          list[i].requestFocus();
          await audit.settle();
          await audit.press(LogicalKeyboardKey.select);
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
          await audit.settle();
          tester.takeException();
          if (signature() == here) continue;
          await crawl('$path > $name', depth + 1);
          for (var n = 0; n < 3 && signature() != here; n++) {
            await audit.press(LogicalKeyboardKey.escape);
          }
          tester.takeException();
          if (signature() != here) {
            debugPrint('   ?? "$name" on $path changed the page / no way back');
            if (audit.targets().length < 2) return;
          }
        }
      }
      await crawl(tab, 0);
      debugDefaultTargetPlatformOverride = null;
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 30));
      tester.takeException();
    }, timeout: const Timeout(Duration(minutes: 8)));
  }
}
