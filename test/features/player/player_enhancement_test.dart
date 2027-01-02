import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/playback/smooth_motion_model.dart';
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
import '../../support/shown_controls.dart';

Future<void> openEnhancement(WidgetTester tester, PlayerHarness h) async {
  final settings = find.byIcon(AppIcons.effects).evaluate().isNotEmpty
      ? find.byIcon(AppIcons.effects)
      : find.byIcon(AppIcons.settings);
  await h.tap(settings.first);
  await tester.pumpAndSettle();
  final row = find.byKey(const Key('playback-menu-enhancement'));
  await tester.ensureVisible(row);
  await h.tap(row);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('is off until chosen in the settings', (tester) async {
    final h = await PlayerHarness.open(tester, AppInteraction.desktop);
    await h.page.playSelectionShown(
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
    await h.tap(find.byKey(const Key('enhancement-off')));
    await tester.pumpAndSettle();
    expect(h.backend.enhancements.last, PlayerEnhancement.off);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  /// Plays a film on [interaction] and opens the enhancement panel.
  Future<PlayerHarness> openPanel(
    WidgetTester tester,
    AppInteraction interaction,
  ) async {
    final h = await PlayerHarness.open(tester, interaction);
    await h.page.playSelectionShown(
      SourceSelection('film.mkv', PlayableStream(Uri.file('/film.mkv'))),
    );
    await tester.pump(const Duration(milliseconds: 700));
    await openEnhancement(tester, h);
    return h;
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  }

  String line(WidgetTester tester, String key) => tester
      .widgetList<RichText>(
        find.descendant(
          of: find.byKey(Key(key)),
          matching: find.byType(RichText),
        ),
      )
      .map((text) => text.text.toPlainText())
      .join('|');

  for (final interaction in [AppInteraction.desktop, AppInteraction.tv]) {
    testWidgets('says why a lighter mode is in use, ${interaction.name}', (
      tester,
    ) async {
      final h = await openPanel(tester, interaction);
      final l = h.page.l;
      String hint() =>
          tester.widget<Text>(find.byKey(const Key('enhancement-hint'))).data!;
      expect(
        hint(),
        interaction == AppInteraction.tv
            ? l.plEnhancementHintTv
            : l.plEnhancementHint,
      );
      await h.tap(find.byKey(const Key('enhancement-movie')));
      await tester.pumpAndSettle();
      expect(
        line(tester, 'enhancement-movie'),
        contains(l.plEnhancementMovieNote),
      );
      expect(find.textContaining(l.plEnhancementInUse), findsNothing);
      expect(h.backend.enhancementRetries, 0);

      h.backend.changeEnhancement(
        active: PlayerEnhancement.standard,
        limit: PlayerEnhancementLimit.tooSlow,
        limits: const {'2160p': PlayerEnhancement.standard},
      );
      await tester.pump();
      // Said once, and written down in the panel.
      final notice = find.text(l.plEnhancementLowered(l.plEnhancementStandard));
      expect(notice, findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(notice, findsNothing);
      h.backend.changeEnhancement(
        active: PlayerEnhancement.standard,
        limit: PlayerEnhancementLimit.tooSlow,
        limits: const {'2160p': PlayerEnhancement.standard},
      );
      await tester.pump();
      expect(notice, findsNothing);
      expect(hint(), l.plEnhancementTooSlow(l.plEnhancementStandard));
      expect(
        line(tester, 'enhancement-standard'),
        contains('${l.plEnhancementInUse} · ${l.plEnhancementStandardNote}'),
      );
      expect(
        line(tester, 'enhancement-movie'),
        isNot(contains(l.plEnhancementInUse)),
      );

      // The same mode again is another try.
      await h.tap(find.byKey(const Key('enhancement-movie')));
      await tester.pumpAndSettle();
      expect(h.backend.enhancementRetries, 1);
      expect(h.backend.enhancements, [PlayerEnhancement.movie]);
      expect(find.textContaining(l.plEnhancementInUse), findsNothing);

      h.backend.changeEnhancement(
        active: PlayerEnhancement.off,
        limit: PlayerEnhancementLimit.hdr,
      );
      await tester.pumpAndSettle();
      expect(hint(), l.plEnhancementHdr);
      expect(line(tester, 'enhancement-off'), contains(l.plEnhancementInUse));
      // Nothing to retry: HDR video always keeps its picture.
      await h.tap(find.byKey(const Key('enhancement-movie')));
      await tester.pumpAndSettle();
      expect(h.backend.enhancementRetries, 1);
      await close(tester);
    });
  }

  testWidgets('is gray while the video cannot be enhanced', (tester) async {
    final h = await PlayerHarness.open(tester, AppInteraction.desktop);
    final l = h.page.l;
    await h.page.playSelectionShown(
      SourceSelection('film.mkv', PlayableStream(Uri.file('/film.mkv'))),
    );
    await tester.pump(const Duration(milliseconds: 700));
    await h.tap(find.byIcon(AppIcons.effects));
    await tester.pumpAndSettle();
    final row = find.byKey(const Key('playback-menu-enhancement'));
    PlayerMenuRow shown() => tester.widget<PlayerMenuRow>(row);
    expect(shown().enabled, isTrue);
    h.backend.changeEnhancement(available: false);
    await tester.pumpAndSettle();
    expect(shown().enabled, isFalse);
    expect(shown().value, l.plEnhancementUnsupported);
    h.backend.changeEnhancement(
      available: false,
      limit: PlayerEnhancementLimit.noGpu,
    );
    await tester.pumpAndSettle();
    expect(shown().enabled, isFalse);
    expect(shown().value, l.plEnhancementNoGpu);
    h.backend.enhancements.add(PlayerEnhancement.movie);
    h.backend.changeEnhancement(
      active: PlayerEnhancement.standard,
      limit: PlayerEnhancementLimit.tooSlow,
    );
    await tester.pumpAndSettle();
    expect(shown().enabled, isTrue);
    expect(
      shown().value,
      l.plEnhancementReduced(
        h.page.l.plInvertColorsOff,
        l.plEnhancementStandard,
      ),
    );
    await close(tester);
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
      await h.page.playSelectionShown(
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
    expect(settings.smoothMotion, isFalse);
    await settings.setSmoothMotion(true);
    await settings.setVideoEnhancement(PlayerEnhancement.anime);
    await settings.setVideoHighlights(true);
    final next = AppThemeController(configuration: store);
    addTearDown(next.dispose);
    await next.load();
    expect(next.videoEnhancement, PlayerEnhancement.anime);
    expect(next.videoHighlights, isTrue);
    expect(next.smoothMotion, isTrue);
    expect(next.enhancementLimits, isEmpty);
    const limits = {
      '1080p': PlayerEnhancement.standard,
      '2160p': PlayerEnhancement.off,
    };
    await next.setEnhancementLimits(limits);
    final later = AppThemeController(configuration: store);
    addTearDown(later.dispose);
    await later.load();
    expect(later.enhancementLimits, limits);
    store.saveAppearance('videoEnhancementLimits', 'x,1080p=gone,720p=off');
    await later.load();
    expect(later.enhancementLimits, {'720p': PlayerEnhancement.off});
    store.saveAppearance('videoEnhancement', 'gone');
    await next.load();
    expect(next.videoEnhancement, PlayerEnhancement.off);
  });

  group('smooth motion', () {
    const row = Key('enhancement-smooth-motion');
    late _Model model;
    setUp(() => SmoothMotionModel.instance = model = _Model());

    Future<PlayerHarness> open(WidgetTester tester) async {
      final h = await PlayerHarness.open(tester, AppInteraction.desktop);
      await h.page.playSelectionShown(
        SourceSelection('film.mkv', PlayableStream(Uri.file('/film.mkv'))),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await h.tap(find.byIcon(AppIcons.effects));
      await tester.pumpAndSettle();
      final entry = find.byKey(const Key('playback-menu-enhancement'));
      await tester.ensureVisible(entry);
      await h.tap(entry);
      await tester.pumpAndSettle();
      return h;
    }

    Future<void> close(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    }

    testWidgets('shows only where the device can do it', (tester) async {
      final h = await open(tester);
      expect(find.byKey(row), findsNothing);
      h.backend.changeSmoothMotion(supported: true);
      await tester.pumpAndSettle();
      expect(find.byKey(row), findsOneWidget);
      expect(h.backend.smoothMotionModels, isEmpty);
      await close(tester);
    });

    testWidgets('asks before the download and turns on after it', (
      tester,
    ) async {
      final h = await open(tester);
      h.backend.changeSmoothMotion(supported: true);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(row));
      await h.tap(find.byKey(row));
      await tester.pumpAndSettle();
      expect(find.textContaining('10.1 MB'), findsOneWidget);
      await tester.tap(find.text(h.page.l.cancel));
      await tester.pumpAndSettle();
      expect(model.downloads, 0);

      Future<void> start() async {
        await h.tap(find.byKey(row));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('smooth-motion-download')));
        await tester.pumpAndSettle();
      }

      await start();
      expect(find.textContaining('45'), findsOneWidget);
      await h.tap(find.byKey(row));
      await tester.pumpAndSettle();
      expect(model.progress, isNull);
      expect(h.backend.smoothMotionModels, isEmpty);

      await start();
      model.finish();
      await tester.pumpAndSettle();
      expect(h.backend.smoothMotionModels, ['/model.bin']);
      h.backend.changeSmoothMotion(status: PlayerSmoothMotion.tooSlow);
      await tester.pumpAndSettle();
      expect(find.text(h.page.l.plSmoothMotionTooSlow), findsOneWidget);
      await h.tap(find.byKey(row));
      await tester.pumpAndSettle();
      expect(h.backend.smoothMotionModels, ['/model.bin', null]);
      // Installed now: no question.
      await h.tap(find.byKey(row));
      await tester.pumpAndSettle();
      expect(h.backend.smoothMotionModels.last, '/model.bin');
      // Removed in the settings.
      await model.remove();
      await tester.pumpAndSettle();
      expect(h.backend.smoothMotionModels.last, isNull);
      await close(tester);
    });
  });
}

class _Model extends SmoothMotionModel {
  _Model() : super(root: Future.value());
  String? _installed;
  double? _received;
  Completer<void>? _running;
  int downloads = 0;

  @override
  String? get path => _installed;
  @override
  double? get progress => _received;
  @override
  Future<void> download() {
    downloads++;
    _received = 0.456;
    notifyListeners();
    return (_running = Completer()).future;
  }

  void finish() {
    _installed = '/model.bin';
    _received = null;
    notifyListeners();
    _running!.complete();
  }

  @override
  void cancel() {
    _received = null;
    notifyListeners();
    _running!.completeError(const SmoothMotionCancelled());
  }

  @override
  Future<void> remove() async {
    _installed = null;
    notifyListeners();
  }
}
