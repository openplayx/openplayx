import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/data/remote_access/social_sign_in.dart';
import 'package:openplayx/presentation/library/home_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/presentation/sources/add_video_page.dart';
import 'package:sqlite3/sqlite3.dart';

import '../app_test_host.dart';
import 'player/player_page_test.dart' show FakeBackend;
import 'sources/source_flow_test.dart' show MemorySources;

/// Guards the entries a new install offers, on every platform's layout.
void main() {
  const desktop = Size(1267, 707);
  const phone = Size(390, 844);
  const tablet = Size(834, 1112);
  final film = Uri.file('/tmp/first-film.mp4');

  Finder key(String value) => find.byKey(ValueKey(value));

  Future<FakeBackend> launch(
    WidgetTester tester, {
    required TargetPlatform platform,
    required Size size,
    bool television = false,
    bool welcome = false,
  }) async {
    debugDefaultTargetPlatformOverride = platform;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = MemorySources();
    final backend = FakeBackend();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
      SpaceModel.debugDisplayOverride.value = const {};
      tester.view.reset();
      await sources.dispose();
      library.close();
    });
    await tester.pumpWidget(
      AppExperience(
        television: television,
        child: TestApp(
          home: AppShell(
            onboardNewInstalls: welcome,
            library: library,
            sources: sources,
            backend: backend,
            pickMedia: () async => LocalMedia(film, 'First film'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return backend;
  }

  for (final (name, platform, size) in [
    ('Windows', TargetPlatform.windows, desktop),
    ('macOS', TargetPlatform.macOS, desktop),
    ('Linux', TargetPlatform.linux, desktop),
    ('iPhone', TargetPlatform.iOS, phone),
    ('iPad', TargetPlatform.iOS, tablet),
    ('Android phone', TargetPlatform.android, phone),
    ('Android tablet', TargetPlatform.android, tablet),
  ]) {
    testWidgets(
      '$name: welcome entries, then an empty home with both actions',
      (tester) async {
        final backend = await launch(
          tester,
          platform: platform,
          size: size,
          welcome: true,
        );
        for (final entry in ['welcome-email', 'welcome-join', 'welcome-skip']) {
          expect(key(entry), findsOneWidget, reason: entry);
        }
        // Availability follows the host system, not the overridden platform.
        for (final provider in SocialProvider.values) {
          expect(
            key('welcome-${provider.name}'),
            SocialSignIn.available(provider) ? findsOneWidget : findsNothing,
            reason: provider.name,
          );
        }

        await tester.ensureVisible(key('welcome-skip'));
        await tester.tap(key('welcome-skip'));
        await tester.pumpAndSettle();

        expect(find.byType(HomePage), findsOneWidget);
        expect(find.text('添加媒体文件夹，扫描发现的视频会陆续出现在这里。'), findsOneWidget);
        expect(key('home-add-video').hitTestable(), findsOneWidget);
        expect(
          find.descendant(
            of: key('home-add-video-empty'),
            matching: find.text('添加媒体源'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: key('home-open-local-file'),
            matching: find.text('打开文件'),
          ),
          findsOneWidget,
        );

        await tester.tap(key('home-add-video-empty'));
        await tester.pumpAndSettle();
        expect(find.byType(AddVideoPage), findsOneWidget);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(AddVideoPage), findsNothing);

        await tester.tap(key('home-open-local-file'));
        await tester.pumpAndSettle();
        expect(backend.opened, [film]);
      },
    );
  }

  for (final (name, platform) in [
    ('Apple TV', TargetPlatform.iOS),
    ('Android TV', TargetPlatform.android),
  ]) {
    testWidgets('$name: empty home adds a source but cannot open a file', (
      tester,
    ) async {
      await launch(
        tester,
        platform: platform,
        size: const Size(1280, 720),
        television: true,
      );
      expect(key('tv-home-add-video'), findsOneWidget);
      expect(key('home-open-local-file'), findsNothing);
      expect(find.text('打开文件'), findsNothing);
    });
  }

  for (final platform in [
    TargetPlatform.windows,
    TargetPlatform.macOS,
    TargetPlatform.linux,
  ]) {
    testWidgets('${platform.name}: sidebar keeps every entry', (tester) async {
      await launch(tester, platform: platform, size: desktop);
      for (final (id, label) in [
        ('search', '搜索库内媒体'),
        ('home', '首页'),
        ('movies', '电影'),
        ('series', '电视剧'),
        ('sources', '来源'),
        ('plugins', '问问'),
        ('settings', '设置'),
        ('account', '账号'),
      ]) {
        expect(key('nav-$id').hitTestable(), findsOneWidget, reason: id);
        expect(
          find.descendant(of: key('nav-$id'), matching: find.text(label)),
          findsOneWidget,
          reason: label,
        );
      }
    });
  }

  for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
    testWidgets('${platform.name} phone: bottom bar keeps every entry', (
      tester,
    ) async {
      await launch(tester, platform: platform, size: phone);
      for (final id in ['search', 'home', 'sources', 'plugins', 'settings']) {
        expect(key('nav-$id').hitTestable(), findsOneWidget, reason: id);
      }
    });
  }

  for (final admin in [true, false]) {
    testWidgets(
      'shared space ${admin ? 'admin' : 'member'} home hides opening a file',
      (tester) async {
        SpaceModel.debugDisplayOverride.value = {
          'usesSpaceSession': true,
          'spaceAdmin': admin,
          'error': null,
        };
        await launch(tester, platform: TargetPlatform.windows, size: desktop);
        expect(find.byType(HomePage), findsOneWidget);
        expect(key('home-open-local-file'), findsNothing);
        expect(
          key('home-add-video-empty'),
          admin ? findsOneWidget : findsNothing,
        );
      },
    );
  }
}
