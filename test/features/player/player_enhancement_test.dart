import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/player_harness.dart';

void main() {
  testWidgets('is off until chosen in the settings', (tester) async {
    final h = await PlayerHarness.open(tester, AppInteraction.desktop);
    await h.page.playSelection(
      SourceSelection('film.mkv', PlayableStream(Uri.file('/film.mkv'))),
    );
    await tester.pump(const Duration(milliseconds: 700));
    expect(h.backend.enhancements, isEmpty);
    await h.tap(find.byIcon(AppIcons.effects));
    await tester.pumpAndSettle();
    final row = find.byKey(const Key('playback-menu-enhancement'));
    await tester.ensureVisible(row);
    await h.tap(row);
    await tester.pumpAndSettle();
    await h.tap(find.byKey(const Key('enhancement-movie')));
    await tester.pumpAndSettle();
    expect(h.backend.enhancements, [PlayerEnhancement.movie]);
    // Too slow: the settings show what the video really gets.
    h.backend.limitedEnhancement = PlayerEnhancement.standard;
    await h.tap(find.byKey(const Key('enhancement-anime')));
    await tester.pumpAndSettle();
    expect(
      find.textContaining(h.page.l.plEnhancementStandard),
      findsNWidgets(2),
    );
    h.backend.limitedEnhancement = null;
    await h.tap(find.byKey(const Key('enhancement-off')));
    await tester.pumpAndSettle();
    expect(h.backend.enhancements.last, PlayerEnhancement.off);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  for (final (name, size) in [
    ('landscape', const Size(844, 390)),
    ('portrait', const Size(390, 844)),
  ]) {
    testWidgets('can be chosen on a phone in $name', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.mobile,
        platform: TargetPlatform.iOS,
        size: size,
      );
      await h.page.playSelection(
        SourceSelection('film.mkv', PlayableStream(Uri.file('/film.mkv'))),
      );
      await tester.pump(const Duration(milliseconds: 700));
      Future<void> press(String key) async {
        final target = find.byKey(Key(key));
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await h.tap(target);
        await tester.pumpAndSettle();
      }

      // Beside audio and subtitles, one tap away.
      final button = find.byKey(const ValueKey('player-enhancement'));
      expect(
        tester.getCenter(button).dy,
        tester.getCenter(find.byKey(const ValueKey('player-subtitles'))).dy,
      );
      expect(tester.widget<PlayerIconButton>(button).active, isFalse);
      await h.tap(button);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panel-enhancement')), findsOneWidget);
      await press('enhancement-highlights');
      expect(tester.widget<PlayerIconButton>(button).active, isTrue);
      await press('enhancement-highlights');
      expect(h.backend.highlights, [true, false]);
      expect(h.backend.enhancements, isEmpty);
      await tester.tapAt(const Offset(20, 60));
      await tester.pumpAndSettle();

      // From the settings, and from the picture panel inside them.
      for (final path in [
        ['playback-menu-enhancement'],
        ['playback-menu-frame', 'playback-menu-enhancement'],
      ]) {
        await h.tap(find.byIcon(AppIcons.more).hitTestable().first);
        await tester.pumpAndSettle();
        for (final key in path) {
          await press(key);
        }
        expect(find.byKey(const Key('panel-enhancement')), findsOneWidget);
        for (final mode in PlayerEnhancement.values.reversed) {
          await press('enhancement-${mode.name}');
          expect(h.backend.enhancements.last, mode);
        }
        for (final on in [true, false]) {
          await press('enhancement-highlights');
          expect(h.backend.highlights.last, on);
        }
        await tester.tapAt(const Offset(20, 60));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('panel-enhancement')), findsNothing);
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    });
  }

  test('the choice is saved', () async {
    final store = SourceConfigurationService(sqlite3.openInMemory());
    addTearDown(store.close);
    final settings = AppThemeController(configuration: store);
    addTearDown(settings.dispose);
    await settings.load();
    expect(settings.videoEnhancement, PlayerEnhancement.off);
    expect(settings.videoHighlights, isFalse);
    await settings.setVideoEnhancement(PlayerEnhancement.anime);
    await settings.setVideoHighlights(true);
    final next = AppThemeController(configuration: store);
    addTearDown(next.dispose);
    await next.load();
    expect(next.videoEnhancement, PlayerEnhancement.anime);
    expect(next.videoHighlights, isTrue);
    store.saveAppearance('videoEnhancement', 'gone');
    await next.load();
    expect(next.videoEnhancement, PlayerEnhancement.off);
  });
}
