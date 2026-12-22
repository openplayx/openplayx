import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../support/player_harness.dart';

const _edge = PlayerPrefs(
  windowControls: DesktopControlsMode.edge,
  fullscreenControls: DesktopControlsMode.edge,
);
const _desktops = [
  TargetPlatform.macOS,
  TargetPlatform.windows,
  TargetPlatform.linux,
];
const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;
const _tab = LogicalKeyboardKey.tab;
const _escape = LogicalKeyboardKey.escape;
const _player = 'player-keyboard', _timeline = 'player-timeline';

Duration _s(int seconds) => Duration(seconds: seconds);

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

/// The tooltip of the focused control, else the name of its node.
String? _focused() {
  final node = FocusManager.instance.primaryFocus;
  final context = node?.context;
  if (node == null || context == null) return null;
  if (node.debugLabel case final name?
      when name == _player || name == _timeline) {
    return name;
  }
  return context.findAncestorWidgetOfExactType<Tooltip>()?.message ??
      node.debugLabel ??
      '$node';
}

Future<PlayerHarness> _open(
  WidgetTester tester, {
  AppInteraction interaction = AppInteraction.desktop,
  TargetPlatform? platform,
  PlayerPrefs prefs = const PlayerPrefs(),
  Size? size,
}) => PlayerHarness.open(
  tester,
  interaction,
  position: _s(120),
  platform: platform,
  prefs: prefs,
  size: size,
);

Future<PlayerHarness> _openPad(WidgetTester tester) => _open(
  tester,
  interaction: AppInteraction.mobile,
  platform: TargetPlatform.iOS,
  size: const Size(1180, 820),
);

/// Presses Tab until [target] has the focus; returns what was passed.
Future<List<String?>> _tabTo(PlayerHarness h, String target) async {
  final passed = <String?>[];
  while (_focused() != target) {
    if (passed.length > 40) fail('Tab never reaches $target: $passed');
    await h.press(_tab);
    await h.tester.pump();
    passed.add(_focused());
  }
  return passed;
}

/// Lets every hide timer and fade end.
Future<void> _idle(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpAndSettle();
}

/// Whether the focused control is outlined.
bool _outlined() {
  final context = FocusManager.instance.primaryFocus!.context!;
  if (_focused() == _timeline) {
    return find.byKey(const Key('seek-focus')).evaluate().isNotEmpty;
  }
  var found = false;
  context.visitAncestorElements((element) {
    if (element.widget case DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(:final border?),
    )) {
      found = border.top.width >= 2;
    }
    return !found && element.widget is! PlayerPage;
  });
  return found;
}

bool _shown(PlayerHarness h) => h.page.controlsVisibility.value;

Future<void> _chord(
  PlayerHarness h,
  List<LogicalKeyboardKey> modifiers,
  LogicalKeyboardKey key,
) async {
  for (final modifier in modifiers) {
    await h.keyDown(modifier);
  }
  await h.press(key);
  for (final modifier in modifiers.reversed) {
    await h.keyUp(modifier);
  }
  await h.tester.pump();
}

int _count(PlayerHarness h, InteractionEvent event) => h.log.of(event).length;
int _cancels(PlayerHarness h) =>
    h.log.intents(PlaybackIntentKind.seekCancel).length;
Duration? _preview(PlayerHarness h) =>
    h.log.intents(PlaybackIntentKind.seekPreview).lastOrNull?.target;

final _help = find.byKey(const Key('panel-help'));
final _previewCard = find.byKey(const Key('seek-feedback'));

