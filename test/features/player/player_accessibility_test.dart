import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/player/state/video_frame.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../support/player_harness.dart';

/// Media with a source, which can be tried again.
final _failing = SourceSelection(
  'movie.mkv',
  PlayableStream(Uri.https('media.example.test', '/movie')),
  ref: const ResourceRef('source', '/movie.mkv'),
);
const _tab = LogicalKeyboardKey.tab;

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

Future<PlayerHarness> _open(
  WidgetTester tester,
  AppInteraction interaction, {
  Size? size,
  PlayerPrefs prefs = const PlayerPrefs(),
}) => PlayerHarness.open(
  tester,
  interaction,
  position: const Duration(minutes: 2),
  size: size,
  prefs: prefs,
);

/// What a screen reader stops at, in order.
List<SemanticsData> _spoken(WidgetTester tester) => [
  for (final node in tester.semantics.simulatedAccessibilityTraversal())
    node.getSemanticsData(),
];

bool _taps(SemanticsData data) => data.hasAction(SemanticsAction.tap);

SemanticsData _node(WidgetTester tester, String label) {
  final found = [
    for (final data in _spoken(tester))
      if (data.label == label) data,
  ];
  expect(
    found,
    hasLength(1),
    reason: '$label in ${[for (final d in _spoken(tester)) d.label]}',
  );
  return found.single;
}

Future<void> _act(
  WidgetTester tester,
  String label, [
  SemanticsAction action = SemanticsAction.tap,
]) async {
  final node = tester.semantics.simulatedAccessibilityTraversal().singleWhere(
    (node) => node.label == label && node.getSemanticsData().hasAction(action),
  );
  tester.binding.performSemanticsAction(
    SemanticsActionEvent(
      type: action,
      viewId: tester.view.viewId,
      nodeId: node.id,
    ),
  );
  await tester.pump();
  await tester.pumpAndSettle();
}

/// Whether the focused control is outlined.
bool _outlined() {
  var found = false;
  FocusManager.instance.primaryFocus!.context!.visitAncestorElements((element) {
    if (element.widget case DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(:final border?),
    )) {
      found = border.top.width >= 2;
    }
    return !found;
  });
  return found;
}

/// Presses Tab until the focus is inside [target].
Future<bool> _tabInto(PlayerHarness h, Finder target) async {
  final element = target.evaluate().single;
  for (var i = 0; i < 60; i++) {
    await h.press(_tab);
    await h.tester.pump();
    var inside = false;
    FocusManager.instance.primaryFocus?.context?.visitAncestorElements((at) {
      inside = at == element;
      return !inside;
    });
    if (inside) return true;
  }
  return false;
}

