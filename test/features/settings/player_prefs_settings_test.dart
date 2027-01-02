import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/app/app.dart';
import 'package:openplayx/capabilities/playback/adapters/player_engines.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart' show Database, sqlite3;

import '../../data/sync/account_sync_test.dart' as sync_test;
import '../../space_test_model.dart';

Duration _s(int seconds) => Duration(seconds: seconds);

final _changed = const PlayerPrefs().copyWith(
  jumpBack: _s(5),
  jumpForward: _s(30),
  holdToBoost: false,
);

Finder _row(String id) => find.byKey(ValueKey('player-pref-$id'));

void main() {
  group('saved', () {
    test('a change survives closing and reopening the database', () async {
      final folder = Directory.systemTemp.createTempSync('player-prefs');
      addTearDown(() => folder.deleteSync(recursive: true));
      final path = '${folder.path}/configuration.sqlite3';
      for (final (saved, next) in [
        (const PlayerPrefs(), _changed),
        (_changed, const PlayerPrefs()),
        (const PlayerPrefs(), null),
      ]) {
        final store = SourceConfigurationService(sqlite3.open(path));
        final settings = AppThemeController(configuration: store);
        await settings.load();
        expect(settings.playerPrefs.encode(), saved.encode());
        if (next != null) await settings.setPlayerPrefs(next);
        expect(settings.saveError, isNull);
        settings.dispose();
        store.close();
      }
    });

    test('a video is noticed once, and only its digest is kept', () async {
      final store = SourceConfigurationService(sqlite3.openInMemory());
      addTearDown(store.close);
      final settings = AppThemeController(configuration: store);
      ResourceRef film(Object id) => ResourceRef('server', 'Films/$id');
      expect(await settings.enhancementLayerNoticed(film('a')), isFalse);
      expect(await settings.enhancementLayerNoticed(film('a')), isTrue);
      expect(
        store.appearance('enhancementLayerNotices'),
        matches(RegExp(r'^[0-9a-f]{16}$')),
      );
      // Another window of the same device.
      final other = AppThemeController(configuration: store);
      expect(await other.enhancementLayerNoticed(film('a')), isTrue);
      for (var i = 0; i < 200; i++) {
        expect(await other.enhancementLayerNoticed(film(i)), isFalse);
      }
      expect(
        store.appearance('enhancementLayerNotices')!.split(','),
        hasLength(200),
      );
      expect(await settings.enhancementLayerNoticed(film(199)), isTrue);
      expect(await settings.enhancementLayerNoticed(film('a')), isFalse);
      settings.dispose();
      other.dispose();
    });

    test('a player window leaves saving to the main window', () async {
      final store = SourceConfigurationService(sqlite3.openInMemory());
      addTearDown(store.close);
      final shared = <String>[];
      final settings = AppThemeController(configuration: store)
        ..sharePlayerPrefs = (prefs) async => shared.add(prefs.encode());
      await settings.setPlayerPrefs(_changed);
      expect(shared, [_changed.encode()]);
      expect(settings.playerPrefs.encode(), _changed.encode());
      expect(store.appearance('playerPrefs'), isNull);
      // Without it the choice is not lost.
      settings.sharePlayerPrefs = (_) async => throw StateError('closed');
      await settings.setPlayerPrefs(_changed);
      expect(store.appearance('playerPrefs'), _changed.encode());
      settings.dispose();
    });

    test('damaged data leaves the defaults, the other preferences and a way '
        'out', () async {
      final db = sqlite3.openInMemory();
      final store = SourceConfigurationService(db);
      addTearDown(store.close);
      store.saveAppearance('subtitleScale', '1.5');
      store.saveAppearance('playerPrefs', 'x');
      for (final damaged in ['"not json"', '{', '{"jumpBack":5}', '12']) {
        db.execute("UPDATE settings SET value_json=? WHERE key='playerPrefs'", [
          damaged,
        ]);
        final settings = AppThemeController(configuration: store);
        await settings.load();
        expect(
          settings.playerPrefs.encode(),
          const PlayerPrefs().encode(),
          reason: damaged,
        );
        expect(settings.subtitleScale, 1.5);
        settings.dispose();
      }
      final settings = AppThemeController(configuration: store);
      addTearDown(settings.dispose);
      await settings.load();
      await settings.setPlayerPrefs(_changed);
      expect(
        PlayerPrefs.decode(store.appearance('playerPrefs')).jumpBack,
        _s(5),
      );
    });

    test(
      'without a working database a change lasts until the app ends',
      () async {
        final store = SourceConfigurationService(sqlite3.openInMemory());
        final settings = AppThemeController(configuration: store);
        addTearDown(settings.dispose);
        await settings.load();
        store.close();
        await settings.load();
        expect(settings.playerPrefs.jumpBack, _s(10));
        await settings.setPlayerPrefs(_changed);
        expect(settings.playerPrefs.jumpBack, _s(5));
        expect(settings.saveError, isNotNull);
      },
    );

    test('stays on this device', () async {
      final harness = sync_test.setup(
        (request) async => http.Response('{}', 200),
      );
      final store = SourceConfigurationService(harness.configuration);
      final settings = AppThemeController(configuration: store);
      addTearDown(settings.dispose);
      await settings.load();
      settings.bindSpace(spaceTestModel(harness.sync));
      await settings.setPlayerPrefs(_changed);
      await harness.sync.synchronize();
      expect(harness.sync.pendingConfigUploads, 0);
      expect(harness.sync.store.get('a', 'config', 'appearance'), isNull);
      final restarted = AppThemeController(configuration: store);
      addTearDown(restarted.dispose);
      await restarted.load();
      restarted.bindSpace(spaceTestModel(harness.sync));
      expect(restarted.playerPrefs.encode(), _changed.encode());
    });
  });

  group('page', () {
    late Database db;
    late SourceConfigurationService store;
    late AppThemeController settings;

    Future<AppLocalizations> open(
      WidgetTester tester,
      AppInteraction interaction, {
      String language = 'zh-Hans',
      Size? size,
      double text = 1,
      PlayerPrefs? prefs,
    }) async {
      debugDefaultTargetPlatformOverride = switch (interaction) {
        AppInteraction.desktop => TargetPlatform.macOS,
        AppInteraction.mobile => TargetPlatform.iOS,
        AppInteraction.tv => TargetPlatform.android,
      };
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize =
          size ??
          (interaction == AppInteraction.mobile
              ? const Size(390, 1400)
              : const Size(1280, 1400));
      tester.platformDispatcher.textScaleFactorTestValue = text;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      addTearDown(tester.view.reset);
      db = sqlite3.openInMemory();
      store = SourceConfigurationService(db);
      settings = AppThemeController(
        configuration: store,
        initialLanguage: language,
      );
      addTearDown(() {
        settings.dispose();
        store.close();
      });
      if (prefs != null) await settings.setPlayerPrefs(prefs);
      await tester.pumpWidget(
        AppExperience(
          television: interaction == AppInteraction.tv,
          child: OpenPlayXApp(appearance: settings, home: const SettingsPage()),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('settings-player')));
      await tester.pumpAndSettle();
      return AppLocalizations.of(tester.element(find.byType(SettingsRow).last));
    }

    PlayerPrefs saved() => PlayerPrefs.decode(store.appearance('playerPrefs'));

    Future<void> tap(WidgetTester tester, Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    Future<void> choose(WidgetTester tester, String id, String option) async {
      await tap(tester, _row(id));
      await tap(tester, find.text(option).last);
    }

    Future<void> toggle(WidgetTester tester, String id) => tap(
      tester,
      find.descendant(of: _row(id), matching: find.byType(ShadSwitch)),
    );

    final shared = {
      if (playbackLoudnessSupported) ...{
        'normalize-loudness',
        'volume-leveling',
      },
      'back',
      'forward',
      'resume-rewind',
      'boost',
      'hide-delay',
      'enhancement-layer',
      'reset',
    };
    for (final (interaction, own) in [
      (AppInteraction.mobile, {'double-tap', 'swipe'}),
      (
        AppInteraction.desktop,
        {
          'center-buttons',
          'window-controls',
          'fullscreen-controls',
          'click-pause',
          'digit-seek',
          'shortcuts',
        },
      ),
      (AppInteraction.tv, {'tv-direct', 'tv-fast-jump'}),
    ]) {
      testWidgets('${interaction.name} has only what it can use', (
        tester,
      ) async {
        await open(tester, interaction);
        final rows = tester
            .widgetList(
              find.byWidgetPredicate(
                (w) => switch (w.key) {
                  ValueKey(:final String value) => value.startsWith(
                    'player-pref-',
                  ),
                  _ => false,
                },
              ),
            )
            .map((w) => (w.key! as ValueKey<String>).value.substring(12))
            .toSet();
        expect(rows, {...shared, ...own});
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      });
    }

    testWidgets('phone: choices and switches are applied and saved', (
      tester,
    ) async {
      final l = await open(tester, AppInteraction.mobile);
      await choose(tester, 'back', l.plJumpSeconds('5'));
      await choose(tester, 'forward', l.plJumpSeconds('30'));
      await choose(tester, 'hide-delay', l.plJumpSeconds('6'));
      expect(settings.playerPrefs.tapJump(true), _s(30));
      await choose(tester, 'double-tap', l.plJumpSeconds('15'));
      expect(settings.playerPrefs.tapJump(true), _s(15));
      await choose(tester, 'double-tap', l.plSleepOff);
      expect(settings.playerPrefs.doubleTapJump, Duration.zero);
      await choose(tester, 'double-tap', l.plPrefSameAsButtons);
      expect(settings.playerPrefs.doubleTapJump, isNull);
      await choose(tester, 'resume-rewind', l.plJumpSeconds('10'));
      expect(settings.playerPrefs.resumeRewind, _s(10));
      await choose(tester, 'resume-rewind', l.plSleepOff);
      expect(settings.playerPrefs.resumeRewind, Duration.zero);
      await choose(tester, 'resume-rewind', l.plJumpSeconds('5'));
      await toggle(tester, 'enhancement-layer');
      expect(settings.playerPrefs.enhancementLayerNotice, isFalse);
      await toggle(tester, 'enhancement-layer');
      expect(settings.playerPrefs.enhancementLayerNotice, isTrue);
      await toggle(tester, 'swipe');
      await toggle(tester, 'boost');
      final expected = const PlayerPrefs().copyWith(
        jumpBack: _s(5),
        jumpForward: _s(30),
        resumeRewind: _s(5),
        mobileHideDelay: _s(6),
        swipeGestures: false,
        holdToBoost: false,
      );
      expect(saved().encode(), expected.encode());
      expect(settings.playerPrefs.encode(), expected.encode());
      expect(
        find.descendant(
          of: _row('forward'),
          matching: find.text(l.plJumpSeconds('30')),
        ),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('desktop: the progress line belongs to the edge mode', (
      tester,
    ) async {
      final l = await open(tester, AppInteraction.desktop);
      expect(_row('edge-progress'), findsNothing);
      await choose(tester, 'fullscreen-controls', l.plPrefControlsEdge);
      expect(saved().fullscreenControls, DesktopControlsMode.edge);
      expect(saved().windowControls, DesktopControlsMode.classic);
      await toggle(tester, 'edge-progress');
      await toggle(tester, 'center-buttons');
      expect(saved().centerButtons, isTrue);
      await toggle(tester, 'click-pause');
      expect(saved().edgeProgress, isFalse);
      expect(saved().clickToPause, isFalse);
      expect(settings.playerPrefs.digitSeek, isFalse);
      await toggle(tester, 'digit-seek');
      expect(settings.playerPrefs.digitSeek, isTrue);
      expect(saved().digitSeek, isTrue);
      await toggle(tester, 'digit-seek');
      expect(saved().digitSeek, isFalse);
      await choose(tester, 'hide-delay', l.plJumpSeconds('5'));
      expect(saved().desktopHideDelay, _s(5));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a reset asks first and leaves everything else alone', (
      tester,
    ) async {
      final l = await open(tester, AppInteraction.mobile, prefs: _changed);
      await settings.setSubtitleScale(1.5);
      await settings.setSubtitleLanguage('ja');
      await settings.setFollowSystemOrientation(false);
      await tester.pumpAndSettle();
      final others = db.select(
        "SELECT * FROM settings WHERE key<>'playerPrefs' ORDER BY key",
      );
      await tap(tester, _row('reset'));
      expect(find.text(l.plPrefResetMessage), findsOneWidget);
      await tester.tap(
        find.text(
          MaterialLocalizations.of(
            tester.element(find.text(l.plPrefResetMessage)),
          ).cancelButtonLabel,
        ),
      );
      await tester.pumpAndSettle();
      expect(settings.playerPrefs.jumpBack, _s(5));
      await tap(tester, _row('reset'));
      await tester.tap(find.text(l.scanExtensionsRestoreDefaults).last);
      await tester.pumpAndSettle();
      expect(saved().encode(), const PlayerPrefs().encode());
      expect(settings.playerPrefs.encode(), const PlayerPrefs().encode());
      expect(
        db
            .select(
              "SELECT * FROM settings WHERE key<>'playerPrefs' ORDER BY key",
            )
            .rows,
        others.rows,
      );
      expect(settings.subtitleScale, 1.5);
      expect(settings.followSystemOrientation, isFalse);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a failed save is shown, the change still applies', (
      tester,
    ) async {
      final l = await open(tester, AppInteraction.mobile);
      db.execute('DROP TABLE settings');
      await toggle(tester, 'boost');
      expect(settings.playerPrefs.holdToBoost, isFalse);
      expect(find.text(l.preferenceSaveFailed), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });

    for (final (name, language, interaction, size) in [
      ('phone', 'en', AppInteraction.mobile, const Size(320, 640)),
      ('phone', 'de', AppInteraction.mobile, const Size(320, 640)),
      ('phone', 'ar', AppInteraction.mobile, const Size(320, 640)),
      ('window', 'fr', AppInteraction.desktop, const Size(680, 600)),
      ('split window', 'ar', AppInteraction.desktop, const Size(1040, 700)),
      ('TV', 'de', AppInteraction.tv, const Size(1280, 720)),
      ('TV', 'ar', AppInteraction.tv, const Size(1280, 720)),
    ]) {
      for (final text in [1.0, 2.0]) {
        testWidgets('$name in $language at ${text}x fits', (tester) async {
          await open(
            tester,
            interaction,
            language: language,
            size: size,
            text: text,
            prefs: const PlayerPrefs(windowControls: DesktopControlsMode.edge),
          );
          await tester.scrollUntilVisible(
            _row('reset'),
            200,
            scrollable: find
                .ancestor(
                  of: find.byType(SettingsSection).first,
                  matching: find.byType(Scrollable),
                )
                .first,
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
        });
      }
    }

    testWidgets('TV: every row is reached and used with the remote', (
      tester,
    ) async {
      final l = await open(
        tester,
        AppInteraction.tv,
        size: const Size(1280, 720),
      );
      Future<void> key(LogicalKeyboardKey key) async {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
      }

      bool focused(String id) {
        final context = FocusManager.instance.primaryFocus?.context;
        final row = _row(id).evaluate().singleOrNull;
        var inside = false;
        context?.visitAncestorElements((e) => !(inside = inside || e == row));
        return inside;
      }

      Future<void> go(String id) async {
        for (var i = 0; i < 12 && !focused(id); i++) {
          await key(LogicalKeyboardKey.arrowDown);
        }
        expect(focused(id), isTrue, reason: id);
        final row = tester.getRect(_row(id));
        expect(row.top, greaterThanOrEqualTo(0), reason: id);
        expect(row.bottom, lessThanOrEqualTo(720), reason: id);
      }

      await go('back');
      await key(LogicalKeyboardKey.select);
      // The menu opens on the current choice.
      await key(LogicalKeyboardKey.arrowUp);
      await key(LogicalKeyboardKey.select);
      expect(saved().jumpBack, _s(5));
      await go('forward');
      await go('tv-fast-jump');
      await go('tv-direct');
      await key(LogicalKeyboardKey.select);
      expect(saved().tvDirectControl, isFalse);
      // It needs the direct control, so there is nothing to switch now.
      expect(
        tester
            .widget<ShadSwitch>(
              find.descendant(
                of: _row('boost'),
                matching: find.byType(ShadSwitch),
              ),
            )
            .enabled,
        isFalse,
      );
      expect(focused('tv-direct'), isTrue);
      await key(LogicalKeyboardKey.select);
      expect(saved().tvDirectControl, isTrue);
      await go('boost');
      await key(LogicalKeyboardKey.select);
      expect(saved().holdToBoost, isFalse);
      await go('resume-rewind');
      await key(LogicalKeyboardKey.select);
      await key(LogicalKeyboardKey.arrowDown);
      await key(LogicalKeyboardKey.select);
      expect(saved().resumeRewind, _s(5));
      await go('hide-delay');
      await go('reset');
      await key(LogicalKeyboardKey.select);
      expect(find.text(l.plPrefResetMessage), findsOneWidget);
      await tester.tap(find.text(l.scanExtensionsRestoreDefaults).last);
      await tester.pumpAndSettle();
      expect(saved().encode(), const PlayerPrefs().encode());
      expect(focused('reset'), isTrue);
      await tester.pumpWidget(const SizedBox());
    });
  });
}
