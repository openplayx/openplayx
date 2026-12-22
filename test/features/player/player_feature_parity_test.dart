import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx_playback/playback.dart';

import '../../app_test_host.dart';
import 'player_page_test.dart' show FakeBackend;

class ParityBackend extends FakeBackend {
  ParityBackend({this.optionalFeatures = true});
  final bool optionalFeatures;
  final subtitleScales = <double>[];
  int plays = 0;

  @override
  bool get supportsSubtitleScale => optionalFeatures;
  @override
  bool get supportsDelays => optionalFeatures;
  @override
  bool get supportsMediaInfo => optionalFeatures;
  @override
  Future<void> setSubtitleScale(double scale) async =>
      subtitleScales.add(scale);
  @override
  Future<void> play() async {
    plays++;
    emit(0);
  }

  void emit(int seconds, {PlaybackStatus status = PlaybackStatus.playing}) {
    value = PlayerSnapshot(
      status: status,
      duration: const Duration(seconds: 60),
      position: Duration(seconds: seconds),
      canSeek: true,
    );
  }
}

void main() {
  Future<void> openTv(WidgetTester tester, ParityBackend backend) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: PlayerPage(
            backend: backend,
            pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'Demo'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.state<PlayerPageState>(find.byType(PlayerPage)).openFile();
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.byKey(const ValueKey('tv-player-more'))).right,
      closeTo(1280 - 64, .01),
      reason: 'The TV action group ends at the trailing safe-area margin',
    );
  }

  Future<void> press(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    final action = target.evaluate().single.widget is TvAction
        ? target
        : find.descendant(of: target, matching: find.byType(TvAction)).first;
    final gesture = find
        .descendant(of: action, matching: find.byType(GestureDetector))
        .first;
    Focus.of(tester.element(gesture)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
  }

  Future<void> more(WidgetTester tester) =>
      press(tester, find.byKey(const ValueKey('tv-player-more')));

  /// Back from every open panel: one opened from the menu returns there first.
  Future<void> closePanel(WidgetTester tester) async {
    final panel = find.byWidgetPredicate(
      (w) => '${w.key}'.contains('tv-panel-scope-'),
    );
    var presses = 0;
    do {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
    } while (panel.evaluate().isNotEmpty && ++presses < 2);
    expect(panel, findsNothing);
  }

  testWidgets('TV remote uses shared repeat and A-B commands', (tester) async {
    final backend = ParityBackend();
    await openTv(tester, backend);
    final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
    await more(tester);
    final repeat = find.byKey(const Key('playback-menu-repeat'));
    await press(tester, repeat);
    expect(
      find.descendant(of: repeat, matching: find.text(l.plRepeatOne)),
      findsOneWidget,
    );
    backend.emit(60, status: PlaybackStatus.ended);
    await tester.pumpAndSettle();
    expect(
      backend.plays,
      1,
      reason: 'the remote command enables actual replay',
    );
    await press(tester, repeat); // Turn repeat off before testing A-B.
    backend.emit(10);
    await tester.pumpAndSettle();
    final ab = find.byKey(const Key('playback-menu-ab-loop'));
    await press(tester, ab);
    backend.emit(20);
    await tester.pumpAndSettle();
    await press(tester, ab);
    backend.emit(21);
    await tester.pumpAndSettle();
    expect(backend.seeks.last, const Duration(seconds: 10));
    await closePanel(tester);
    expect(
      tester
          .widget<TvAction>(find.byKey(const ValueKey('tv-player-more')))
          .focusNode!
          .hasFocus,
      isTrue,
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV seek previews with arrows, cancels with Back, commits once', (
    tester,
  ) async {
    final backend = ParityBackend();
    await openTv(tester, backend);
    backend.emit(30);
    await tester.pump();
    final seek = find.byKey(const ValueKey('tv-player-seek'));
    final progress = find.descendant(
      of: seek,
      matching: find.byType(LinearProgressIndicator),
    );
    double? position() =>
        tester.widget<LinearProgressIndicator>(progress).value;
    // OK on the timeline zooms in: 15 to 45 of these 60 seconds.
    await press(tester, seek);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(position(), closeTo(16 / 30, .001));
    expect(backend.seeks, isEmpty);
    await closePanel(tester);
    expect(position(), .5);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(position(), closeTo(40 / 60, .001));
    expect(backend.seeks, isEmpty);

    await closePanel(tester);
    expect(position(), .5);
    expect(backend.seeks, isEmpty);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(position(), closeTo(10 / 60, .001));
    await press(tester, seek);
    expect(backend.seeks, [const Duration(seconds: 10)]);
    await press(tester, seek);
    expect(backend.seeks, [const Duration(seconds: 10)]);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV sleep at end suppresses repeat once, then repeat resumes', (
    tester,
  ) async {
    final backend = ParityBackend();
    await openTv(tester, backend);
    await more(tester);
    await press(tester, find.byKey(const Key('playback-menu-repeat')));
    await press(tester, find.byKey(const Key('playback-menu-sleep')));
    await press(tester, find.byKey(const ValueKey('sleep-choice--1')));

    backend.emit(60, status: PlaybackStatus.ended);
    await tester.pumpAndSettle();
    expect(backend.plays, 0);
    expect(backend.value.status, PlaybackStatus.ended);

    backend.emit(30); // A new playback run; repeat is still enabled.
    backend.emit(60, status: PlaybackStatus.ended);
    await tester.pumpAndSettle();
    expect(backend.plays, 1);
    expect(backend.value.status, PlaybackStatus.playing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV shares picture choices and sleep timer state', (
    tester,
  ) async {
    await openTv(tester, ParityBackend());
    final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
    await more(tester);
    await press(tester, find.byKey(const Key('playback-menu-frame')));
    final fill = find.ancestor(
      of: find.text(l.plFitFill),
      matching: find.byType(TvAction),
    );
    await press(tester, fill);
    expect(tester.widget<TvAction>(fill).selected, isTrue);
    final aspect = find.ancestor(
      of: find.text('16:9'),
      matching: find.byType(TvAction),
    );
    await press(tester, aspect);
    expect(tester.widget<TvAction>(aspect).selected, isTrue);
    await closePanel(tester);
    await more(tester);
    await press(tester, find.byKey(const Key('playback-menu-sleep')));
    await press(
      tester,
      find.ancestor(
        of: find.text(l.plSleepEndOfItem),
        matching: find.byType(TvAction),
      ),
    );
    expect(find.byKey(const ValueKey('tv-panel-sleep')), findsNothing);
    await more(tester);
    await press(tester, find.byKey(const Key('playback-menu-sleep')));
    final end = find.ancestor(
      of: find.text(l.plSleepEndOfItem),
      matching: find.byType(TvAction),
    );
    expect(tester.widget<TvAction>(end).selected, isTrue);
    await press(tester, find.byKey(const Key('sleep-off')));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'TV remote changes real delay and subtitle size, and loads media info',
    (tester) async {
      final backend = ParityBackend();
      await openTv(tester, backend);
      await more(tester);
      await press(tester, find.byKey(const Key('playback-menu-sync')));
      await press(tester, find.byKey(const Key('audio-delay-plus')));
      await press(tester, find.byKey(const Key('subtitle-delay-minus')));
      expect(backend.audioDelays.last, const Duration(milliseconds: 50));
      expect(backend.subtitleDelays.last, const Duration(milliseconds: -50));
      await closePanel(tester);
      await press(tester, find.byKey(const ValueKey('tv-player-subtitles')));
      final sizes = find.byKey(const Key('subtitle-size'));
      final choices = find.descendant(
        of: sizes,
        matching: find.byType(TvAction),
      );
      await press(tester, choices.last);
      expect(backend.subtitleScales.last, greaterThan(1));
      await closePanel(tester);
      await more(tester);
      await press(tester, find.byKey(const Key('playback-menu-info')));
      expect(find.text('h264'), findsWidgets);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'desktop reaches the same capability-aware menu and nested panels',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1280, 720);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        TestApp(
          home: PlayerPage(
            backend: ParityBackend(),
            pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'Demo'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.state<PlayerPageState>(find.byType(PlayerPage)).openFile();
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
      await tester.tap(find.byTooltip(l.plSettingsAndEffects));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(l.plMenuPlaybackControl));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('playback-menu-repeat')), findsOneWidget);
      await tester.ensureVisible(find.byKey(const Key('playback-menu-frame')));
      await tester.tap(find.byKey(const Key('playback-menu-frame')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panel-frame')), findsOneWidget);
      expect(find.text('16:9'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('TV hides controls unsupported by the engine', (tester) async {
    await openTv(tester, ParityBackend(optionalFeatures: false));
    await more(tester);
    expect(find.byKey(const Key('playback-menu-sync')), findsNothing);
    expect(find.byKey(const Key('playback-menu-info')), findsNothing);
    await closePanel(tester);
    await press(tester, find.byKey(const ValueKey('tv-player-subtitles')));
    expect(find.byKey(const Key('subtitle-size')), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
