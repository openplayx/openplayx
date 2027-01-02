import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/widgets/player_strain_notice.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import '../../support/player_harness.dart';

final _notice = find.byKey(const Key('player-layer-notice'));
final _dismiss = find.byKey(const Key('player-layer-dismiss'));
final _never = find.byKey(const Key('player-layer-never'));

const _seconds = Duration(seconds: 1);

/// A page that plays films with an enhancement layer.
class _Film {
  _Film(this.h, this.settings);
  final PlayerHarness h;
  final AppThemeController settings;
  PlayerEnhancementLayer? layer = PlayerEnhancementLayer.baseOnly;
  double shown = 24;

  static Future<_Film> open(
    WidgetTester tester,
    AppInteraction interaction, {
    bool remind = true,
  }) async {
    final store = SourceConfigurationService(sqlite3.openInMemory());
    addTearDown(store.close);
    final settings = AppThemeController(configuration: store);
    addTearDown(settings.dispose);
    await settings.setPlayerPrefs(
      settings.playerPrefs.copyWith(enhancementLayerNotice: remind),
    );
    final h = await PlayerHarness.open(
      tester,
      interaction,
      duration: const Duration(hours: 2),
      appearance: settings,
    );
    final film = _Film(h, settings);
    h.page.controller.strainClock = () => h.log.elapsed;
    h.backend.stats = () {
      final seconds = h.log.elapsed.inMilliseconds / 1000;
      return PlayerStats(
        enhancementLayer: film.layer,
        displayedPictures: (seconds * film.shown).round(),
        lostPictures: (seconds * (24 - film.shown)).round(),
      );
    };
    return film;
  }