void _mockPip(WidgetTester tester) {
  const channel = MethodChannel('openplayx/picture_in_picture');
  final messenger = tester.binding.defaultBinaryMessenger;
  Future<void> changed(bool active) => messenger.handlePlatformMessage(
    channel.name,
    const StandardMethodCodec().encodeMethodCall(MethodCall('changed', active)),
    (_) {},
  );
  messenger.setMockMethodCallHandler(channel, (call) async {
    if (call.method == 'enter') await changed(true);
    if (call.method == 'exit') await changed(false);
    return true;
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
}

void main() {
  group('timeline', () {
    testWidgets('arrows preview and Enter commits once', (tester) async {
      final h = await _open(tester);
      await _tabTo(h, _timeline);
      await h.press(_right);
      await h.press(_right);
      await tester.pump();
      expect(_preview(h), _s(140));
      expect(_previewCard, findsOneWidget);
      await h.press(_left);
      await h.keyDown(_right);
      await h.keyRepeat(_right);
      await h.keyUp(_right);
      await tester.pump();
      expect(_preview(h), _s(150));
      expect(h.backend.seeks, isEmpty);
      await h.keyDown(LogicalKeyboardKey.enter);
      await h.keyRepeat(LogicalKeyboardKey.enter);
      await h.keyUp(LogicalKeyboardKey.enter);
      await h.press(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(h.backend.seeks, [_s(150)]);
      expect(_previewCard, findsNothing);
      expect(_focused(), _timeline);
      // The next preview starts from there.
      await h.press(_right);
      expect(_preview(h), _s(160));
      await h.press(_escape);
      await _idle(tester);
    });

    testWidgets('Escape drops the preview, without a seek or an exit', (
      tester,
    ) async {
      final h = await _open(tester);
      await _tabTo(h, _timeline);
      await h.press(_right);
      await tester.pump();
      await h.keyDown(_escape);
      await h.keyRepeat(_escape);
      await h.keyRepeat(_escape);
      await h.keyUp(_escape);
      await tester.pump();
      expect(_cancels(h), 1);
      expect(_previewCard, findsNothing);
      expect(h.exits, 0);
      expect(_focused(), _timeline);
      await h.press(LogicalKeyboardKey.enter);
      await _idle(tester);
      expect(h.backend.seeks, isEmpty);
    });

    testWidgets('Home and End go to the ends, which clamp', (tester) async {
      final h = await _open(tester);
      await _tabTo(h, _timeline);
      await h.press(LogicalKeyboardKey.home);
      expect(_preview(h), Duration.zero);
      await h.press(_left);
      expect(_preview(h), Duration.zero);
      await h.press(LogicalKeyboardKey.end);
      expect(_preview(h), const Duration(minutes: 10));
      await h.press(_right);
      expect(_preview(h), const Duration(minutes: 10));
      await h.press(LogicalKeyboardKey.home);
      expect(h.backend.seeks, isEmpty);
      await h.press(LogicalKeyboardKey.numpadEnter);
      expect(h.backend.seeks, [Duration.zero]);
      await tester.pump();
      await tester.pumpWidget(const SizedBox());
    });

    for (final platform in _desktops) {
      testWidgets('modified arrows keep their lengths (${platform.name})', (
        tester,
      ) async {
        final h = await _open(tester, platform: platform);
        final apple = platform == TargetPlatform.macOS;
        final primary = apple
            ? LogicalKeyboardKey.metaLeft
            : LogicalKeyboardKey.controlLeft;
        final other = apple
            ? LogicalKeyboardKey.controlLeft
            : LogicalKeyboardKey.metaLeft;
        const shift = LogicalKeyboardKey.shiftLeft;
        const alt = LogicalKeyboardKey.altLeft;
        await _tabTo(h, _timeline);
        await _chord(h, [shift], _right);
        expect(_preview(h), _s(123));
        await _chord(h, [primary], _right);
        expect(_preview(h), _s(183));
        await _chord(h, [primary, alt], _right);
        expect(_preview(h), _s(483));
        await _chord(h, [other], _right);
        await _chord(h, [primary], LogicalKeyboardKey.home);
        expect(_preview(h), _s(483));
        expect(h.backend.seeks, isEmpty);
        await h.press(LogicalKeyboardKey.enter);
        await tester.pump();
        expect(h.backend.seeks, [_s(483)]);
        await tester.pump(_s(1));
      });
    }

    testWidgets('leaving it drops the preview', (tester) async {
      final h = await _open(tester);
      for (final leave in <Future<void> Function()>[
        () => h.press(_tab),
        () => h.click(h.videoAt(.5, .3)),
        () => h.press(LogicalKeyboardKey.keyI),
        h.openNext,
      ]) {
        final before = _cancels(h);
        await _tabTo(h, _timeline);
        await h.press(_right);
        await tester.pump();
        expect(_previewCard, findsOneWidget);
        await leave();
        await tester.pump();
        expect(_focused(), isNot(_timeline));
        expect(_cancels(h), before + 1);
        expect(_previewCard, findsNothing);
      }
      await _idle(tester);
      expect(h.backend.seeks, isEmpty);
    });

    testWidgets('without its focus the keys mean what they always did', (
      tester,
    ) async {
      final h = await _open(tester);
      await h.press(_right);
      await tester.pump();
      expect(h.backend.seeks, [_s(130)]);
      await h.press(LogicalKeyboardKey.home);
      await h.press(LogicalKeyboardKey.end);
      await h.press(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(h.backend.seeks, hasLength(1));
      expect(_preview(h), isNull);
      // On another control they stay global, too.
      await _tabTo(h, _l(tester).playerVolume);
      await h.press(_left);
      await tester.pump();
      expect(h.backend.seeks, [_s(130), _s(120)]);
      await h.press(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(h.backend.volumes, [95]);
      await tester.pump(_s(1));
    });

    testWidgets('space and volume still work on it', (tester) async {
      final h = await _open(tester);
      await _tabTo(h, _timeline);
      await h.press(_right);
      await h.press(LogicalKeyboardKey.arrowDown);
      await h.press(LogicalKeyboardKey.space);
      await tester.pump();
      expect(h.backend.volumes, [95]);
      expect(h.backend.value.status, PlaybackStatus.paused);
      expect(_previewCard, findsOneWidget);
      await h.press(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(h.backend.seeks, [_s(130)]);
      expect(h.backend.value.status, PlaybackStatus.paused);
      await tester.pump(_s(1));
    });

    testWidgets('media that cannot seek has no timeline to focus', (
      tester,
    ) async {
      final h = await _open(tester);
      await _tabTo(h, _timeline);
      await h.press(_right);
      h.backend.report(canSeek: false);
      await tester.pump();
      await tester.pump();
      expect(_focused(), isNot(_timeline));
      expect(_cancels(h), 1);
      for (var i = 0; i < 15; i++) {
        await h.press(_tab);
        await tester.pump();
        expect(_focused(), isNot(_timeline));
      }
    });
  });

  group('Tab', () {
    for (final prefs in [const PlayerPrefs(), _edge]) {
      final mode = prefs.windowControls.name;
      testWidgets('goes through the controls in order, all visible ($mode)', (
        tester,
      ) async {
        final h = await _open(tester, prefs: prefs);
        await _idle(tester);
        expect(h.page.desktopLayers, isEmpty);
        final l = _l(tester);
        final order = <String?>[];
        do {
          await h.press(_tab);
          await tester.pumpAndSettle();
          order.add(_focused());
          final node = FocusManager.instance.primaryFocus!;
          if (order.last == _player) break;
          // What has the focus is drawn, and can be clicked.
          expect(
            find.byWidget(node.context!.widget).hitTestable(),
            findsOneWidget,
            reason: '${order.last}',
          );
          expect(_outlined(), isTrue, reason: '${order.last}');
        } while (order.length < 40);
        expect(order, [
          l.back,
          l.rewind(10),
          l.pause,
          l.forward(10),
          l.playerVolume,
          l.audioTrack,
          l.subtitleTrack,
          l.playbackSpeed,
          l.plSettingsAndEffects,
          l.plFullscreen,
          _timeline,
          l.plPreciseSeek,
          _player,
        ]);
        await _idle(tester);
        expect(h.page.desktopLayers, isEmpty);
      });

      testWidgets('shows hidden controls and keeps them ($mode)', (
        tester,
      ) async {
        final h = await _open(tester, prefs: prefs);
        await _idle(tester);
        await h.press(_tab);
        await tester.pump();
        expect(_focused(), _l(tester).back);
        expect(h.page.desktopLayers, contains(ChromeLayer.top));
        await _idle(tester);
        expect(h.page.desktopLayers, contains(ChromeLayer.top));
        await h.press(LogicalKeyboardKey.space);
        await tester.pump();
        expect(h.exits, 1);
      });
    }

    testWidgets('back goes the other way', (tester) async {
      final h = await _open(tester);
      await _chord(h, [LogicalKeyboardKey.shiftLeft], _tab);
      expect(_focused(), _l(tester).plPreciseSeek);
      await _chord(h, [LogicalKeyboardKey.shiftLeft], _tab);
      expect(_focused(), _timeline);
      await _chord(h, [LogicalKeyboardKey.shiftLeft], _tab);
      expect(_focused(), _l(tester).plFullscreen);
    });

    testWidgets('the focused timeline has a visible outline', (tester) async {
      final h = await _open(tester);
      final ring = find.byKey(const Key('seek-focus'));
      expect(ring, findsNothing);
      await _tabTo(h, _timeline);
      expect(ring, findsOneWidget);
      await h.press(_tab);
      await tester.pump();
      expect(ring, findsNothing);
    });

    testWidgets('stays in an open panel, then finds the way back', (
      tester,
    ) async {
      final h = await _open(tester);
      final l = _l(tester);
      await _tabTo(h, l.playbackSpeed);
      await h.press(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      final panel = find.byKey(const Key('panel-speed'));
      expect(panel, findsOneWidget);
      for (var i = 0; i < 20; i++) {
        await h.press(_tab);
        await tester.pump();
        if (_focused() == _player) continue;
        final onSlider = FocusManager.instance.primaryFocus!.context!
            .findAncestorWidgetOfExactType<ShadSlider>();
        // The slider outlines its own thumb.
        expect(_outlined() || onSlider != null, isTrue);
        expect(
          find.descendant(
            of: panel,
            matching: find.byWidget(
              FocusManager.instance.primaryFocus!.context!.widget,
            ),
          ),
          findsOneWidget,
        );
      }
      await h.press(_escape);
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
      expect(h.exits, 0);
      expect(_focused(), _player);
      await h.press(LogicalKeyboardKey.space);
      await tester.pump();
      expect(panel, findsNothing);
      expect(h.backend.value.status, PlaybackStatus.paused);
      await h.press(LogicalKeyboardKey.space);
      await _idle(tester);
      expect(_shown(h), isFalse);
      await h.press(_tab);
      await tester.pump();
      expect(_focused(), l.playbackSpeed);
      expect(_shown(h), isTrue);
    });
  });

  group('the mouse leaves the focus to the player', () {
    for (final prefs in [const PlayerPrefs(), _edge]) {
      final mode = prefs.windowControls.name;

      /// The controls leave, and Space and the arrows work.
      Future<void> expectFree(
        PlayerHarness h,
        HarnessMouse mouse, [
        String? what,
      ]) async {
        final tester = h.tester;
        await mouse.moveTo(h.videoAt(.2, .5));
        await tester.pump();
        expect(_focused(), _player);
        if (h.backend.value.status != PlaybackStatus.playing) {
          await h.press(LogicalKeyboardKey.space);
          await tester.pump();
        }
        await _idle(tester);
        expect(h.page.desktopLayers, isEmpty, reason: '$what');
        final pauses = _count(h, InteractionEvent.pause);
        final seeks = h.backend.seeks.length;
        await h.press(LogicalKeyboardKey.space);
        await h.press(LogicalKeyboardKey.space);
        await h.press(_right);
        await tester.pump();
        expect(_count(h, InteractionEvent.pause), pauses + 1);
        expect(h.backend.seeks, hasLength(seeks + 1));
        expect(h.exits, 0);
        await _idle(tester);
      }

      testWidgets('drags of the volume and the timeline ($mode)', (
        tester,
      ) async {
        final h = await _open(tester, prefs: prefs);
        await h.backend.setVolume(50);
        await tester.pump();
        final volume = tester.getCenter(
          find.byTooltip(_l(tester).playerVolume),
        );
        final mouse = await h.mouse(volume);
        await mouse.moveTo(volume + const Offset(1, 0));
        await tester.pumpAndSettle();
        final slider = tester.getCenter(
          find.byKey(const Key('playback-volume')),
        );
        await mouse.moveTo(slider);
        await mouse.down(slider);
        for (var i = 1; i < 5; i++) {
          await mouse.moveTo(slider + Offset(i * 5, 0));
          await tester.pump();
        }
        await mouse.up();
        await tester.pump();
        expect(h.backend.value.volume, isNot(50));
        await expectFree(h, mouse);

        await mouse.moveTo(h.videoAt(.5, .97));
        await tester.pump();
        final bar = tester.getCenter(h.seekBar);
        await mouse.moveTo(bar);
        await mouse.down(bar);
        await mouse.moveTo(bar + const Offset(40, 0));
        await mouse.moveTo(bar + const Offset(80, 0));
        await tester.pump();
        await mouse.up();
        await tester.pump();
        expect(h.backend.seeks, hasLength(2));
        await expectFree(h, mouse);
      });

      testWidgets('clicks on every button, and what they open ($mode)', (
        tester,
      ) async {
        final h = await _open(tester, prefs: prefs);
        final l = _l(tester);
        await _idle(tester);
        final mouse = await h.mouse(h.videoAt(.2, .5));
        for (final name in [
          l.rewind(10),
          l.forward(10),
          l.pause,
          l.playerVolume,
          l.audioTrack,
          l.subtitleTrack,
          l.playbackSpeed,
          l.plSettingsAndEffects,
          l.plFullscreen,
        ]) {
          await h.press(LogicalKeyboardKey.keyI);
          await tester.pumpAndSettle();
          final at = tester.getCenter(find.byTooltip(name));
          await mouse.moveTo(at);
          await mouse.down(at);
          await tester.pump();
          await mouse.up();
          await tester.pumpAndSettle();
          expect(_focused(), _player, reason: name);
          final panel = find.byWidgetPredicate(
            (widget) => switch (widget.key) {
              ValueKey<String>(:final value) =>
                value.startsWith('panel-') && value != 'panel-barrier',
              _ => false,
            },
          );
          if (panel.evaluate().isNotEmpty) {
            if (name == l.audioTrack) {
              await h.press(_escape);
            } else if (name == l.plSettingsAndEffects) {
              await h.click(tester.getCenter(find.byTooltip(l.close)));
            } else {
              await h.click(h.videoAt(.2, .5));
            }
            await tester.pumpAndSettle();
            expect(panel, findsNothing, reason: name);
          }
          await expectFree(h, mouse, name);
        }
      });
    }

    for (final platform in _desktops) {
      for (final close in ['Escape', 'item', 'outside']) {
        testWidgets('the context menu (${platform.name}, $close)', (
          tester,
        ) async {
          final h = await _open(tester, platform: platform);
          await h.click(h.videoAt(.2, .5), button: kSecondaryButton);
          await tester.pumpAndSettle();
          final item = find.text(_l(tester).pause);
          expect(item, findsOneWidget);
          // Its keys are its own.
          await h.press(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          expect(h.backend.volumes, isEmpty);
          switch (close) {
            case 'Escape':
              await h.keyDown(_escape);
              await h.keyRepeat(_escape);
              await h.keyUp(_escape);
            case 'item':
              await h.tap(item);
            case _:
              await h.click(h.videoAt(.9, .5));
          }
          await tester.pumpAndSettle();
          expect(item, findsNothing);
          expect(h.exits, 0);
          expect(_focused(), _player);
          final paused = close == 'item';
          expect(_count(h, InteractionEvent.pause), paused ? 1 : 0);
          if (paused) await h.press(LogicalKeyboardKey.space);
          await _idle(tester);
          expect(_shown(h), isFalse);
          await h.press(LogicalKeyboardKey.space);
          await tester.pump();
          expect(h.backend.value.status, PlaybackStatus.paused);
        });
      }
    }

    testWidgets('a dialog gives the focus back', (tester) async {
      final h = await _open(tester);
      await _tabTo(h, _timeline);
      await _chord(h, [LogicalKeyboardKey.metaLeft], LogicalKeyboardKey.keyT);
      await tester.pumpAndSettle();
      expect(find.byType(ShadInput), findsOneWidget);
      await h.press(_escape);
      await tester.pumpAndSettle();
      expect(find.byType(ShadInput), findsNothing);
      expect(h.exits, 0);
      expect(_focused(), _player);
      await _idle(tester);
      expect(_shown(h), isFalse);
    });

    testWidgets('a control that goes away gives the focus back', (
      tester,
    ) async {
      final h = await _open(tester);
      await _tabTo(h, _l(tester).pause);
      await h.openNext();
      expect(_focused(), _player);
      await _idle(tester);
      expect(_shown(h), isFalse);
      // Hiding them by hand does as well.
      await _tabTo(h, _l(tester).pause);
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pumpAndSettle();
      expect(_shown(h), isFalse);
      expect(_focused(), _player);
    });
  });

  group('held keys', () {
    testWidgets('Space toggles once, on the player and on buttons', (
      tester,
    ) async {
      final h = await _open(tester);
      Future<void> hold(LogicalKeyboardKey key) async {
        await h.keyDown(key);
        for (var i = 0; i < 5; i++) {
          await h.keyRepeat(key);
        }
        await h.keyUp(key);
        await tester.pump();
      }

      int toggles() =>
          _count(h, InteractionEvent.pause) + _count(h, InteractionEvent.play);
      await hold(LogicalKeyboardKey.space);
      expect(toggles(), 1);
      await _tabTo(h, _l(tester).play);
      await hold(LogicalKeyboardKey.space);
      expect(toggles(), 2);
      await hold(LogicalKeyboardKey.enter);
      expect(toggles(), 3);
      await _tabTo(h, _l(tester).plFullscreen);
      await hold(LogicalKeyboardKey.space);
      expect(h.fullscreenCalls, [true]);
      expect(toggles(), 3);
    });

    testWidgets('quick volume steps add up while the player is slow', (
      tester,
    ) async {
      final h = await _open(tester);
      await h.backend.setVolume(50);
      final gate = Completer<void>();
      h.backend.volumeGate = gate.future;
      await h.keyDown(LogicalKeyboardKey.arrowUp);
      for (var i = 0; i < 3; i++) {
        await h.keyRepeat(LogicalKeyboardKey.arrowUp);
      }
      await h.keyUp(LogicalKeyboardKey.arrowUp);
      await h.press(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      gate.complete();
      await tester.pump();
      await tester.pump();
      expect(h.backend.value.volume, 65);
      await tester.pump(_s(1));
    });
  });

  group('Escape', () {
    testWidgets('closes one layer at a time, held or not', (tester) async {
      _mockPip(tester);
      final h = await _open(tester);
      Future<void> escape() async {
        await h.keyDown(_escape);
        for (var i = 0; i < 4; i++) {
          await h.keyRepeat(_escape);
          await tester.pump(const Duration(milliseconds: 50));
        }
        await h.keyUp(_escape);
        await tester.pumpAndSettle();
      }

      await h.press(LogicalKeyboardKey.keyF);
      await tester.pumpAndSettle();
      expect(h.fullscreenCalls, [true]);
      // A panel, below a preview.
      await h.press(LogicalKeyboardKey.question);
      await tester.pumpAndSettle();
      expect(_help, findsOneWidget);
      final bar = tester.getCenter(h.seekBar);
      await escape();
      expect(_help, findsNothing);
      expect(h.fullscreenCalls, [true]);

      final drag = await h.pointerDown(bar, kind: PointerDeviceKind.mouse);
      await drag.moveBy(const Offset(40, 0));
      await drag.moveBy(const Offset(40, 0));
      await tester.pump();
      expect(_previewCard, findsOneWidget);
      await escape();
      expect(_previewCard, findsNothing);
      expect(h.fullscreenCalls, [true]);
      await drag.up();
      await tester.pump();
      expect(h.backend.seeks, isEmpty);

      await escape();
      expect(h.fullscreenCalls, [true, false]);
      expect(h.exits, 0);

      await tester.tap(find.byTooltip(_l(tester).plPictureInPicture));
      await tester.pumpAndSettle();
      final leavePip = find.byTooltip(_l(tester).plExitPictureInPicture);
      expect(leavePip, findsOneWidget);
      await escape();
      expect(leavePip, findsNothing);
      expect(h.exits, 0);

      await escape();
      expect(h.exits, 1);
    });

    testWidgets('a panel, the lock, then the player', (tester) async {
      final h = await _openPad(tester);
      final l = _l(tester);
      await h.press(LogicalKeyboardKey.question);
      await tester.pumpAndSettle();
      expect(_help, findsOneWidget);
      await h.press(_escape);
      await tester.pumpAndSettle();
      expect(_help, findsNothing);
      await h.tap(find.byTooltip(l.morePlaybackSettings));
      await tester.pumpAndSettle();
      await h.tap(find.text(l.plLockShort));
      await tester.pumpAndSettle();
      expect(_focused(), _player);
      await h.press(_tab);
      await h.press(LogicalKeyboardKey.space);
      await h.press(LogicalKeyboardKey.question);
      await tester.pump();
      expect(_focused(), _player);
      expect(_help, findsNothing);
      expect(h.backend.value.status, PlaybackStatus.playing);
      await h.press(_escape);
      await tester.pump();
      expect(h.exits, 0);
      await h.press(LogicalKeyboardKey.space);
      await tester.pump();
      expect(h.backend.value.status, PlaybackStatus.paused);
      await h.press(_escape);
      await tester.pump();
      expect(h.exits, 1);
      await tester.pump(_s(5));
    });

    testWidgets('in full screen gives a focused control back', (tester) async {
      final h = await _open(tester);
      await h.press(LogicalKeyboardKey.keyF);
      await tester.pumpAndSettle();
      await _tabTo(h, _l(tester).subtitleTrack);
      await h.press(_escape);
      await tester.pumpAndSettle();
      expect(h.fullscreenCalls, [true, false]);
      expect(_focused(), _player);
      await _idle(tester);
      expect(_shown(h), isFalse);
    });

    for (final platform in [TargetPlatform.macOS, TargetPlatform.linux]) {
      testWidgets('a submenu, its menu, then full screen (${platform.name})', (
        tester,
      ) async {
        final h = await _open(tester, platform: platform);
        await h.press(LogicalKeyboardKey.keyF);
        await tester.pumpAndSettle();
        final mouse = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
          buttons: kSecondaryButton,
        );
        addTearDown(mouse.removePointer);
        await mouse.addPointer(location: h.videoAt(.2, .3));
        await mouse.down(h.videoAt(.2, .3));
        await mouse.up();
        await tester.pumpAndSettle();
        final l = _l(tester);
        final parent = find.text(l.plMenuVideo), child = find.text(l.plFitMode);
        await mouse.moveTo(tester.getCenter(parent));
        await tester.pumpAndSettle();
        expect(child, findsOneWidget);
        for (var i = 0; i < 3 && parent.evaluate().isNotEmpty; i++) {
          expect(h.fullscreenCalls, [true]);
          await h.keyDown(_escape);
          await h.keyRepeat(_escape);
          await h.keyUp(_escape);
          await tester.pumpAndSettle();
        }
        expect(parent, findsNothing);
        expect(h.fullscreenCalls, [true]);
        await h.press(_escape);
        await tester.pumpAndSettle();
        expect(h.fullscreenCalls, [true, false]);
        expect(h.exits, 0);
      });
    }
  });

  group('help', () {
    for (final (name, key, character) in [
      ('?', LogicalKeyboardKey.question, '?'),
      ('US', LogicalKeyboardKey.slash, '?'),
      ('German', LogicalKeyboardKey(0xdf), '?'),
      ('French', LogicalKeyboardKey.comma, '?'),
      ('Chinese', LogicalKeyboardKey.slash, '？'),
    ]) {
      testWidgets('opens with the question mark: $name', (tester) async {
        await _open(tester);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
        await tester.sendKeyDownEvent(
          key,
          physicalKey: PhysicalKeyboardKey.minus,
          character: character,
        );
        await tester.sendKeyUpEvent(
          key,
          physicalKey: PhysicalKeyboardKey.minus,
        );
        await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
        await tester.pumpAndSettle();
        expect(_help, findsOneWidget);
      });
    }

    testWidgets('a slash alone does not', (tester) async {
      final h = await _open(tester);
      await h.press(LogicalKeyboardKey.slash);
      await tester.pump();
      expect(_help, findsNothing);
    });

    testWidgets('can be read to its end without a mouse', (tester) async {
      final h = await _open(tester, size: const Size(900, 500));
      await h.press(LogicalKeyboardKey.question);
      await tester.pumpAndSettle();
      final last = find.text(_l(tester).plShortcutClose);
      expect(last.hitTestable(), findsNothing);
      for (var i = 0; i < 40; i++) {
        await h.press(LogicalKeyboardKey.arrowDown);
      }
      await tester.pumpAndSettle();
      expect(last.hitTestable(), findsOneWidget);
      expect(h.backend.volumes, isEmpty);
      await h.press(LogicalKeyboardKey.pageUp);
      await h.press(LogicalKeyboardKey.pageUp);
      await h.press(LogicalKeyboardKey.pageUp);
      await tester.pumpAndSettle();
      expect(last.hitTestable(), findsNothing);
    });

    testWidgets('a television has none', (tester) async {
      final h = await _open(tester, interaction: AppInteraction.tv);
      await _chord(h, [LogicalKeyboardKey.shiftLeft], LogicalKeyboardKey.slash);
      await tester.pumpAndSettle();
      expect(_help, findsNothing);
    });
  });

  testWidgets('typing is never a shortcut, composing neither', (tester) async {
    final h = await _open(tester);
    await _chord(h, [LogicalKeyboardKey.metaLeft], LogicalKeyboardKey.keyT);
    await tester.pumpAndSettle();
    final field = find.byType(EditableText);
    for (final composing in [
      TextRange.empty,
      const TextRange(start: 0, end: 2),
    ]) {
      tester.testTextInput.updateEditingValue(
        TextEditingValue(
          text: 'ni',
          selection: const TextSelection.collapsed(offset: 2),
          composing: composing,
        ),
      );
      await tester.pump();
      for (final key in [
        LogicalKeyboardKey.space,
        LogicalKeyboardKey.question,
        LogicalKeyboardKey.keyF,
        LogicalKeyboardKey.home,
        LogicalKeyboardKey.end,
        _left,
        _right,
        LogicalKeyboardKey.arrowUp,
      ]) {
        await h.keyDown(key);
        await h.keyRepeat(key);
        await h.keyUp(key);
        await tester.pump();
      }
    }
    expect(field, findsOneWidget);
    expect(h.backend.seeks, isEmpty);
    expect(h.backend.volumes, isEmpty);
    expect(h.fullscreenCalls, isEmpty);
    expect(_preview(h), isNull);
    expect(_help, findsNothing);
    expect(h.backend.value.status, PlaybackStatus.playing);
  });

  group('iPad with a keyboard', () {
    testWidgets('Tab, the timeline and Command work', (tester) async {
      final h = await _openPad(tester);
      final l = _l(tester);
      await _idle(tester);
      expect(_shown(h), isFalse);
      await h.press(_tab);
      await tester.pump();
      expect(_shown(h), isTrue);
      final passed = <String?>[];
      while (_focused() != _timeline && passed.length < 20) {
        expect(_outlined(), isTrue, reason: '${_focused()}');
        passed.add(_focused());
        await h.press(_tab);
        await tester.pump();
      }
      expect(
        passed,
        containsAllInOrder([l.pause, l.audioTrack, l.subtitleTrack]),
      );
      await _idle(tester);
      expect(_shown(h), isTrue);
      await _chord(h, [LogicalKeyboardKey.metaLeft], _right);
      expect(_preview(h), _s(180));
      await h.press(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(h.backend.seeks, [_s(180)]);
      // A touch gives the focus back; the controls leave as before.
      await h.tapAt(h.videoAt(.5, .3));
      await tester.pump(const Duration(milliseconds: 350));
      expect(_focused(), _player);
      expect(_shown(h), isFalse);
      await h.tapAt(h.videoAt(.5, .3));
      await tester.pump(const Duration(milliseconds: 350));
      expect(_shown(h), isTrue);
      await _idle(tester);
      expect(_shown(h), isFalse);
      await _chord(h, [LogicalKeyboardKey.metaLeft], _right);
      expect(h.backend.seeks, [_s(180), _s(240)]);
      await tester.pump(_s(1));
    });

    testWidgets('help shows Command and leaves out full screen', (
      tester,
    ) async {
      final h = await _openPad(tester);
      await h.press(LogicalKeyboardKey.question);
      await tester.pumpAndSettle();
      expect(find.text('⌘T'), findsOneWidget);
      expect(find.text(_l(tester).plFullscreen), findsNothing);
      await h.press(_escape);
      await _idle(tester);
      expect(_help, findsNothing);
      expect(_shown(h), isFalse);
    });
  });

  testWidgets('an error takes the focus from the controls it covers', (
    tester,
  ) async {
    final h = await _open(tester);
    await _tabTo(h, _l(tester).playbackSpeed);
    h.backend.report(status: PlaybackStatus.error);
    await tester.pumpAndSettle();
    expect(_focused(), _player);
    await h.press(_escape);
    await tester.pump();
    expect(h.exits, 1);
  });

  testWidgets('no timer outlives a page left in a preview', (tester) async {
    final h = await _open(tester);
    await _tabTo(h, _timeline);
    await h.press(_right);
    await tester.pump();
    await tester.pumpWidget(const SizedBox());
    expect(h.backend.seeks, isEmpty);
  });
}
