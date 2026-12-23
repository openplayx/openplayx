import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/controllers/media_preview_controller.dart';
import 'package:openplayx/core/capabilities/media_preview_capability.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/player/state/tv_input_mode.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;
const _up = LogicalKeyboardKey.arrowUp;
const _down = LogicalKeyboardKey.arrowDown;
const _select = LogicalKeyboardKey.select;
const _enter = LogicalKeyboardKey.enter;
const _escape = LogicalKeyboardKey.escape;
const _goBack = LogicalKeyboardKey.goBack;
const _precise = LogicalKeyboardKey.keyD;

/// Confirms the precise preview, and opens it for screen readers.
final _slot = find.byKey(const Key('seek-precise'));
final _discard = find.byKey(const Key('seek-discard'));
final _osd = find.byKey(const Key('player-osd'));
final _label = find.byKey(const Key('seek-hover-label'));
final _center = find.byKey(const Key('player-play-pause'));

Duration _s(num seconds) => Duration(milliseconds: (seconds * 1000).round());

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

Finder _hint(WidgetTester tester, String text) =>
    find.descendant(of: _osd, matching: find.text(text));

Matcher _near(num seconds, [num within = .3]) => isA<Duration>().having(
  (d) => d.inMilliseconds / 1000,
  'seconds',
  closeTo(seconds, within),
);

/// Counts haptic feedback from here on.
List<Object?> _haptics(WidgetTester tester) {
  final calls = <Object?>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'HapticFeedback.vibrate') calls.add(call.arguments);
    return null;
  });
  addTearDown(
    () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
  );
  return calls;
}

/// Past the time in which a second tap still belongs to the last one.
Future<void> _rest(WidgetTester tester) =>
    tester.pump(const Duration(milliseconds: 500));

void _expectUntouched(PlayerHarness h) {
  expect(h.backend.seeks, isEmpty);
  expect(h.log.of(InteractionEvent.play), isEmpty);
  expect(h.log.of(InteractionEvent.pause), isEmpty);
  expect(h.exits, 0);
}

Future<PlayerHarness> _open(
  WidgetTester tester,
  AppInteraction interaction, {
  Duration position = const Duration(seconds: 120),
  Duration duration = const Duration(minutes: 10),
  Size? size,
  PlayerPrefs prefs = const PlayerPrefs(),
  TargetPlatform? platform,
  SeekBehavior seekBehavior = const SeekBehavior.after(Duration.zero),
  MediaPreviews? previews,
  Widget Function(Widget page)? wrap,
}) => PlayerHarness.open(
  tester,
  interaction,
  position: position,
  duration: duration,
  size: size,
  prefs: prefs,
  platform: platform,
  seekBehavior: seekBehavior,
  previews: previews,
  wrap: wrap,
);