void main() {
  for (final interaction in AppInteraction.values) {
    testWidgets('every control has a name, a role and a state '
        '(${interaction.name})', (tester) async {
      final semantics = tester.ensureSemantics();
      final h = await _open(tester, interaction);
      final l = _l(tester);
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      final controls = [
        for (final data in _spoken(tester))
          if (_taps(data)) data,
      ];
      expect(controls.length, greaterThan(6));
      for (final data in controls) {
        // One name, said once, and nothing of the icon.
        final lines = data.label.split('\n');
        expect(lines.toSet().length, lines.length, reason: data.label);
        expect(lines, isNot(contains('10')), reason: data.label);
      }
      for (final label in [l.rewind(10), l.pause, l.forward(10)]) {
        final data = _node(tester, label);
        expect(data.flagsCollection.isButton, isTrue, reason: label);
        expect(data.flagsCollection.isEnabled.toBoolOrNull(), isTrue);
        expect(_taps(data), isTrue, reason: label);
      }
      h.backend.report(status: PlaybackStatus.paused, canSeek: false);
      await tester.pumpAndSettle();
      _node(tester, l.play);
      for (final label in [l.rewind(10), l.forward(10)]) {
        final data = _node(tester, label);
        expect(data.flagsCollection.isEnabled.toBoolOrNull(), isFalse);
        expect(_taps(data), isFalse, reason: label);
      }
      semantics.dispose();
      await tester.pump(const Duration(seconds: 1));
    });
  }

  for (final interaction in [AppInteraction.desktop, AppInteraction.mobile]) {
    testWidgets('the volume is a slider beside its mute button '
        '(${interaction.name})', (tester) async {
      final semantics = tester.ensureSemantics();
      final h = await _open(tester, interaction);
      final l = _l(tester);
      final data = _node(tester, l.volume);
      expect(data.flagsCollection.isSlider, isTrue);
      expect(data.value, '100%');
      expect(data.decreasedValue, '95%');
      expect(data.hasAction(SemanticsAction.increase), isTrue);
      await _act(tester, l.volume, SemanticsAction.decrease);
      expect(h.backend.value.volume, 95);
      expect(_node(tester, l.volume).value, '95%');
      await _act(tester, l.plMute);
      expect(h.backend.value.volume, 0);
      expect(_node(tester, l.volume).value, '0%');
      await _act(tester, l.plUnmute);
      expect(h.backend.value.volume, 95);
      await _act(tester, l.volume, SemanticsAction.increase);
      expect(h.backend.value.volume, 100);
      semantics.dispose();
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('the timeline is a slider (${interaction.name})', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      final h = await _open(tester, interaction);
      final data = _node(tester, _l(tester).playbackPosition);
      expect(data.flagsCollection.isSlider, isTrue);
      expect(data.value, isNotEmpty);
      await _act(tester, _l(tester).playbackPosition, SemanticsAction.increase);
      expect(h.backend.seeks, [const Duration(seconds: 125)]);
      semantics.dispose();
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('hidden controls are silent and come back by the picture '
        '(${interaction.name})', (tester) async {
      final semantics = tester.ensureSemantics();
      final h = await _open(tester, interaction);
      final l = _l(tester);
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(h.page.controlsVisibility.value, isFalse);
      final labels = [for (final data in _spoken(tester)) data.label];
      for (final label in [
        l.rewind(10),
        l.forward(10),
        l.volume,
        l.playbackPosition,
        l.subtitleTrack,
      ]) {
        expect(labels, isNot(contains(label)));
      }
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      if (interaction == AppInteraction.mobile) {
        await _act(tester, l.plToggleControls);
        expect(h.page.controlsVisibility.value, isTrue);
      } else {
        await _act(tester, '${l.play} / ${l.pause}');
        expect(h.backend.value.status, PlaybackStatus.paused);
      }
      semantics.dispose();
      await tester.pump(const Duration(seconds: 1));
    });
  }

  for (final interaction in AppInteraction.values) {
    testWidgets('controls stay while a screen reader is on '
        '(${interaction.name})', (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(accessibleNavigation: true);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final h = await _open(tester, interaction);
      await tester.pump(const Duration(seconds: 30));
      await tester.pumpAndSettle();
      expect(h.page.controlsVisibility.value, isTrue);
      // They leave again once it is off.
      tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
      await tester.pump();
      await tester.pump(const Duration(seconds: 30));
      await tester.pumpAndSettle();
      expect(h.page.controlsVisibility.value, isFalse);
    });
  }

  testWidgets('one finger or a screen reader does everything on a phone', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final h = await _open(
      tester,
      AppInteraction.mobile,
      size: const Size(390, 844),
      prefs: const PlayerPrefs(holdToBoost: false, swipeGestures: false),
    );
    final l = _l(tester);
    await _act(tester, l.rewind(10));
    await _act(tester, l.forward(10));
    await _act(tester, l.forward(10));
    expect(h.tools.position, const Duration(seconds: 130));
    await _act(tester, l.pause);
    expect(h.backend.value.status, PlaybackStatus.paused);
    // A preview, and out of it.
    final seeks = h.backend.seeks.length;
    await _act(tester, l.plPreciseSeek);
    expect(h.page.previewTarget, isNotNull);
    await _act(tester, l.plShortcutDiscard);
    expect(h.page.previewTarget, isNull);
    expect(h.backend.seeks, hasLength(seeks));
    await _act(tester, l.plMute);
    expect(h.backend.value.volume, 0);
    // Subtitles, and out of the sheet; nothing below it is read.
    await _act(tester, l.subtitleTrack);
    expect(find.byKey(const Key('panel-subtitles')), findsOneWidget);
    expect([
      for (final data in _spoken(tester)) data.label,
    ], isNot(contains(l.rewind(10))));
    await _act(tester, l.close);
    expect(find.byKey(const Key('panel-subtitles')), findsNothing);
    await _act(tester, l.morePlaybackSettings);
    await _act(tester, l.plSpeedShort);
    expect(find.byKey(const Key('panel-speed')), findsOneWidget);
    await _act(tester, l.plFaster);
    expect(h.tools.state.speed, greaterThan(1));
    await _act(tester, l.close);
    // Locked, only the way out is left, also after it went away.
    await _act(tester, l.morePlaybackSettings);
    await _act(tester, l.plLockShort);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(
      [
        for (final data in _spoken(tester))
          if (_taps(data)) data.label,
      ],
      [l.unlockControls],
    );
    await _act(tester, l.unlockControls);
    await _act(tester, l.unlockControls);
    await _act(tester, l.rewind(10));
    expect(h.backend.seeks, hasLength(seeks + 1));
    await _act(tester, l.play);
    semantics.dispose();
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a low sheet can be closed by a screen reader', (tester) async {
    final semantics = tester.ensureSemantics();
    await _open(tester, AppInteraction.mobile, size: const Size(640, 320));
    final l = _l(tester);
    await _act(tester, l.subtitleTrack);
    await _act(tester, l.close);
    expect(find.byKey(const Key('panel-subtitles')), findsNothing);
    semantics.dispose();
  });

  testWidgets('phone targets are 44 pixels', (tester) async {
    final semantics = tester.ensureSemantics();
    for (final size in const [Size(320, 568), Size(640, 320), Size(390, 844)]) {
      final h = await _open(tester, AppInteraction.mobile, size: size);
      // The status pills are targets, too.
      h.backend.report(status: PlaybackStatus.paused);
      await h.tools.setSpeed(1.5);
      await tester.pumpAndSettle();
      final l = _l(tester);
      Future<void> check(String what, {Set<String> except = const {}}) async {
        for (final node in tester.semantics.simulatedAccessibilityTraversal()) {
          final data = node.getSemanticsData();
          if (!_taps(data) || except.contains(data.label)) continue;
          expect(
            node.rect.size.width >= 44 && node.rect.size.height >= 44,
            isTrue,
            reason: '$what at $size: ${data.label} ${node.rect.size}',
          );
        }
      }

      // The times also switch what they show, which nothing depends on.
      await check(
        'controls',
        except: {
          for (final text in tester.widgetList<Text>(
            find.descendant(
              of: find.byKey(const Key('player-control-bar')),
              matching: find.byType(Text),
            ),
          ))
            text.data!,
        },
      );
      for (final (what, open) in [
        (l.audioTrack, () => _act(tester, l.audioTrack)),
        (l.subtitleTrack, () => _act(tester, l.subtitleTrack)),
        (l.morePlaybackSettings, () => _act(tester, l.morePlaybackSettings)),
        (l.playbackSpeed, () => _act(tester, l.playbackSpeed)),
      ]) {
        await open();
        final panel = find.byWidgetPredicate(
          (widget) => switch (widget.key) {
            ValueKey<String>(:final value) =>
              value.startsWith('panel-') &&
                  !{'panel-barrier', 'panel-handle'}.contains(value),
            _ => false,
          },
        );
        expect(panel, findsOneWidget, reason: what);
        for (final type in [InkWell, ShadIconButton, TextButton]) {
          for (final target
              in find
                  .descendant(of: panel, matching: find.byType(type))
                  .evaluate()) {
            if (target.widget case InkWell(onTap: null)) continue;
            final area = target.size!;
            expect(
              area.width >= 44 &&
                  (area.height >= 44 ||
                      type == InkWell &&
                          target.findAncestorWidgetOfExactType<TextButton>() !=
                              null),
              isTrue,
              reason: '$type $area in $what at $size',
            );
          }
        }
        await tester.tapAt(const Offset(10, 60));
        await tester.pumpAndSettle();
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    }
    semantics.dispose();
  });

  for (final interaction in AppInteraction.values) {
    testWidgets('a refused speed is explained where it is chosen '
        '(${interaction.name})', (tester) async {
      final h = await _open(tester, interaction);
      final l = _l(tester);
      h.backend.report(status: PlaybackStatus.paused);
      h.backend.speedError = (_) => UnsupportedError('speed');
      await h.tools.setSpeed(2);
      await tester.pumpAndSettle();
      Future<void> openSpeed() async {
        switch (interaction) {
          case AppInteraction.desktop:
            await h.tap(find.byTooltip(RegExp(l.playbackSpeed)));
          case AppInteraction.mobile:
            await h.tap(find.byKey(const ValueKey('player-more')));
            await tester.pumpAndSettle();
            await h.tap(find.text(l.plSpeedShort));
          case AppInteraction.tv:
            await h.focusTv('speed');
            await h.press(LogicalKeyboardKey.select);
        }
        await tester.pumpAndSettle();
      }

      await openSpeed();
      expect(find.text(l.plUnsupported), findsOneWidget);
      // Another try is possible, and settles it.
      h.backend.speedError = null;
      await h.tools.setSpeed(1.5);
      await tester.pumpAndSettle();
      expect(find.text(l.plUnsupported), findsNothing);
      await tester.pump(const Duration(seconds: 6));
    });
  }

  group('Tab reaches, and outlines,', () {
    testWidgets('the tabs of the settings', (tester) async {
      final h = await _open(tester, AppInteraction.desktop);
      final l = _l(tester);
      await h.click(tester.getCenter(find.byTooltip(l.plSettingsAndEffects)));
      await tester.pumpAndSettle();
      final tab = find.ancestor(
        of: find.text(l.plInfo),
        matching: find.byType(InkWell),
      );
      expect(tab, findsOneWidget);
      expect(await _tabInto(h, tab), isTrue);
      expect(_outlined(), isTrue);
      await h.press(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.text(l.plStatistics), findsOneWidget);
    });

    testWidgets('the status pills, which reset by a long press', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      final h = await _open(tester, AppInteraction.desktop);
      final l = _l(tester);
      await h.tools.setSpeed(1.5);
      await tester.pumpAndSettle();
      final pill = find.byWidgetPredicate(
        (widget) => '${widget.runtimeType}' == 'PlayerChip',
      );
      expect(await _tabInto(h, pill), isTrue);
      expect(_outlined(), isTrue);
      final node = tester.getSemantics(
        find.descendant(of: pill, matching: find.byType(InkWell)),
      );
      expect(node.label, l.playbackSpeed);
      expect(node.value, '1.5×');
      await h.press(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panel-speed')), findsOneWidget);
      await h.press(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      await tester.longPress(pill);
      await tester.pumpAndSettle();
      expect(h.tools.state.speed, 1);
      semantics.dispose();
      await tester.pump(const Duration(seconds: 1));
    });

    for (final interaction in [AppInteraction.desktop, AppInteraction.mobile]) {
      testWidgets('the error card (${interaction.name})', (tester) async {
        final h = await _open(tester, interaction);
        h.backend.fail = true;
        await h.page.playSelection(_failing);
        await tester.pumpAndSettle();
        for (final key in ['player-retry', 'player-error-back']) {
          final button = find.byKey(ValueKey(key));
          expect(await _tabInto(h, button), isTrue, reason: key);
          expect(_outlined(), isTrue, reason: key);
        }
      });

      testWidgets('the subtitle alignment (${interaction.name})', (
        tester,
      ) async {
        final h = await _open(tester, interaction);
        h.backend.externalSubtitles = true;
        final l = _l(tester);
        await h.tap(find.byTooltip(l.subtitleTrack));
        await tester.pumpAndSettle();
        final open = find.byKey(const Key('open-subtitle-alignment'));
        await tester.ensureVisible(open);
        await tester.pumpAndSettle();
        await h.tap(open);
        await tester.pumpAndSettle();
        final panel = find.byKey(const Key('panel-alignment'));
        expect(await _tabInto(h, panel), isTrue);
        final seen = <FocusNode>{};
        var inPanel = 0;
        while (seen.add(FocusManager.instance.primaryFocus!)) {
          if (find
              .descendant(
                of: panel,
                matching: find.byWidget(seen.last.context!.widget),
              )
              .evaluate()
              .isNotEmpty) {
            inPanel++;
            expect(_outlined(), isTrue, reason: '${seen.last}');
          }
          await h.press(_tab);
          await tester.pump();
        }
        expect(inPanel, greaterThan(5));
      });
    }

    testWidgets('the buttons of the jump dialog', (tester) async {
      final h = await _open(tester, AppInteraction.desktop);
      await h.keyDown(LogicalKeyboardKey.metaLeft);
      await h.press(LogicalKeyboardKey.keyT);
      await h.keyUp(LogicalKeyboardKey.metaLeft);
      await tester.pumpAndSettle();
      final l = _l(tester);
      for (final label in [l.cancel, l.plGo]) {
        final button = find.ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate(
            (widget) => '${widget.runtimeType}' == 'ShadButton',
          ),
        );
        expect(await _tabInto(h, button), isTrue, reason: label);
        expect(_outlined(), isTrue, reason: label);
      }
      await h.press(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
    });
  });

  testWidgets('the context menu is read, though its picture is one node', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final h = await _open(tester, AppInteraction.desktop);
    await h.click(h.videoAt(.2, .3), button: kSecondaryButton);
    await tester.pumpAndSettle();
    expect([
      for (final data in _spoken(tester)) data.label,
    ], contains(contains(_l(tester).plStop)));
    semantics.dispose();
  });

  testWidgets('the fit choices say which one is chosen', (tester) async {
    final semantics = tester.ensureSemantics();
    final h = await _open(tester, AppInteraction.desktop);
    final l = _l(tester);
    await h.click(tester.getCenter(find.byTooltip(l.plSettingsAndEffects)));
    await tester.pumpAndSettle();
    final chosen = [
      for (final data in _spoken(tester))
        if (data.flagsCollection.isSelected.toBoolOrNull() ?? false) data.label,
    ];
    expect(chosen, contains(l.plPicture));
    expect(chosen, contains(videoAspectLabels.first ?? l.plAspectDefault));
    semantics.dispose();
  });
}
