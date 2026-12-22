import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/input/player_keymap.dart';
import 'package:openplayx/presentation/player/state/player_action.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/player_keys_page.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:sqlite3/sqlite3.dart' show Database, sqlite3;

const _escape = LogicalKeyboardKey.escape;
const _shift = LogicalKeyboardKey.shiftLeft;
const _u = LogicalKeyboardKey.keyU;

void main() {
  late Database db;
  late SourceConfigurationService store;
  late AppThemeController settings;

  Future<AppLocalizations> open(
    WidgetTester tester, {
    String language = 'zh-Hans',
    Size size = const Size(1280, 3000),
    double text = 1,
    TargetPlatform platform = TargetPlatform.windows,
  }) async {
    debugDefaultTargetPlatformOverride = platform;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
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
    await tester.pumpWidget(
      OpenPlayXApp(appearance: settings, home: const SettingsPage()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('settings-player')));
    await tester.pumpAndSettle();
    final row = find.byKey(const ValueKey('player-pref-shortcuts'));
    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(find.byType(PlayerKeysPage), findsOneWidget);
    return AppLocalizations.of(tester.element(find.byType(PlayerKeysPage)));
  }

  Finder row(String title) => find.widgetWithText(SettingsRow, title);

  /// Text below the title, and the key.
  (String?, String) shown(WidgetTester tester, String title) {
    final widget = tester.widget<SettingsRow>(row(title));
    return (widget.description, (widget.control! as Text).data!);
  }

  PlayerKeymap saved() => PlayerKeymap.decode(store.appearance('playerKeymap'));

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> press(
    WidgetTester tester,
    LogicalKeyboardKey key, {
    LogicalKeyboardKey? modifier,
  }) async {
    if (modifier != null) await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(key);
    if (modifier != null) await tester.sendKeyUpEvent(modifier);
    await tester.pumpAndSettle();
  }

  testWidgets('a command gets a new key, which is saved by itself', (
    tester,
  ) async {
    final l = await open(tester);
    expect(shown(tester, l.plMute), (null, 'M'));
    await tap(tester, row(l.plMute));
    expect(shown(tester, l.plMute), (null, l.plKeyPress));
    await press(tester, _u);
    expect(shown(tester, l.plMute), (null, 'U'));
    expect(saved().label([PlayerAction.mute]), 'U');
    await tap(tester, row(l.plStop));
    await press(tester, _u, modifier: _shift);
    expect(shown(tester, l.plStop), (null, 'Shift+U'));
    expect(settings.playerPrefs.encode(), const PlayerPrefs().encode());
    expect(store.appearance('playerPrefs'), isNull);
    // It is there after a restart.
    final restarted = AppThemeController(configuration: store);
    addTearDown(restarted.dispose);
    await restarted.load();
    expect(restarted.playerKeymap.encode(), settings.playerKeymap.encode());
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a taken key is named and changes nothing', (tester) async {
    final l = await open(tester);
    for (final (key, name, owner) in [
      (LogicalKeyboardKey.keyJ, 'J', PlayerAction.audioDelayDown),
      (LogicalKeyboardKey.keyK, 'K', PlayerAction.audioDelayUp),
      (LogicalKeyboardKey.keyL, 'L', PlayerAction.cycleRepeat),
      (LogicalKeyboardKey.digit5, '5', PlayerAction.seek50),
      (LogicalKeyboardKey.arrowLeft, '←', PlayerAction.jumpBackShort),
    ]) {
      await tap(tester, row(l.plMute));
      await press(tester, key);
      expect(shown(tester, l.plMute), (
        l.plKeyTaken(name, playerActionName(l, owner)),
        'M',
      ));
      expect(settings.playerKeymap.isStandard, isTrue);
      expect(store.appearance('playerKeymap'), isNull);
    }
    // Neither can keys that lists and dialogs need, nor chords.
    await tap(tester, row(l.plMute));
    await press(tester, LogicalKeyboardKey.enter);
    expect(shown(tester, l.plMute).$1, l.plKeyUnusable('Enter'));
    await tap(tester, row(l.plMute));
    await press(tester, _u, modifier: LogicalKeyboardKey.controlLeft);
    expect(shown(tester, l.plMute), (l.plKeyUnusable('Ctrl+U'), 'M'));
    // The next try starts clean.
    await tap(tester, row(l.plMute));
    expect(shown(tester, l.plMute).$1, isNull);
    await press(tester, _u);
    expect(shown(tester, l.plMute), (null, 'U'));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Escape and a click elsewhere give up; the page stays', (
    tester,
  ) async {
    final l = await open(tester);
    await tap(tester, row(l.plMute));
    await press(tester, _escape);
    expect(find.byType(PlayerKeysPage), findsOneWidget);
    expect(shown(tester, l.plMute), (null, 'M'));
    await press(tester, _u);
    expect(settings.playerKeymap.isStandard, isTrue);
    // Another command instead.
    await tap(tester, row(l.plMute));
    await tap(tester, row(l.plStop));
    expect(shown(tester, l.plMute), (null, 'M'));
    await press(tester, _u);
    expect(shown(tester, l.plStop), (null, 'U'));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('works with the keyboard alone', (tester) async {
    final l = await open(tester);
    bool focused() {
      var inside = false;
      final element = row(l.plMute).evaluate().single;
      FocusManager.instance.primaryFocus?.context?.visitAncestorElements(
        (e) => !(inside = inside || e == element),
      );
      return inside;
    }

    for (var i = 0; i < 60 && !focused(); i++) {
      await press(tester, LogicalKeyboardKey.tab);
    }
    expect(focused(), isTrue);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(shown(tester, l.plMute).$2, l.plKeyPress);
    // Still the same press.
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(shown(tester, l.plMute), (null, l.plKeyPress));
    await press(tester, _u);
    expect(shown(tester, l.plMute), (null, 'U'));
    expect(focused(), isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('restoring the defaults asks first and leaves the rest', (
    tester,
  ) async {
    final l = await open(tester);
    await settings.setPlayerPrefs(
      const PlayerPrefs().copyWith(jumpBack: const Duration(seconds: 5)),
    );
    await tap(tester, row(l.plMute));
    await press(tester, _u);
    final reset = find.byKey(const ValueKey('player-keys-reset'));
    await tap(tester, reset);
    expect(find.text(l.plKeyResetMessage), findsOneWidget);
    await tap(tester, find.text(l.cancel));
    expect(shown(tester, l.plMute), (null, 'U'));
    await tap(tester, reset);
    await tap(tester, find.text(l.scanExtensionsRestoreDefaults).last);
    expect(shown(tester, l.plMute), (null, 'M'));
    expect(saved().isStandard, isTrue);
    expect(settings.playerPrefs.jumpBack, const Duration(seconds: 5));
    await tester.pumpWidget(const SizedBox());
  });

  test('damaged data leaves the built-in keys and other preferences', () async {
    final db = sqlite3.openInMemory();
    final store = SourceConfigurationService(db);
    addTearDown(store.close);
    store
      ..saveAppearance('subtitleScale', '1.5')
      ..saveAppearance('playerKeymap', 'x');
    for (final damaged in ['"x"', '{', '{"keys":{}}', '12']) {
      db.execute("UPDATE settings SET value_json=? WHERE key='playerKeymap'", [
        damaged,
      ]);
      final settings = AppThemeController(configuration: store);
      await settings.load();
      expect(settings.playerKeymap.isStandard, isTrue, reason: damaged);
      expect(settings.subtitleScale, 1.5);
      settings.dispose();
    }
  });

  for (final (language, size) in [
    ('de', const Size(680, 600)),
    ('ar', const Size(1040, 700)),
    ('en', const Size(400, 500)),
  ]) {
    testWidgets('fits in $language, also with large text', (tester) async {
      final l = await open(tester, language: language, size: size, text: 2);
      await tester.scrollUntilVisible(
        row(l.plMute),
        200,
        scrollable: find
            .descendant(
              of: find.byType(PlayerKeysPage),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.pumpAndSettle();
      await tap(tester, row(l.plMute));
      await press(tester, LogicalKeyboardKey.keyJ);
      expect(shown(tester, l.plMute).$1, isNotNull);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