/// Shows the button that opens the precise preview.
void _useScreenReader(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(accessibleNavigation: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

Future<PlayerHarness> _openPrecise(
  WidgetTester tester,
  AppInteraction interaction, {
  Duration position = const Duration(seconds: 120),
  Duration duration = const Duration(minutes: 10),
  Size? size,
  PlayerPrefs prefs = const PlayerPrefs(),
  MediaPreviews? previews,
}) async {
  final h = await _open(
    tester,
    interaction,
    position: position,
    duration: duration,
    size: size,
    prefs: prefs,
    previews: previews,
  );
  if (interaction == AppInteraction.tv) {
    await h.backend.pause();
    await tester.pump();
    h.log.entries.clear();
    await h.focusTv('seek');
    await h.press(_select);
  } else {
    expect(_slot, findsNothing);
    await h.press(_precise);
  }
  await _rest(tester);
  expect(h.page.previewTarget, position);
  return h;
}

/// Drags on the timeline from [from], as a fraction of its width.
Future<HarnessPointer> _grab(
  PlayerHarness h,
  double from, {
  PointerDeviceKind kind = PointerDeviceKind.touch,
}) async {
  final bar = h.tester.getRect(h.seekBar);
  final at = bar.centerLeft + Offset(bar.width * from, 0);
  final drag = await h.pointerDown(at - const Offset(40, 0), kind: kind);
  await drag.moveBy(const Offset(30, 0));
  await drag.moveBy(const Offset(10, 0));
  await h.tester.pump();
  return drag;
}

void main() {
  group('the timeline button', () {
    for (final (name, interaction, size) in [
      ('phone', AppInteraction.mobile, const Size(844, 390)),
      ('portrait phone', AppInteraction.mobile, const Size(390, 844)),
      ('tablet', AppInteraction.mobile, const Size(1180, 820)),
      ('desktop', AppInteraction.desktop, const Size(1280, 720)),
    ]) {
      testWidgets('$name: opens, moves and confirms once', (tester) async {
        final h = await _openPrecise(tester, interaction, size: size);
        expect(_discard, findsOneWidget);
        // Two minutes, thirty seconds either way.
        final bar = tester.getRect(h.seekBar);
        await h.tapAt(bar.centerLeft + Offset(bar.width * .75, 0));
        await tester.pump();
        expect(h.page.previewTarget, _near(135, .6));
        final drag = await _grab(h, .75);
        await drag.moveBy(Offset(bar.width, 0));
        await tester.pump();
        expect(h.page.previewTarget, _s(150));
        await drag.up();
        await tester.pumpAndSettle();
        // Nothing but the button submits it.
        expect(h.page.previewTarget, _s(150));
        _expectUntouched(h);

        // Once, whatever takes the place of the button.
        final button = tester.getCenter(_slot);
        await h.tap(_slot);
        await tester.pump();
        expect(_discard, findsNothing);
        await h.tapAt(button);
        await tester.pump();
        expect(h.backend.seeks, [_s(150)]);
        expect(h.page.previewTarget, isNull);
        await tester.pumpAndSettle();
      });

      testWidgets('$name: discards without a seek', (tester) async {
        final h = await _openPrecise(tester, interaction, size: size);
        await h.tap(_discard);
        await tester.pump();
        expect(h.page.previewTarget, isNull);
        expect(_discard, findsNothing);
        _expectUntouched(h);
        await tester.pumpAndSettle();
      });
    }

    testWidgets('a double tap opens it and submits nothing', (tester) async {
      _useScreenReader(tester);
      final h = await _open(tester, AppInteraction.desktop);
      await h.tap(_slot);
      await tester.pump(const Duration(milliseconds: 80));
      await h.tap(_slot);
      await tester.pump();
      expect(h.page.previewTarget, _s(120));
      _expectUntouched(h);
      await h.tap(_discard);
      await tester.pumpAndSettle();
    });

    testWidgets('unknown length and live media have none', (tester) async {
      final h = await _open(
        tester,
        AppInteraction.desktop,
        duration: Duration.zero,
      );
      expect(_slot, findsNothing);
      await h.press(_precise);
      await tester.pump();
      expect(h.page.previewTarget, isNull);
      h.backend.report(duration: _s(600), canSeek: false);
      await tester.pump();
      expect(_slot, findsNothing);
      await h.press(_precise);
      await tester.pump();
      expect(h.page.previewTarget, isNull);
      _expectUntouched(h);
      await tester.pumpAndSettle();
    });
  });

  group('range', () {
    for (final (name, position, length, first, last) in [
      ('the start', 5, 600, 0, 60),
      ('the end', 598, 600, 540, 600),
      ('a short clip', 10, 40, 0, 20),
      ('a very long title', 14400, 28800, 14280, 14520),
    ]) {
      testWidgets('$name: stays inside, without a jump', (tester) async {
        final h = await _openPrecise(
          tester,
          AppInteraction.desktop,
          position: _s(position),
          duration: _s(length),
        );
        final bar = tester.getRect(h.seekBar);
        await h.tapAt(bar.centerLeft + const Offset(.1, 0));
        await tester.pump();
        expect(h.page.previewTarget, _near(first, .2));
        await h.tapAt(bar.centerRight - const Offset(.1, 0));
        await tester.pump();
        expect(h.page.previewTarget, _near(last, .2));
        // Keys go on; the range follows them up to the end of the media.
        for (var i = 0; i < 3; i++) {
          await h.press(_right);
        }
        await tester.pump();
        expect(
          h.page.previewTarget,
          _near(last + 3 > length ? length : last + 3, .2),
        );
        _expectUntouched(h);
        await h.press(_escape);
        await tester.pumpAndSettle();
      });
    }
  });

  group('dragging up', () {
    testWidgets('coarse, precise and back', (tester) async {
      final h = await _open(tester, AppInteraction.mobile);
      final drag = await _grab(h, .5);
      final width = tester.getRect(h.seekBar).width;
      final coarse = h.page.previewTarget!;
      expect(coarse, _near(300, 2));
      await drag.moveBy(const Offset(0, -80));
      await tester.pump();
      // Letting go submits it, so there are no buttons to end it.
      expect(_discard, findsNothing);
      expect(h.page.previewTarget, coarse);
      await drag.moveBy(Offset(width / 10, 0));
      await tester.pump();
      expect(h.page.previewTarget! - coarse, _near(6.5, 1));
      // A little lower is still precise.
      await drag.moveBy(const Offset(0, 25));
      await tester.pump();
      expect(h.page.previewTarget! - coarse, _near(6.5, 1));
      // Back on the timeline the target is under the finger again.
      await drag.moveBy(const Offset(0, 55));
      await tester.pump();
      expect(h.page.previewTarget, _near(360, 2));
      _expectUntouched(h);
      await drag.up();
      await tester.pumpAndSettle();
      expect(h.backend.seeks, [_near(360, 2)]);
    });

    testWidgets('letting go seeks at once', (tester) async {
      final h = await _open(tester, AppInteraction.mobile);
      expect(_slot, findsNothing);
      final drag = await _grab(h, .5);
      await drag.moveBy(const Offset(0, -80));
      await drag.moveBy(const Offset(20, 0));
      await tester.pump();
      _expectUntouched(h);
      final target = h.page.previewTarget!;
      expect(_slot, findsNothing);
      await drag.up();
      await tester.pump();
      expect(h.backend.seeks, [target]);
      expect(h.page.previewTarget, isNull);
      // The next drag may follow at once.
      final next = await _grab(h, .5);
      expect(h.page.previewTarget, _near(300, 2));
      await next.up();
      await tester.pumpAndSettle();
      expect(h.backend.seeks, hasLength(2));
      expect(_discard, findsNothing);
    });

    testWidgets('back at the origin letting go drops it', (tester) async {
      final h = await _open(tester, AppInteraction.mobile);
      final width = tester.getRect(h.seekBar).width;
      final drag = await _grab(h, .22);
      await drag.moveBy(const Offset(0, -80));
      await tester.pump();
      final target = h.page.previewTarget!;
      expect(target, _near(132, 2));
      await drag.moveBy(
        Offset(-width * (target - _s(120)).inMilliseconds / 60000, 0),
      );
      await tester.pump();
      expect(h.page.previewTarget, _s(120));
      expect(_hint(tester, _l(tester).plSeekReleaseToCancel), findsOneWidget);
      await drag.up();
      await tester.pumpAndSettle();
      expect(h.page.previewTarget, isNull);
      _expectUntouched(h);
    });

    testWidgets('a mouse that strays from the bar stays coarse', (
      tester,
    ) async {
      final h = await _open(tester, AppInteraction.desktop);
      final drag = await _grab(h, .5, kind: PointerDeviceKind.mouse);
      await drag.moveBy(const Offset(0, -200));
      await tester.pump();
      expect(_discard, findsNothing);
      await drag.up();
      await tester.pumpAndSettle();
      expect(h.backend.seeks, [_near(300, 2)]);
    });

    testWidgets('a second finger before letting go drops it', (tester) async {
      final h = await _open(tester, AppInteraction.mobile);
      final drag = await _grab(h, .5);
      await drag.moveBy(const Offset(0, -80));
      await tester.pump();
      final other = await h.pointerDown(h.videoAt(.2, .3));
      await tester.pump();
      expect(h.page.previewTarget, isNull);
      await other.up();
      await drag.up();
      await tester.pumpAndSettle();
      _expectUntouched(h);
    });
  });

  group('back at the origin', () {
    testWidgets('one haptic however much it jitters, then nothing to do', (
      tester,
    ) async {
      final h = await _open(tester, AppInteraction.mobile);
      final haptics = _haptics(tester);
      final bar = tester.getRect(h.seekBar);
      final drag = await _grab(h, .4);
      final origin = bar.width * .2, here = bar.width * .4;
      await drag.moveBy(Offset(origin - here, 0));
      await tester.pump();
      expect(h.page.previewTarget, _s(120));
      expect(_hint(tester, _l(tester).plSeekReleaseToCancel), findsOneWidget);
      expect(haptics, hasLength(1));
      for (var i = 0; i < 10; i++) {
        await drag.moveBy(Offset(i.isEven ? 11 : -11, 0));
        await tester.pump();
        expect(h.page.previewTarget, _s(120));
      }
      expect(haptics, hasLength(1));
      // Away from it the target can be chosen again, and coming back is new.
      await drag.moveBy(const Offset(40, 0));
      await tester.pump();
      expect(h.page.previewTarget, isNot(_s(120)));
      expect(_hint(tester, _l(tester).plSeekReleaseToCancel), findsNothing);
      await drag.moveBy(const Offset(-40, 0));
      await tester.pump();
      expect(haptics, hasLength(2));
      await drag.up();
      await tester.pumpAndSettle();
      expect(h.page.previewTarget, isNull);
      _expectUntouched(h);
    });

    testWidgets('a swipe on the video does the same', (tester) async {
      final h = await _open(tester, AppInteraction.mobile);
      final haptics = _haptics(tester);
      final drag = await h.pointerDown(h.videoAt(.3, .3));
      // The swipe counts from where it is recognized.
      await drag.moveBy(const Offset(40, 0));
      await drag.moveBy(const Offset(160, 0));
      await tester.pump();
      expect(h.page.previewTarget, isNot(_s(120)));
      await drag.moveBy(const Offset(-157, 0));
      await tester.pump();
      expect(h.page.previewTarget, _s(120));
      expect(haptics, hasLength(1));
      await drag.up();
      await tester.pumpAndSettle();
      _expectUntouched(h);
    });

    testWidgets('a short drag that never left it still seeks', (tester) async {
      final h = await _open(tester, AppInteraction.desktop);
      final haptics = _haptics(tester);
      final bar = tester.getRect(h.seekBar);
      final drag = await h.pointerDown(
        bar.centerLeft + Offset(bar.width * .2, 0),
        kind: PointerDeviceKind.mouse,
      );
      await drag.moveBy(const Offset(3, 0));
      await drag.moveBy(const Offset(3, 0));
      await drag.up();
      await tester.pumpAndSettle();
      expect(haptics, isEmpty);
      expect(h.backend.seeks, hasLength(1));
      expect(h.backend.seeks.single, greaterThan(_s(120)));
    });

    testWidgets('precise: named, but only the buttons end it', (tester) async {
      final h = await _openPrecise(tester, AppInteraction.mobile);
      final haptics = _haptics(tester);
      final bar = tester.getRect(h.seekBar);
      final drag = await _grab(h, .8);
      await drag.moveBy(Offset(-bar.width * .3 + 3, 0));
      await tester.pump();
      expect(h.page.previewTarget, _s(120));
      expect(_hint(tester, _l(tester).plSeekOrigin), findsOneWidget);
      expect(haptics, hasLength(1));
      await drag.up();
      await tester.pumpAndSettle();
      expect(h.page.previewTarget, _s(120));
      _expectUntouched(h);
      await h.tap(_discard);
      await tester.pumpAndSettle();
      _expectUntouched(h);
    });
  });

  group('keyboard', () {
    for (final (name, interaction, prefs) in [
      ('classic', AppInteraction.desktop, const PlayerPrefs()),
      (
        'edge',
        AppInteraction.desktop,
        const PlayerPrefs(
          windowControls: DesktopControlsMode.edge,
          fullscreenControls: DesktopControlsMode.edge,
        ),
      ),
      ('tablet', AppInteraction.mobile, const PlayerPrefs()),
    ]) {
      testWidgets('$name: opens from hidden controls, Enter confirms once', (
        tester,
      ) async {
        final h = await _open(tester, interaction, prefs: prefs);
        await tester.pump(const Duration(seconds: 6));
        await tester.pumpAndSettle();
        expect(h.page.controlsVisibility.value, isFalse);
        await h.press(_precise);
        await _rest(tester);
        expect(_discard.hitTestable(), findsOneWidget);
        await h.press(_right);
        await h.press(_right);
        await h.press(_left);
        await tester.pump();
        expect(h.page.previewTarget, _s(121));
        await tester.pump(const Duration(seconds: 10));
        expect(_discard.hitTestable(), findsOneWidget);
        _expectUntouched(h);
        await h.press(_enter);
        await h.press(_enter);
        await tester.pump();
        expect(h.backend.seeks, [_s(121)]);
        await tester.pumpAndSettle();
        // The arrows jump again.
        await h.press(_right);
        await tester.pumpAndSettle();
        expect(h.backend.seeks, [_s(121), _s(131)]);
      });

      testWidgets('$name: Escape ends it and nothing else', (tester) async {
        final h = await _open(tester, interaction, prefs: prefs);
        await h.press(_precise);
        await h.press(_right);
        await tester.pump();
        await h.press(_escape);
        await tester.pump();
        expect(h.page.previewTarget, isNull);
        _expectUntouched(h);
        await h.press(_escape);
        await tester.pumpAndSettle();
        expect(h.exits, 1);
      });
    }

    testWidgets('refines what the timeline previews', (tester) async {
      final h = await _open(tester, AppInteraction.desktop);
      for (var i = 0; i < 20; i++) {
        await h.press(LogicalKeyboardKey.tab);
        await tester.pump();
        if (find.byKey(const Key('seek-focus')).evaluate().isNotEmpty) break;
      }
      await h.press(_right);
      await h.press(_right);
      await h.press(_precise);
      await tester.pump();
      expect(h.page.previewTarget, _s(140));
      await h.press(_left);
      await tester.pump();
      expect(h.page.previewTarget, _s(139));
      expect(find.byKey(const Key('seek-focus')), findsOneWidget);
      await h.press(_escape);
      await tester.pump();
      _expectUntouched(h);
      // The focus is where it was.
      expect(find.byKey(const Key('seek-focus')), findsOneWidget);
      await tester.pumpAndSettle();
    });

    testWidgets('Tab reaches the button, and it keeps the focus', (
      tester,
    ) async {
      _useScreenReader(tester);
      final h = await _open(tester, AppInteraction.desktop);
      String? tip() => FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<Tooltip>()
          ?.message;
      final l = _l(tester);
      for (var i = 0; i < 30 && tip() != l.plPreciseSeek; i++) {
        await h.press(LogicalKeyboardKey.tab);
        await tester.pump();
      }
      expect(tip(), l.plPreciseSeek);
      await h.press(_enter);
      await _rest(tester);
      expect(tip(), l.plShortcutCommit);
      await h.press(_right);
      await h.press(_enter);
      await _rest(tester);
      expect(h.backend.seeks, [_s(121)]);
      expect(tip(), l.plPreciseSeek);

      await h.press(_enter);
      await _rest(tester);
      for (var i = 0; i < 30 && tip() != l.plShortcutDiscard; i++) {
        await h.press(LogicalKeyboardKey.tab);
        await tester.pump();
      }
      await h.press(_enter);
      await _rest(tester);
      expect(h.page.previewTarget, isNull);
      expect(h.backend.seeks, hasLength(1));
      expect(tip(), l.plPreciseSeek);
    });
  });

  group('TV', () {
    testWidgets('OK opens it, arrows move a second, OK confirms once', (
      tester,
    ) async {
      final h = await _openPrecise(tester, AppInteraction.tv);
      await h.press(_right);
      await h.press(_right);
      await h.press(_left);
      await tester.pump();
      expect(h.page.previewTarget, _s(121));
      _expectUntouched(h);
      await h.press(_select);
      await h.press(_select);
      await tester.pump();
      expect(h.backend.seeks, [_s(121)]);
      expect(h.page.previewTarget, isNull);
      expect(h.backend.value.status, PlaybackStatus.paused);
      await tester.pumpAndSettle();
    });

    testWidgets('up refines a preview, down leaves it, Back drops all', (
      tester,
    ) async {
      final h = await _open(tester, AppInteraction.tv);
      await h.press(_down);
      await tester.pumpAndSettle();
      await h.focusTv('seek');
      await h.press(_right);
      await h.press(_right);
      await tester.pump();
      expect(find.textContaining(_l(tester).tvPreciseHint), findsOneWidget);
      await h.press(_up);
      await h.press(_right);
      await tester.pump();
      expect(h.page.previewTarget, _s(141));
      expect(find.textContaining(_l(tester).tvPreciseHint), findsNothing);
      await h.press(_down);
      await h.press(_right);
      await tester.pump();
      expect(h.page.previewTarget, _s(151));
      await h.press(_up);
      await h.press(_goBack);
      await tester.pump();
      expect(h.page.previewTarget, isNull);
      expect(h.page.controlsVisibility.value, isTrue);
      await h.press(_goBack);
      await tester.pump();
      expect(h.page.controlsVisibility.value, isFalse);
      _expectUntouched(h);
      await h.press(_goBack);
      await tester.pumpAndSettle();
      expect(h.exits, 1);
    });

    testWidgets('a held arrow moves at a bounded rate', (tester) async {
      final h = await _openPrecise(tester, AppInteraction.tv);
      await h.keyDown(_right);
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        await h.keyRepeat(_right);
      }
      await h.keyUp(_right);
      await tester.pump();
      // One second, then five at most five times a second.
      expect(h.page.previewTarget, greaterThan(_s(130)));
      expect(h.page.previewTarget, lessThanOrEqualTo(_s(146)));
      _expectUntouched(h);
      await h.press(_goBack);
      await tester.pumpAndSettle();
    });
  });

  group('accidents', () {
    testWidgets('taps, holds and vertical drags on the video do nothing', (
      tester,
    ) async {
      final h = await _openPrecise(tester, AppInteraction.mobile);
      final at = h.videoAt(.8, .3);
      await h.tapAt(at);
      await tester.pump(const Duration(milliseconds: 60));
      await h.tapAt(at);
      await _rest(tester);
      final hold = await h.pointerDown(at);
      await tester.pump(const Duration(seconds: 1));
      await hold.up();
      final volume = h.backend.value.volume;
      final drag = await h.pointerDown(at);
      await drag.moveBy(const Offset(0, 40));
      await drag.moveBy(const Offset(0, 40));
      await drag.up();
      await _rest(tester);
      expect(h.backend.value.volume, volume);
      expect(h.backend.speedRequests.where((s) => s != 1), isEmpty);
      expect(h.page.previewTarget, _s(120));
      expect(_discard.hitTestable(), findsOneWidget);
      _expectUntouched(h);
      await h.tap(_discard);
      await tester.pumpAndSettle();
    });

    testWidgets('a swipe on the video moves the precise target', (
      tester,
    ) async {
      final h = await _openPrecise(tester, AppInteraction.mobile);
      final drag = await h.pointerDown(h.videoAt(.3, .3));
      await drag.moveBy(const Offset(40, 0));
      await drag.moveBy(const Offset(169, 0));
      await tester.pump();
      expect(h.page.previewTarget, _near(132, .5));
      await drag.up();
      await tester.pumpAndSettle();
      expect(h.page.previewTarget, _near(132, .5));
      _expectUntouched(h);
      await h.tap(_discard);
      await tester.pumpAndSettle();
    });

    for (final cancelled in [true, false]) {
      final name = cancelled ? 'a cancelled pointer' : 'a second finger';
      testWidgets('$name undoes only its drag', (tester) async {
        final h = await _openPrecise(tester, AppInteraction.mobile);
        final drag = await _grab(h, .8);
        expect(h.page.previewTarget, isNot(_s(120)));
        if (cancelled) {
          await drag.cancel();
        } else {
          final other = await h.pointerDown(h.videoAt(.2, .3));
          await drag.moveBy(const Offset(30, 0));
          await other.up();
          await drag.moveBy(const Offset(30, 0));
          await drag.up();
        }
        await tester.pumpAndSettle();
        expect(h.page.previewTarget, _s(120));
        expect(_discard, findsOneWidget);
        _expectUntouched(h);
        await h.tap(_discard);
        await tester.pumpAndSettle();
      });
    }

    testWidgets('desktop: a click on the video neither pauses nor ends it', (
      tester,
    ) async {
      final h = await _openPrecise(tester, AppInteraction.desktop);
      await h.click(h.videoAt(.5, .3));
      await _rest(tester);
      expect(h.page.previewTarget, _s(120));
      _expectUntouched(h);
      await h.press(_escape);
      await tester.pumpAndSettle();
    });

    testWidgets('desktop: the wheel moves it over the timeline only', (
      tester,
    ) async {
      final h = await _openPrecise(tester, AppInteraction.desktop);
      await h.scroll(h.videoAt(.5, .3), const Offset(0, 100));
      await tester.pump(const Duration(seconds: 1));
      expect(h.page.previewTarget, _s(120));
      await h.scroll(tester.getCenter(h.seekBar), const Offset(0, 100));
      await tester.pump(const Duration(seconds: 1));
      expect(h.page.previewTarget, isIn([_s(119), _s(121)]));
      _expectUntouched(h);
      await h.press(_escape);
      await tester.pumpAndSettle();
    });
  });

  group('ends without a seek:', () {
    final triggers = <String, Future<void> Function(PlayerHarness h)>{
      'other media': (h) => h.openNext(),
      'a dropped connection': (h) async => h.backend.report(canSeek: false),
      'a playback error': (h) async =>
          h.backend.report(status: PlaybackStatus.error),
      'the background': (h) async {
        final binding = h.tester.binding;
        for (final state in const [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]) {
          binding.handleAppLifecycleStateChanged(state);
        }
      },
      'leaving': (h) => h.page.stopPlayback(),
      'a route on top': (h) async {
        unawaited(
          Navigator.of(h.page.context).push(
            PageRouteBuilder<void>(
              opaque: false,
              pageBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        );
        await h.tester.pump();
        await h.tester.pump();
        Navigator.of(h.page.context).pop();
      },
      'system Back': (h) async =>
          h.page.tvInputMode == TvInputMode.scrubbing &&
              AppExperience.isTelevision(h.page.context)
          ? h.page.handleTelevisionBack()
          : expect(h.page.handleBack(), isTrue),
    };
    for (final interaction in AppInteraction.values) {
      for (final MapEntry(key: name, value: trigger) in triggers.entries) {
        testWidgets('$name (${interaction.name})', (tester) async {
          final h = await _openPrecise(tester, interaction);
          await trigger(h);
          await tester.pump();
          expect(h.page.previewTarget, isNull);
          await tester.pumpAndSettle();
          expect(h.backend.seeks, isEmpty);
          expect(_discard, findsNothing);
          expect(h.exits, 0);
        });
      }

      testWidgets('leaving the page (${interaction.name})', (tester) async {
        final h = await _openPrecise(tester, interaction);
        await tester.pumpWidget(const SizedBox());
        expect(h.backend.seeks, isEmpty);
      });
    }

    testWidgets('picture in picture', (tester) async {
      const channel = MethodChannel('openplayx/picture_in_picture');
      final messenger = tester.binding.defaultBinaryMessenger;
      Future<void> changed(bool active) => messenger.handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall('changed', active),
        ),
        (_) {},
      );
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'enter') await changed(true);
        if (call.method == 'exit') await changed(false);
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final h = await _openPrecise(tester, AppInteraction.desktop);
      await h.tap(find.byTooltip(_l(tester).plPictureInPicture));
      await tester.pumpAndSettle();
      expect(h.page.previewTarget, isNull);
      expect(_discard, findsNothing);
      _expectUntouched(h);
    });

    testWidgets('another way to seek, which goes ahead', (tester) async {
      final h = await _openPrecise(tester, AppInteraction.desktop);
      await h.tap(find.byTooltip(_l(tester).forward(10)));
      await tester.pumpAndSettle();
      expect(h.page.previewTarget, isNull);
      expect(h.backend.seeks, [_s(130)]);
    });

    testWidgets('a panel', (tester) async {
      final h = await _openPrecise(tester, AppInteraction.mobile);
      await h.tap(find.byKey(const Key('player-more')));
      await tester.pumpAndSettle();
      expect(h.page.previewTarget, isNull);
      _expectUntouched(h);
    });
  });

  testWidgets('an app that only lost the focus keeps it', (tester) async {
    final h = await _openPrecise(tester, AppInteraction.mobile);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(h.page.previewTarget, _s(120));
    _expectUntouched(h);
    await h.tap(_discard);
    await tester.pumpAndSettle();
  });

  testWidgets('turning the device keeps it', (tester) async {
    final h = await _openPrecise(tester, AppInteraction.mobile);
    final bar = tester.getRect(h.seekBar);
    await h.tapAt(bar.centerLeft + Offset(bar.width * .75, 0));
    await tester.pump();
    final target = h.page.previewTarget;
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(h.page.previewTarget, target);
    _expectUntouched(h);
    await h.tap(_slot);
    await tester.pumpAndSettle();
    expect(h.backend.seeks, [target]);
  });

  testWidgets('starts from the pending target, and discarding keeps that', (
    tester,
  ) async {
    final h = await _open(
      tester,
      AppInteraction.desktop,
      seekBehavior: const SeekBehavior.after(Duration(seconds: 1)),
    );
    await h.press(_right);
    await tester.pump();
    expect(h.backend.value.position, _s(120));
    await h.press(_precise);
    await tester.pump();
    expect(h.page.previewTarget, _s(130));
    await h.press(_right);
    await tester.pump(const Duration(seconds: 2));
    expect(h.page.previewTarget, _s(131));
    await h.press(_escape);
    await tester.pumpAndSettle();
    expect(h.backend.seeks, [_s(130)]);
    expect(h.backend.value.position, _s(130));
  });

  for (final paused in [false, true]) {
    testWidgets('leaves playback ${paused ? 'paused' : 'playing'}', (
      tester,
    ) async {
      final h = await _open(tester, AppInteraction.mobile);
      if (paused) await h.backend.pause();
      await tester.pump();
      h.log.entries.clear();
      final status = h.backend.value.status;
      await h.press(_precise);
      await _rest(tester);
      // The centre buttons make room.
      expect(_center, findsNothing);
      await h.tapAt(tester.getCenter(h.seekBar) + const Offset(50, 0));
      await tester.pump();
      await h.tap(_slot);
      await tester.pumpAndSettle();
      expect(h.backend.seeks, hasLength(1));
      expect(h.backend.value.status, status);
      expect(h.log.of(InteractionEvent.play), isEmpty);
      expect(h.log.of(InteractionEvent.pause), isEmpty);
      expect(_center, findsOneWidget);
    });
  }

  for (final (name, interaction, size, length) in [
    ('small phone', AppInteraction.mobile, const Size(320, 568), 7200),
    ('phone', AppInteraction.mobile, const Size(390, 844), 7200),
    ('low landscape', AppInteraction.mobile, const Size(568, 320), 600),
    ('narrow window', AppInteraction.desktop, const Size(480, 400), 7200),
    ('television', AppInteraction.tv, const Size(960, 540), 7200),
  ]) {
    testWidgets('$name: fits with large text, right to left', (tester) async {
      final h = await _open(
        tester,
        interaction,
        size: size,
        duration: _s(length),
        wrap: (page) => Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: page,
            ),
          ),
        ),
      );
      if (interaction == AppInteraction.tv) {
        await h.press(_down);
        await tester.pumpAndSettle();
        await h.focusTv('seek');
        await h.press(_select);
        await _rest(tester);
        expect(h.page.previewTarget, _s(120));
      } else {
        await h.press(_precise);
        await _rest(tester);
        final bar = tester.getRect(h.seekBar);
        expect(bar.width, greaterThan(100));
        // Later is to the right, as on the coarse timeline.
        await h.tapAt(bar.centerLeft + Offset(bar.width * .75, 0));
        await tester.pump();
        expect(h.page.previewTarget, _near(135, 1));
        expect(_discard.hitTestable(), findsOneWidget);
        expect(_slot.hitTestable(), findsOneWidget);
      }
      _expectUntouched(h);
      await h.press(_escape);
      await tester.pumpAndSettle();
    });
  }

  testWidgets('screen readers move it by a second and hear the time', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final h = await _openPrecise(tester, AppInteraction.mobile);
    final node = tester.getSemantics(
      find.bySemanticsLabel(_l(tester).playbackPosition).first,
    );
    expect(node.value, '02:00');
    expect(node.increasedValue, '02:01');
    tester.semantics.increase(
      find.semantics.byLabel(_l(tester).playbackPosition),
    );
    await tester.pump();
    expect(h.page.previewTarget, _s(121));
    _expectUntouched(h);
    await h.tap(_discard);
    await tester.pumpAndSettle();
    semantics.dispose();
  });

  group('pictures', () {
    /// Ten minutes of one thumbnail a second, a hundred on a sheet.
    Future<(MediaPreviews, List<int>)> source(WidgetTester tester) async {
      final bytes = (await tester.runAsync(() async {
        final recorder = ui.PictureRecorder();
        Canvas(recorder).drawColor(const Color(0xFF336699), BlendMode.src);
        final image = await recorder.endRecording().toImage(320, 180);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        image.dispose();
        return data!.buffer.asUint8List();
      }))!;
      final sheets = <int>[];
      return (
        MediaPreviews(
          id: 'media',
          grid: MediaPreviewGrid.tryCreate(
            width: 32,
            height: 18,
            columns: 10,
            rows: 10,
            count: 600,
            interval: const Duration(seconds: 1),
          )!,
          load: (sheet, cancelled) async {
            sheets.add(sheet);
            return bytes;
          },
        ),
        sheets,
      );
    }

    Rect? rect(WidgetTester tester, String name) {
      final found = find.byKey(Key('seek-preview-$name'));
      return found.evaluate().isEmpty ? null : tester.getRect(found);
    }

    for (final interaction in AppInteraction.values) {
      testWidgets('${interaction.name}: the ones beside it, never asked for', (
        tester,
      ) async {
        final (previews, sheets) = await source(tester);
        final h = await _openPrecise(
          tester,
          interaction,
          position: _s(101),
          previews: previews,
        );
        await tester.pump(MediaPreviewController.debounce);
        for (var i = 0; i < 40 && rect(tester, 'image') == null; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 5)),
          );
          await tester.pump();
        }
        final image = rect(tester, 'image')!;
        expect(rect(tester, 'before')!.right, lessThanOrEqualTo(image.left));
        expect(rect(tester, 'after')!.left, greaterThanOrEqualTo(image.right));
        final time = interaction == AppInteraction.desktop ? _label : _osd;
        expect(tester.getCenter(time).dx, closeTo(image.center.dx, 1));
        // The picture before the first of this sheet is on another one.
        await h.press(_left);
        await tester.pump();
        expect(h.page.previewTarget, _s(100));
        expect(rect(tester, 'image'), isNotNull);
        expect(rect(tester, 'before'), isNull);
        expect(rect(tester, 'after'), isNotNull);
        await tester.pump(const Duration(seconds: 1));
        expect(sheets, [1]);
        _expectUntouched(h);
        await h.press(_escape);
        await tester.pumpAndSettle();
      });
    }
  });
}
