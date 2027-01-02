import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/data/configuration/watch_record_store.dart';
import 'package:openplayx/presentation/library/home_page.dart';
import 'package:openplayx/presentation/library/watch_record_page.dart';
import 'package:openplayx/presentation/settings/watch_record_section.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/media/media_shelf.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import '../../support/series_library.dart';

const _length = Duration(minutes: 40);

void main() {
  late LibraryService library;
  late List<String> episodes;
  late Sources sources;

  void watch(String media, {bool finished = false}) {
    final resource = library.playableResources(media).single;
    library.saveProgress(
      resource,
      library.beginSession(resource),
      finished ? _length : const Duration(minutes: 10),
      _length,
      completed: finished,
    );
  }

  setUp(() {
    final series = SeriesLibrary();
    library = series.service;
    episodes = [for (var i = 1; i <= 3; i++) series.add(i, title: 'Part $i')];
    sources = Sources();
  });
  tearDown(() async {
    library.close();
    await sources.dispose();
  });

  Future<void> pumpHome(
    WidgetTester tester,
    Size size, {
    bool television = false,
    VoidCallback? onResume,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      AppExperience(
        television: television,
        child: TestApp(
          home: Scaffold(
            body: HomePage(
              sources: sources,
              service: library,
              onPlay: (_) async {},
              onResume: (_) => onResume?.call(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder more(String media) => find.byKey(ValueKey('resume-more-$media'));
  int held() => WatchRecordStore(library.configuration).allHeld().length;

  testWidgets('phone: delete from a card, bring it back, or let it go', (
    tester,
  ) async {
    watch(episodes[0]);
    await pumpHome(tester, const Size(390, 844));
    final target = tester.getSize(more(episodes[0]));
    expect(target.width, greaterThanOrEqualTo(44));

    Future<void> delete() async {
      await tester.tap(more(episodes[0]));
      await tester.pumpAndSettle();
      expect(find.text('视频文件会保留。'), findsOneWidget);
      await tester.tap(find.text('删除观看记录'));
      await tester.pumpAndSettle();
      expect(more(episodes[0]), findsNothing);
      expect(find.textContaining('已删除'), findsOneWidget);
    }

    await delete();
    await tester.tap(find.byKey(const ValueKey('watch-record-undo')));
    await tester.pumpAndSettle();
    expect(more(episodes[0]), findsOneWidget);
    expect(held(), 0);

    await delete();
    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('watch-record-undo')), findsNothing);
    expect(held(), 0);
    expect(library.continueWatching(), isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('desktop: the menu opens from the button and a right click', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    watch(episodes[0]);
    var resumed = 0;
    await pumpHome(tester, const Size(1280, 800), onResume: () => resumed++);
    await tester.tap(more(episodes[0]));
    await tester.pumpAndSettle();
    await tester.tap(find.text('继续播放'));
    await tester.pumpAndSettle();
    expect(resumed, 1);
    await tester.tap(find.text('Part 1').first, buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('删除观看记录'));
    await tester.pumpAndSettle();
    expect(more(episodes[0]), findsNothing);
    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('television: holding OK asks first and Cancel has the focus', (
    tester,
  ) async {
    watch(episodes[0]);
    var resumed = 0;
    await pumpHome(
      tester,
      const Size(1920, 1080),
      television: true,
      onResume: () => resumed++,
    );
    final hint = find.text('长按确定键，更多操作');
    expect(
      tester.getRect(hint).bottom,
      lessThanOrEqualTo(tester.getRect(find.byType(MediaShelf).first).bottom),
      reason: 'The shelf cuts off what is below it',
    );

    // A short press plays, once the key is released.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    await tester.pump(const Duration(milliseconds: 100));
    expect(resumed, 0);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
    expect(resumed, 1);

    Future<void> openConfirm() async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('tv-resume-menu')), findsOneWidget);
      // Still holding: neither repeating nor releasing may pick an entry.
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.select);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('tv-resume-menu')), findsOneWidget);
      expect(resumed, 1);
      for (var i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('tv-record-confirm')), findsOneWidget);
    }

    await openConfirm();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tv-record-confirm')), findsNothing);
    expect(library.records.has(episodes[0]), isTrue);

    await openConfirm();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(library.records.has(episodes[0]), isFalse);
    expect(held(), 0, reason: 'Nothing to undo on a television');
    expect(find.byKey(const ValueKey('watch-record-undo')), findsNothing);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
  });

  Future<void> pumpPage(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      TestApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => Scaffold(body: page)),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('the page of a series lists its episodes and deletes them all', (
    tester,
  ) async {
    watch(episodes[0], finished: true);
    watch(episodes[1]);
    await pumpPage(
      tester,
      WatchRecordPage(
        service: library,
        media: 'show',
        title: 'Show',
        series: true,
      ),
    );
    expect(find.byKey(ValueKey('watch-record-${episodes[0]}')), findsOneWidget);
    expect(find.byKey(ValueKey('watch-record-${episodes[2]}')), findsNothing);
    await tester.tap(find.byKey(ValueKey('watch-record-${episodes[1]}')));
    await tester.pumpAndSettle();
    expect(find.text('看到 10:00'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('watch-record-delete')),
      findsNothing,
      reason: 'Only the whole series is deleted here',
    );
    Navigator.of(tester.element(find.text('看到 10:00'))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('watch-record-delete')));
    await tester.pumpAndSettle();
    expect(find.textContaining('2 集的进度'), findsOneWidget);
    await tester.tap(find.text('删除'));
    await tester.pumpAndSettle();
    expect(find.byType(WatchRecordPage), findsNothing);
    expect(library.records.has('show'), isFalse);
    expect(find.byKey(const ValueKey('watch-record-undo')), findsNothing);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
  });

  testWidgets('settings count titles and clear them after asking', (
    tester,
  ) async {
    watch(episodes[0], finished: true);
    await pumpPage(
      tester,
      SingleChildScrollView(child: WatchRecordSection(library: library)),
    );
    expect(find.text('1 部'), findsOneWidget);
    final clear = find.byKey(const ValueKey('watch-records-clear'));
    await tester.tap(clear);
    await tester.pumpAndSettle();
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(library.records.has('show'), isTrue);
    await tester.tap(clear);
    await tester.pumpAndSettle();
    await tester.tap(find.text('清除全部'));
    await tester.pumpAndSettle();
    expect(library.records.has('show'), isFalse);
    expect(find.text('已清除全部观看记录'), findsOneWidget);
    expect(find.text('0 部'), findsNWidgets(2));
  });
}