  Future<void> play(String id) async {
    await h.page.playSelection(
      SourceSelection(
        'Film',
        PlayableStream(
          Uri.https('media.example.test', '/film'),
          release: () async {},
        ),
        ref: ResourceRef('server', id),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await h.tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await h.tester.pump(const Duration(milliseconds: 50));
    }
    final value = h.backend.value;
    h.backend.value = PlayerSnapshot(
      status: value.status,
      position: value.position,
      duration: value.duration,
      canSeek: value.canSeek,
      speed: value.speed,
      volume: value.volume,
      videoSize: const Size(3840, 2160),
    );
  }

  Future<void> close() => h.tester.pumpWidget(const SizedBox.shrink());
}

void main() {
  testWidgets('a film is told of once, others on their own', (tester) async {
    final film = await _Film.open(tester, AppInteraction.desktop);
    await film.play('a');
    await film.h.playFor(_seconds * 2);
    expect(_notice, findsNothing, reason: 'single pictures tell nothing');
    await film.h.playFor(_seconds * 3);
    expect(_notice, findsOneWidget);
    final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
    expect(find.text(l.plLayerNotice), findsOneWidget);
    await tester.tap(_dismiss);
    await tester.pump();
    expect(_notice, findsNothing);
    await film.h.playFor(_seconds * 30);
    expect(_notice, findsNothing);

    await film.play('a');
    await film.h.playFor(_seconds * 10);
    expect(_notice, findsNothing, reason: 'told before');
    await film.play('b');
    await film.h.playFor(_seconds * 5);
    expect(_notice, findsOneWidget);
    await film.play('a');
    expect(_notice, findsNothing, reason: 'it belongs to the other film');
    await film.close();
  });

  testWidgets('a phone shows it for 20 seconds', (tester) async {
    final film = await _Film.open(tester, AppInteraction.mobile);
    await film.play('a');
    await film.h.playFor(_seconds * 5);
    expect(_notice, findsOneWidget);
    await film.h.playFor(_seconds * 12);
    expect(_notice, findsOneWidget);
    await film.h.playFor(_seconds * 9);
    expect(_notice, findsNothing);
    await film.close();
  });

  testWidgets('a TV shows only the text, for 8 seconds, without the focus', (
    tester,
  ) async {
    final film = await _Film.open(tester, AppInteraction.tv);
    await film.play('a');
    await film.h.playFor(_seconds * 2);
    final focused = FocusManager.instance.primaryFocus;
    await film.h.playFor(_seconds * 3);
    expect(_notice, findsOneWidget);
    expect(
      find.descendant(of: _notice, matching: find.byType(TextButton)),
      findsNothing,
    );
    expect(FocusManager.instance.primaryFocus, focused);
    await film.h.playFor(_seconds * 8);
    expect(_notice, findsNothing);
    await film.close();
  });

  testWidgets('the viewer can turn it off for good', (tester) async {
    final film = await _Film.open(tester, AppInteraction.desktop);
    await film.play('a');
    await film.h.playFor(_seconds * 5);
    final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
    await tester.tap(_never);
    await tester.pump();
    expect(_notice, findsNothing);
    expect(film.settings.playerPrefs.enhancementLayerNotice, isFalse);
    expect(find.text(l.plLayerNoticeOff), findsOneWidget);
    await film.play('b');
    await film.h.playFor(_seconds * 10);
    expect(_notice, findsNothing);
    await film.close();
  });

  testWidgets('nothing is said when it is off, combined or not known', (
    tester,
  ) async {
    final off = await _Film.open(tester, AppInteraction.mobile, remind: false);
    await off.play('a');
    await off.h.playFor(_seconds * 10);
    expect(_notice, findsNothing);
    await off.close();

    final film = await _Film.open(tester, AppInteraction.mobile);
    film.layer = PlayerEnhancementLayer.composited;
    await film.play('a');
    await film.h.playFor(_seconds * 10);
    // A picture now and then is without it.
    film.layer = PlayerEnhancementLayer.baseOnly;
    await film.h.playFor(_seconds * 6);
    film.layer = PlayerEnhancementLayer.composited;
    await film.h.playFor(_seconds * 20);
    expect(_notice, findsNothing);

    film.layer = null;
    await film.play('b');
    await film.h.playFor(_seconds * 25);
    expect(_notice, findsNothing);
    await film.close();
  });

  testWidgets('a layer that is given up later is told of', (tester) async {
    final film = await _Film.open(tester, AppInteraction.mobile);
    film.layer = PlayerEnhancementLayer.composited;
    await film.play('a');
    await film.h.playFor(_seconds * 10);
    film.layer = PlayerEnhancementLayer.baseOnly;
    await film.h.playFor(_seconds * 18);
    expect(_notice, findsOneWidget);
    await film.close();
  });

  testWidgets('a device that is too slow is told that first', (tester) async {
    final film = await _Film.open(tester, AppInteraction.desktop);
    film
      ..shown = 14
      ..layer = null;
    await film.play('a');
    await film.h.playFor(_seconds * 18);
    expect(find.byType(PlayerStrainNotice), findsOneWidget);
    film.layer = PlayerEnhancementLayer.baseOnly;
    await film.h.playFor(_seconds * 15);
    expect(_notice, findsNothing);
    await tester.tap(find.byKey(const Key('player-strain-dismiss')));
    await tester.pump();
    await tester.pump();
    expect(_notice, findsOneWidget);
    await film.h.playFor(_seconds * 12);
    expect(_notice, findsOneWidget, reason: 'its time starts only now');
    await film.close();
  });

  testWidgets('a locked player waits until it is unlocked', (tester) async {
    final film = await _Film.open(tester, AppInteraction.mobile);
    await film.play('a');
    final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
    await tester.tap(find.byKey(const Key('player-more')));
    await tester.pump(_seconds);
    await tester.tap(find.text(l.plLockShort));
    await tester.pump(_seconds);
    await film.h.playFor(_seconds * 30);
    expect(_notice, findsNothing);
    // The first one brings up the slider.
    for (var i = 0; i < 2; i++) {
      final node = tester.semantics
          .simulatedAccessibilityTraversal()
          .firstWhere((node) => node.label == l.unlockControls);
      tester.binding.performSemanticsAction(
        SemanticsActionEvent(
          type: SemanticsAction.tap,
          viewId: tester.view.viewId,
          nodeId: node.id,
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
    }
    await tester.pump();
    await tester.pump();
    expect(_notice, findsOneWidget);
    await film.close();
  });

  testWidgets('the statistics say whether the layer is combined', (
    tester,
  ) async {
    final film = await _Film.open(tester, AppInteraction.desktop);
    final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
    final row = find.textContaining(l.plStatsLayer);
    film.layer = null;
    await film.play('a');
    for (final step in [
      find.byTooltip(l.plSettingsAndEffects),
      find.byTooltip(l.plMenuPlaybackControl),
      find.byKey(const Key('playback-menu-info')),
      find.text(l.plStatsOverlay),
    ]) {
      await tester.ensureVisible(step.first);
      await tester.pumpAndSettle();
      await tester.tap(step.first);
      await tester.pumpAndSettle();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await film.h.playFor(_seconds * 5);
    expect(find.byKey(const Key('stats-overlay')), findsOneWidget);
    expect(row, findsNothing);
    film.layer = PlayerEnhancementLayer.composited;
    await film.h.playFor(_seconds * 3);
    expect(
      find.text('${l.plStatsLayer}  ${l.plStatsLayerCombined}'),
      findsOneWidget,
    );
    film.layer = PlayerEnhancementLayer.baseOnly;
    await film.h.playFor(_seconds * 20);
    expect(
      find.text('${l.plStatsLayer}  ${l.plStatsLayerMissing}'),
      findsOneWidget,
    );
    await film.close();
  });
}
