import '../../app_test_host.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/widgets/player_skip_prompt.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/platform/window/window_fullscreen.dart';
import 'package:openplayx_playback/playback.dart';

import 'player_page_test.dart' show FakeBackend;

const _windowChannel = MethodChannel('openplayx/window-test');

/// Desktop layout (design §3): Windows, macOS and Linux share it.
void main() {
  late List<bool> fullscreenCalls;
  setUp(() => fullscreenCalls = []);

  Future<FakeBackend> openDesktop(
    WidgetTester tester, {
    Size size = const Size(800, 600),
    TargetPlatform platform = TargetPlatform.macOS,
  }) async {
    debugDefaultTargetPlatformOverride = platform;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const channel = _windowChannel;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      if (call.method == 'setFullScreen') {
        fullscreenCalls.add(call.arguments as bool);
        return call.arguments;
      }
      return false;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    final backend = FakeBackend();
    await tester.pumpWidget(
      TestApp(
        home: PlayerPage(
          backend: backend,
          fullscreen: WindowFullscreen(channel: channel),
          pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'demo.mp4'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.state<PlayerPageState>(find.byType(PlayerPage)).openFile();
    await tester.pumpAndSettle();
    return backend;
  }

  Offset videoSpot(WidgetTester tester) =>
      tester.getTopLeft(find.byKey(const Key('video-gestures'))) +
      const Offset(300, 250);

  testWidgets('click pauses, double click toggles full screen, Escape leaves '
      'full screen before the player', (tester) async {
    final backend = await openDesktop(tester, platform: TargetPlatform.windows);
    await tester.tapAt(videoSpot(tester));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(backend.value.status, PlaybackStatus.paused);

    await tester.tapAt(videoSpot(tester));
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tapAt(videoSpot(tester));
    await tester.pumpAndSettle();
    expect(fullscreenCalls, [true]);
    expect(backend.value.status, PlaybackStatus.paused);
    expect(find.byTooltip('退出全屏'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(fullscreenCalls, [true, false]);
    expect(find.byType(PlayerPage), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.pumpAndSettle();
    expect(fullscreenCalls.last, isTrue);
  });

  testWidgets('Windows player buttons enter and exit full screen', (
    tester,
  ) async {
    await openDesktop(tester, platform: TargetPlatform.windows);
    final player = find.byType(PlayerPage);
    final l = AppLocalizations.of(tester.element(player));
    final enter = find.byTooltip(l.plFullscreen);
    final exit = find.byTooltip(l.plExitFullscreen);
    await tester.tap(enter);
    await tester.pumpAndSettle();
    expect(enter, findsNothing);
    await tester.tap(exit);
    await tester.pumpAndSettle();
    expect(exit, findsNothing);
    expect(enter, findsOneWidget);
    expect(fullscreenCalls, [true, false]);

    await tester.tap(enter);
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(fullscreenCalls, [true, false, true, false]);
  });

  testWidgets(
    'native full-screen events update the desktop controls and Escape',
    (tester) async {
      final backend = await openDesktop(tester);
      final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
      final exit = find.byTooltip(l.plExitFullscreen);
      final enter = find.byTooltip(l.plFullscreen);
      Future<void> notifyFullscreen(bool fullscreen) async {
        await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
          _windowChannel.name,
          const StandardMethodCodec().encodeMethodCall(
            MethodCall('fullScreenChanged', fullscreen),
          ),
          null,
        );
        await tester.pumpAndSettle();
      }

      expect(enter, findsOneWidget);
      await notifyFullscreen(true);
      expect(exit, findsOneWidget);
      await notifyFullscreen(false);
      expect(enter, findsOneWidget);
      expect(fullscreenCalls, isEmpty, reason: 'Native changes are not echoed');

      await notifyFullscreen(true);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(fullscreenCalls, [false]);
      expect(enter, findsOneWidget);
      expect(backend.stops, 0);
      expect(backend.value.status, PlaybackStatus.playing);
    },
  );

  testWidgets('wheel sets volume; Shift+wheel seeks 3 seconds', (tester) async {
    final backend = await openDesktop(tester);
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.playing,
      position: Duration(seconds: 30),
      duration: Duration(minutes: 5),
      canSeek: true,
      volume: 50,
    );
    await tester.pump();
    final at = videoSpot(tester);
    tester.binding.handlePointerEvent(
      PointerScrollEvent(position: at, scrollDelta: const Offset(0, -40)),
    );
    await tester.pump();
    expect(backend.volumes.last, 55);
    tester.binding.handlePointerEvent(
      PointerScrollEvent(position: at, scrollDelta: const Offset(40, 0)),
    );
    await tester.pump();
    expect(backend.seeks.last, const Duration(seconds: 33));
    await tester.pump(const Duration(seconds: 1));
  });

  for (final scale in [1.25, 1.5, 2.0]) {
    testWidgets(
      'Windows player menu stays reachable at ${scale * 100}% scale',
      (tester) async {
        await openDesktop(tester, platform: TargetPlatform.windows);
        tester.view.devicePixelRatio = scale;
        tester.view.physicalSize = Size(1024 * scale, 600 * scale);
        await tester.pumpAndSettle();
        final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
        final video = tester.getRect(find.byKey(const Key('video-gestures')));
        for (final point in [
          video.topLeft + const Offset(12, 90),
          video.topRight + const Offset(-12, 90),
          video.bottomLeft + const Offset(12, -145),
          video.bottomRight - const Offset(12, 145),
        ]) {
          await tester.tapAt(
            point,
            kind: PointerDeviceKind.mouse,
            buttons: kSecondaryButton,
          );
          await tester.pumpAndSettle();
          expect(find.text(l.plStop).hitTestable(), findsOneWidget);
          expect(tester.takeException(), isNull);
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(find.text(l.plStop), findsNothing);
        }
        expect(find.byType(PlayerPage), findsOneWidget);
      },
    );
  }

  testWidgets('sleep timer settings survive reopening and can be disabled', (
    tester,
  ) async {
    await openDesktop(
      tester,
      size: const Size(390, 844),
      platform: TargetPlatform.android,
    );
    final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
    Future<void> openSleep() async {
      await tester.tap(find.byTooltip(l.morePlaybackSettings));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.plSleepShort));
      await tester.pumpAndSettle();
    }

    await openSleep();
    await tester.tap(find.text(l.plSleepMinutes(15)));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('panel-sleep')), findsNothing);
    await openSleep();
    await tester.tap(find.text(l.plSleepEndOfItem));
    await tester.pumpAndSettle();
    await openSleep();
    await tester.tap(find.text(l.plSleepOff));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('panel-sleep')), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('right click opens the full menu with shortcuts', (tester) async {
    await openDesktop(tester);
    await tester.tapAt(videoSpot(tester), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    expect(find.text('停止'), findsOneWidget);
    expect(find.text('S'), findsOneWidget);
    expect(find.text('视频'), findsOneWidget);
    expect(find.text('字幕'), findsOneWidget);
    expect(find.text('⌘O'), findsOneWidget);
  });

  testWidgets('Windows playback keys leave the time input alone', (
    tester,
  ) async {
    final backend = await openDesktop(tester, platform: TargetPlatform.windows);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(backend.seeks.single, greaterThan(Duration.zero));

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyT);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    final input = find.byKey(const Key('jump-to-time-input'));
    expect(input, findsOneWidget);
    await tester.enterText(input, '00:20');
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(fullscreenCalls, isEmpty);
    expect(backend.seeks, hasLength(1));
    expect(backend.value.status, PlaybackStatus.playing);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(input, findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(backend.value.status, PlaybackStatus.paused);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(fullscreenCalls, [true, false]);
  });

  testWidgets('Windows controls hide during playback and wake on mouse move', (
    tester,
  ) async {
    await openDesktop(tester, platform: TargetPlatform.windows);
    final progress = find.byKey(const Key('playback-progress'));
    expect(progress.hitTestable(), findsOneWidget);
    await tester.pump(const Duration(seconds: 15));
    await tester.pumpAndSettle();
    expect(progress.hitTestable(), findsNothing);

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    final spot = videoSpot(tester);
    await mouse.addPointer(location: spot);
    await mouse.moveTo(spot + const Offset(10, 0));
    await tester.pumpAndSettle();
    expect(progress.hitTestable(), findsOneWidget);
  });

  testWidgets('hovering the seek bar shows the target time', (tester) async {
    final backend = await openDesktop(tester, platform: TargetPlatform.windows);
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.playing,
      position: Duration(seconds: 30),
      duration: Duration(minutes: 10),
      canSeek: true,
    );
    await tester.pump();
    final bar = tester.getRect(find.byKey(const Key('playback-progress')));
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: bar.centerLeft + const Offset(1, 0));
    await mouse.moveTo(bar.center);
    await tester.pump();
    expect(find.byKey(const Key('seek-hover-label')), findsOneWidget);
    expect(find.text('05:00'), findsOneWidget);

    // It sits above the pill, so nothing between it and the player may clip.
    final label = find.byKey(const Key('seek-hover-label'));
    expect(tester.getRect(label).bottom, lessThan(bar.top));
    for (final clip
        in find
            .ancestor(of: label, matching: find.byType(ClipPath))
            .evaluate()) {
      final box = clip.renderObject! as RenderBox;
      final area = box.localToGlobal(Offset.zero) & box.size;
      expect(area.contains(tester.getRect(label).topLeft), isTrue);
      expect(area.contains(tester.getRect(label).bottomRight), isTrue);
    }
  });

  testWidgets('a tall panel stays below the top buttons under a title bar', (
    tester,
  ) async {
    await openDesktop(tester, size: const Size(1280, 720));
    await tester.pumpWidget(const SizedBox());
    // Give the player less height than the window, as the Windows chrome does.
    final backend = FakeBackend();
    await tester.pumpWidget(
      TestApp(
        home: Column(
          children: [
            const SizedBox(height: 32),
            Expanded(
              child: PlayerPage(
                backend: backend,
                fullscreen: WindowFullscreen(channel: _windowChannel),
                pickMedia: () async =>
                    LocalMedia(Uri.file('/demo.mp4'), 'demo.mp4'),
              ),
            ),
          ],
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
    final back = find.byTooltip(l.back);
    expect(
      tester.getRect(find.byKey(const Key('panel-more'))).top,
      greaterThanOrEqualTo(tester.getRect(back).bottom),
    );
  });

  testWidgets('the volume message is above the controls, clear of pause', (
    tester,
  ) async {
    for (final size in const [Size(800, 600), Size(1280, 720)]) {
      final backend = await openDesktop(tester, size: size);
      backend.value = const PlayerSnapshot(
        status: PlaybackStatus.playing,
        duration: Duration(minutes: 10),
        canSeek: true,
        volume: 50,
      );
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump();
      await tester.pump();
      final osd = find.byKey(const Key('player-osd'));
      final pause = find.byKey(const ValueKey('player-play-pause'));
      expect(osd, findsOneWidget);
      expect(pause, findsOneWidget);
      expect(tester.getRect(osd).overlaps(tester.getRect(pause)), isFalse);
      final order = find
          .byWidgetPredicate(
            (w) =>
                w.key == osd.evaluate().single.widget.key ||
                w.key == pause.evaluate().single.widget.key,
          )
          .evaluate()
          .map((e) => e.widget.key)
          .toList();
      expect(order.last, const Key('player-osd'));
      await tester.pump(const Duration(seconds: 1));
      expect(osd, findsNothing);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    }
  });

  testWidgets('the skip prompt is above the bottom bar, which takes clicks', (
    tester,
  ) async {
    await openDesktop(tester);
    final prompt = find.byType(PlayerSkipPrompt);
    final bar = find.byKey(const Key('player-control-bar'));
    final stack = tester.element(
      find.ancestor(of: prompt, matching: find.byType(Stack)).first,
    );
    int layerOf(Finder finder) {
      var index = -1, at = 0;
      stack.visitChildElements((layer) {
        for (final target in finder.evaluate()) {
          if (target == layer) index = at;
          target.visitAncestorElements((parent) {
            if (parent == layer) index = at;
            return parent != stack;
          });
        }
        at++;
      });
      return index;
    }

    expect(layerOf(bar), isNonNegative);
    expect(layerOf(prompt), greaterThan(layerOf(bar)));
  });

  testWidgets('settings panel docks beside the video on wide windows', (
    tester,
  ) async {
    final backend = await openDesktop(tester, size: const Size(1280, 720));
    await tester.tap(find.byTooltip('设置与效果'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byKey(const Key('panel-settings'))).width, 360);
    expect(
      tester.getSize(find.byKey(const Key('video-gestures'))).width,
      1280 - 360,
    );
    await tester.tap(find.text('同步'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('subtitle-delay-plus')));
    await tester.pumpAndSettle();
    expect(backend.subtitleDelays, [const Duration(milliseconds: 50)]);
    expect(
      find.byKey(const Key('tab-modified-SettingsTab.sync')),
      findsOneWidget,
    );
    await tester.tap(find.text('画面'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('填充'));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('tab-modified-SettingsTab.picture')),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip('关闭'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('panel-settings')), findsNothing);
    expect(tester.getSize(find.byKey(const Key('video-gestures'))).width, 1280);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('? shows the shortcut sheet; tracks and speed popovers', (
    tester,
  ) async {
    final backend = await openDesktop(tester, platform: TargetPlatform.windows);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.slash);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('panel-help')), findsOneWidget);
    expect(find.text('Ctrl+T'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('panel-help')), findsNothing);

    await tester.tap(find.byTooltip('音轨'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('中文'));
    await tester.pumpAndSettle();
    expect(backend.audioSelections, [3]);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('播放速度'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2×'));
    await tester.pumpAndSettle();
    expect(backend.speeds.last, 2);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('zoom, fit and aspect changes keep the native video view', (
    tester,
  ) async {
    final backend = await openDesktop(tester);
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.playing,
      duration: Duration(minutes: 1),
      canSeek: true,
      videoSize: Size(1920, 800),
    );
    await tester.pump();
    final view = tester.element(find.byType(PlayerVideoView));
    for (final key in [
      LogicalKeyboardKey.keyZ,
      LogicalKeyboardKey.keyO,
      LogicalKeyboardKey.keyA,
      LogicalKeyboardKey.keyZ,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pump();
      expect(tester.element(find.byType(PlayerVideoView)), same(view));
    }
    expect(backend.opened, hasLength(1));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('seeking after the end restarts and continues from the target', (
    tester,
  ) async {
    final backend = await openDesktop(tester);
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.ended,
      position: Duration(seconds: 60),
      duration: Duration(seconds: 60),
      canSeek: true,
    );
    await tester.pump();
    final bar = tester.getRect(find.byKey(const Key('playback-progress')));
    await tester.tapAt(bar.centerLeft + Offset(bar.width * 0.5, 0));
    await tester.pump();
    // FakeBackend.play reports "playing" without a duration; give it one.
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.playing,
      duration: Duration(seconds: 60),
      canSeek: true,
    );
    await tester.pump();
    expect(backend.seeks.last.inSeconds, inInclusiveRange(29, 31));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a seek while paused keeps showing its target until playback', (
    tester,
  ) async {
    final backend = await openDesktop(tester);
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.paused,
      position: Duration(seconds: 10),
      duration: Duration(seconds: 60),
      canSeek: true,
    );
    await tester.pump();
    final bar = tester.getRect(find.byKey(const Key('playback-progress')));
    await tester.tapAt(bar.centerLeft + Offset(bar.width * 0.5, 0));
    // VLCKit reports no new time while paused.
    await tester.pump(const Duration(seconds: 3));
    String shown() => tester
        .widget<Text>(
          find.descendant(
            of: find.byKey(const Key('playback-time')),
            matching: find.byType(Text),
          ),
        )
        .data!;
    expect(shown(), startsWith('00:30'));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a hidden (covered or minimised) desktop window keeps playing', (
    tester,
  ) async {
    final backend = await openDesktop(tester);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await tester.pump();
    expect(backend.value.status, PlaybackStatus.playing);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(backend.value.status, PlaybackStatus.paused);
  });

  testWidgets('long media show hours; the tracks popover opens above its '
      'button', (tester) async {
    final backend = await openDesktop(tester, size: const Size(1280, 720));
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.playing,
      position: Duration(minutes: 41, seconds: 22),
      duration: Duration(hours: 2, minutes: 1, seconds: 44),
      canSeek: true,
    );
    await tester.pump();
    expect(find.text('00:41:22'), findsOneWidget);
    expect(find.text('-01:20:22'), findsOneWidget);
    await tester.tap(find.byKey(const Key('playback-time')));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(find.text('02:01:44'), findsOneWidget);
    final audioButton = tester.getRect(find.byTooltip('音轨'));
    await tester.tap(find.byTooltip('音轨'));
    await tester.pumpAndSettle();
    final audioPanel = tester.getRect(find.byKey(const Key('panel-audio')));
    expect(audioPanel.bottom, lessThan(audioButton.top));
    expect(audioPanel.left, lessThan(audioButton.center.dx));
    expect(audioPanel.right, greaterThan(audioButton.center.dx));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    final subButton = tester.getRect(find.byTooltip('字幕'));
    await tester.tap(find.byTooltip('字幕'));
    await tester.pumpAndSettle();
    final subPanel = tester.getRect(find.byKey(const Key('panel-subtitles')));
    expect(subPanel.bottom, lessThan(subButton.top));
    expect(subPanel.left, lessThan(subButton.center.dx));
    expect(subPanel.right, greaterThan(subButton.center.dx));
  });
}
