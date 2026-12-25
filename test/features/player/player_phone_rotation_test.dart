import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _pip = MethodChannel('openplayx/picture_in_picture');
const _portrait = Size(390, 844);
final _choices = find.byKey(const Key('rotation-choices'));

/// A phone that plays a 16:9 picture, and what it asked the system for.
class _Phone {
  _Phone(this.h, this.ratios, this.orientations);
  final PlayerHarness h;

  /// Shapes given to the picture-in-picture window.
  final List<double> ratios;
  final List<Object?> orientations;

  WidgetTester get tester => h.tester;
  AppLocalizations get l =>
      AppLocalizations.of(tester.element(find.byType(PlayerPage)));

  static Future<_Phone> open(
    WidgetTester tester, {
    Size size = _portrait,
    TargetPlatform platform = TargetPlatform.android,
  }) async {
    final ratios = <double>[], orientations = <Object?>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_pip, (call) async {
      if (call.arguments case {'aspectRatio': final double ratio}) {
        ratios.add(ratio);
      }
      return true;
    });
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemChrome.setPreferredOrientations') {
        orientations.add(call.arguments);
      }
      return null;
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(_pip, null);
      messenger.setMockMethodCallHandler(SystemChannels.platform, null);
    });
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.mobile,
      size: size,
      platform: platform,
    );
    h.backend.value = const PlayerSnapshot(
      status: PlaybackStatus.playing,
      duration: Duration(minutes: 10),
      canSeek: true,
      videoSize: Size(1920, 1080),
    );
    await tester.pumpAndSettle();
    return _Phone(h, ratios, orientations);
  }

  int get turns => tester
      .widget<RotatedBox>(find.byKey(const Key('video-rotation')))
      .quarterTurns;

  Future<void> openPicture() async {
    if (find
        .byKey(const ValueKey('player-more'))
        .hitTestable()
        .evaluate()
        .isEmpty) {
      await tester.tapAt(const Offset(40, 300));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byKey(const ValueKey('player-more')));
    await tester.pumpAndSettle();
    await press(find.byKey(const Key('playback-menu-frame')));
  }

  Future<void> press(Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> rotate(String label) =>
      press(find.descendant(of: _choices, matching: find.text(label)));

  Future<void> closePanel() async {
    await tester.tapAt(const Offset(4, 4));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('panel-frame')), findsNothing);
  }

  Future<void> end() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('a phone turns the picture and the screen separately', (
    tester,
  ) async {
    final p = await _Phone.open(tester);
    final view = tester.element(find.byType(PlayerVideoView));
    await p.openPicture();
    expect(p.l.videoRotation, isNot(p.l.screenOrientation));
    expect(find.text(p.l.videoRotation), findsOneWidget);
    expect(find.text(p.l.screenOrientation), findsOneWidget);
    expect(find.text(p.l.plSwitchToLandscape), findsOneWidget);

    p.orientations.clear();
    for (final (label, turns) in [
      ('90°', 1),
      ('180°', 2),
      ('270°', 3),
      (p.l.rotationOriginal, 0),
    ]) {
      await p.rotate(label);
      expect(p.turns, turns);
      // Moving the native view in the tree would open the media again.
      expect(tester.element(find.byType(PlayerVideoView)), same(view));
    }
    expect(p.orientations, isEmpty, reason: 'the screen stays as it is');

    await p.rotate('90°');
    await p.press(find.text(p.l.plSwitchToLandscape));
    expect(p.orientations.last, [
      'DeviceOrientation.landscapeLeft',
      'DeviceOrientation.landscapeRight',
    ]);
    expect(p.turns, 1, reason: 'the picture stays as it is');
    tester.view.physicalSize = _portrait.flipped;
    await tester.pumpAndSettle();
    expect(p.turns, 1);
    expect(tester.element(find.byType(PlayerVideoView)), same(view));
    expect(p.h.backend.session, 1);
    expect(tester.takeException(), isNull);
    await p.end();
  });

  testWidgets('a picture on its side uses the height of an upright phone', (
    tester,
  ) async {
    final p = await _Phone.open(tester);
    Rect picture() => tester.getRect(find.byKey(const Key('video-rotation')));
    final flat = picture();
    expect(flat.width / flat.height, closeTo(16 / 9, .01));
    await p.openPicture();
    await p.rotate('90°');
    final turned = picture();
    expect(turned.height, greaterThan(flat.height * 2));
    expect(turned.width, lessThanOrEqualTo(_portrait.width));
    expect(turned.center.dy, closeTo(flat.center.dy, 1));
    expect(tester.takeException(), isNull);
    await p.end();
  });

  testWidgets('a pinch zooms a turned picture without turning it back', (
    tester,
  ) async {
    final p = await _Phone.open(tester, size: _portrait.flipped);
    await p.openPicture();
    await p.rotate('90°');
    await p.closePanel();
    double scale() {
      final transform = tester.widget<Transform>(
        find
            .ancestor(
              of: find.byType(PlayerVideoView),
              matching: find.byType(Transform),
            )
            .first,
      );
      expect(
        transform.transform.storage[0],
        closeTo(transform.transform.storage[5], .001),
      );
      return transform.transform.storage[0];
    }

    Size shown() => tester.getSize(find.byType(PlayerVideoView)) * scale();
    final before = shown();
    final center = p.h.videoAt(.5, .5);
    final a = await tester.startGesture(center - const Offset(50, 0));
    final b = await tester.startGesture(center + const Offset(50, 0));
    for (var i = 0; i < 5; i++) {
      await a.moveBy(const Offset(-10, 0));
      await b.moveBy(const Offset(10, 0));
      await tester.pump();
    }
    await a.up();
    await b.up();
    await tester.pumpAndSettle();
    expect(shown().width, greaterThan(before.width * 1.2));
    expect(p.turns, 1);
    expect(p.h.backend.seeks, isEmpty);
    await p.end();
  });

  testWidgets('the Android window has the shape of the turned picture', (
    tester,
  ) async {
    final p = await _Phone.open(tester);
    await p.openPicture();
    await p.rotate('90°');
    expect(p.ratios.last, closeTo(9 / 16, .001));
    await p.closePanel();
    p.ratios.clear();
    await p.press(find.byTooltip(p.l.plPictureInPicture));
    expect(p.ratios.first, closeTo(9 / 16, .001));
    await p.end();
  });

  testWidgets('180° keeps the shape of the Android window', (tester) async {
    final p = await _Phone.open(tester);
    await p.openPicture();
    await p.rotate('180°');
    await p.closePanel();
    p.ratios.clear();
    await p.press(find.byTooltip(p.l.plPictureInPicture));
    expect(p.ratios.first, closeTo(16 / 9, .001));
    await p.end();
  });
}
