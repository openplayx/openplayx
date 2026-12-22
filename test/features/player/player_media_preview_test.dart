import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/controllers/media_preview_controller.dart';
import 'package:openplayx/core/capabilities/media_preview_capability.dart';
import 'package:openplayx/presentation/player/widgets/media_preview_image.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _columns = 10, _rows = 10;

/// Every thumbnail has its own color.
Color _color(int column, int row) =>
    Color.fromARGB(255, column * 25, row * 25, 128);

/// The encoded sheet; made once, as every sheet looks the same.
Uint8List? _sheet;
Future<Uint8List> _makeSheet() async {
  if (_sheet case final sheet?) return sheet;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  for (var row = 0; row < _rows; row++) {
    for (var column = 0; column < _columns; column++) {
      canvas.drawRect(
        Rect.fromLTWH(column * 32, row * 18, 32, 18),
        Paint()..color = _color(column, row),
      );
    }
  }
  final image = await recorder.endRecording().toImage(320, 180);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return _sheet = data!.buffer.asUint8List();
}

class _Source {
  _Source(this.bytes, {String id = 'media', this.answers = true}) {
    previews = MediaPreviews(
      id: id,
      grid: MediaPreviewGrid.tryCreate(
        width: 32,
        height: 18,
        columns: _columns,
        rows: _rows,
        // Ten minutes, one a second.
        count: 600,
        interval: const Duration(seconds: 1),
      )!,
      load: (sheet, cancelled) {
        sheets.add(sheet);
        final reply = Completer<Uint8List>();
        unawaited(
          cancelled.then((_) {
            this.cancelled++;
            if (!reply.isCompleted) reply.completeError(StateError('gone'));
          }),
        );
        if (fail) {
          reply.completeError(StateError('https://server/?token=secret'));
        } else if (answers) {
          reply.complete(bytes);
        }
        return reply.future;
      },
    );
  }
  final Uint8List bytes;

  /// False leaves requests open.
  final bool answers;
  bool fail = false;
  late final MediaPreviews previews;
  final sheets = <int>[];
  int cancelled = 0;
}

final _image = find.byKey(const Key('seek-preview-image'));
final _label = find.byKey(const Key('seek-hover-label'));
final _osd = find.byKey(const Key('player-osd'));

Future<_Source> _source(
  WidgetTester tester, {
  String id = 'media',
  bool answers = true,
}) async =>
    _Source((await tester.runAsync(_makeSheet))!, id: id, answers: answers);

/// Lets the debounce pass and a real decode finish.
Future<void> _load(WidgetTester tester) async {
  await tester.pump(MediaPreviewController.debounce);
  for (var i = 0; i < 40 && (i == 0 || _image.evaluate().isEmpty); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await tester.pump();
  }
}

/// The thumbnail on screen, as its column and row on the sheet.
(int, int) _tile(WidgetTester tester) {
  final source = tester.widget<MediaPreviewImage>(_image).frame.source;
  return ((source.left / 32).round(), (source.top / 18).round());
}

(int, int) _expected(double seconds) {
  final cell = seconds.floor() % (_columns * _rows);
  return (cell % _columns, cell ~/ _columns);
}

void _expectPlaybackUntouched(PlayerHarness h) {
  expect(h.backend.seeks, isEmpty);
  expect(h.log.of(InteractionEvent.play), isEmpty);
  expect(h.log.of(InteractionEvent.pause), isEmpty);
}

void main() {
  testWidgets('draws exactly the asked part of a sheet', (tester) async {
    final bytes = (await tester.runAsync(_makeSheet))!;
    final sheet = (await tester.runAsync(() => decodePreviewSheet(bytes)))!;
    await tester.pumpWidget(
      Center(
        child: RepaintBoundary(
          key: const Key('boundary'),
          child: MediaPreviewImage(
            frame: MediaPreviewFrame(
              sheet.image,
              const Rect.fromLTWH(3 * 32, 7 * 18, 32, 18),
            ),
            size: const Size(160, 90),
          ),
        ),
      ),
    );
    // The widget keeps a handle of its own.
    sheet.image.dispose();
    await tester.pump();
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(const Key('boundary')),
    );
    await tester.runAsync(() async {
      final image = await boundary.toImage();
      final data = (await image.toByteData())!;
      Color at(int x, int y) {
        final i = (y * image.width + x) * 4;
        return Color.fromARGB(
          data.getUint8(i + 3),
          data.getUint8(i),
          data.getUint8(i + 1),
          data.getUint8(i + 2),
        );
      }

      expect((image.width, image.height), (160, 90));
      for (final (x, y) in [(80, 45), (12, 12), (147, 77), (80, 6), (80, 83)]) {
        expect(at(x, y), _color(3, 7), reason: '$x, $y');
      }
      image.dispose();
    });
  });

  group('desktop', () {
    testWidgets('hovering shows the time at once and its picture later', (
      tester,
    ) async {
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        previews: source.previews,
      );
      final bar = tester.getRect(h.seekBar);
      final mouse = await h.mouse(bar.center);
      await mouse.moveTo(bar.center + const Offset(1, 0));
      await tester.pump();
      expect(_label, findsOneWidget);
      expect(_image, findsNothing);
      final label = tester.getRect(_label);

      await _load(tester);
      expect(source.sheets, [3]);
      expect(_tile(tester), _expected((bar.width / 2 + 1) / bar.width * 600));
      // The time stays where it was, right below.
      expect(tester.getRect(_label), label);
      final image = tester.getRect(_image);
      expect(image.bottom, lessThan(label.top));
      expect(image.center.dx, closeTo(label.center.dx, 1));
      expect(image.width / image.height, closeTo(16 / 9, .01));

      // Same sheet: at once and without another request.
      await mouse.moveTo(bar.center + const Offset(20, 0));
      await tester.pump();
      expect(_tile(tester), _expected((bar.width / 2 + 20) / bar.width * 600));
      expect(source.sheets, [3]);

      await mouse.moveTo(h.videoAt(.5, .3));
      await tester.pump();
      expect(_image, findsNothing);
      expect(_label, findsNothing);
      _expectPlaybackUntouched(h);
    });

    testWidgets('stays inside the window at both ends', (tester) async {
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        size: const Size(480, 360),
        previews: source.previews,
      );
      final bar = tester.getRect(h.seekBar);
      final mouse = await h.mouse(bar.center);
      for (final (at, tile) in [
        (bar.centerLeft + const Offset(.1, 0), _expected(0)),
        // The end of the media shows the last thumbnail.
        (bar.centerRight - const Offset(.01, 0), _expected(599)),
      ]) {
        await mouse.moveTo(at);
        await tester.pump();
        await _load(tester);
        expect(_tile(tester), tile);
        final image = tester.getRect(_image);
        expect(image.left, greaterThanOrEqualTo(0));
        expect(image.right, lessThanOrEqualTo(480));
        expect(image.top, greaterThanOrEqualTo(0));
      }
      expect(tester.takeException(), isNull);
      _expectPlaybackUntouched(h);
    });

    testWidgets('a hundred quick moves load only what the last one needs', (
      tester,
    ) async {
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        previews: source.previews,
      );
      final bar = tester.getRect(h.seekBar);
      final mouse = await h.mouse(bar.centerLeft + const Offset(1, 0));
      late double x;
      for (var i = 0; i < 100; i++) {
        x = 1 + (bar.width - 2) * ((i * 37) % 100) / 100;
        await mouse.moveTo(bar.centerLeft + Offset(x, 0));
        await tester.pump(const Duration(milliseconds: 8));
        expect(_label, findsOneWidget);
      }
      await _load(tester);
      expect(source.sheets, [x / bar.width * 600 ~/ 100]);
      expect(_tile(tester), _expected(x / bar.width * 600));
      _expectPlaybackUntouched(h);
    });

    testWidgets('a drag shows the picture of its target and seeks once', (
      tester,
    ) async {
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        previews: source.previews,
      );
      await h.backend.pause();
      await tester.pump();
      final bar = tester.getRect(h.seekBar);
      final drag = await h.pointerDown(
        bar.center,
        kind: ui.PointerDeviceKind.mouse,
      );
      await drag.moveBy(const Offset(40, 0));
      await drag.moveBy(const Offset(40, 0));
      await _load(tester);
      final target = h.tester.widget<PlayerSeekBar>(h.seekBar).value;
      expect(_tile(tester), _expected(target / 1000));
      expect(h.backend.seeks, isEmpty);
      await drag.up();
      await tester.pump();
      expect(h.backend.seeks, hasLength(1));
      expect(_image, findsNothing);
      expect(h.backend.value.status, PlaybackStatus.paused);
      expect(h.log.of(InteractionEvent.play), isEmpty);
      await tester.pumpAndSettle();
    });

    testWidgets('keys on the timeline preview with a picture, Escape ends it', (
      tester,
    ) async {
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        previews: source.previews,
      );
      tester.widget<PlayerSeekBar>(h.seekBar).focusNode!.requestFocus();
      await tester.pump();
      await h.press(LogicalKeyboardKey.arrowRight);
      await _load(tester);
      expect(_tile(tester), (0, 1));
      await h.press(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(_image, findsNothing);
      _expectPlaybackUntouched(h);
    });

    testWidgets('failures and media without thumbnails show the time alone', (
      tester,
    ) async {
      final source = await _source(tester)
        ..fail = true;
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        previews: source.previews,
      );
      final bar = tester.getRect(h.seekBar);
      final mouse = await h.mouse(bar.center);
      await mouse.moveTo(bar.center + const Offset(1, 0));
      await tester.pump();
      final label = tester.getRect(_label);
      await _load(tester);
      expect(source.sheets, hasLength(1));
      expect(_image, findsNothing);
      expect(tester.getRect(_label), label);
      expect(tester.takeException(), isNull);

      h.previews = null;
      await h.openNext();
      await mouse.moveTo(bar.center);
      await tester.pump();
      expect(_label, findsOneWidget);
      await _load(tester);
      expect(_image, findsNothing);
      expect(source.sheets, hasLength(1));
      _expectPlaybackUntouched(h);
    });

    testWidgets('other media and closing the player end open requests', (
      tester,
    ) async {
      final first = await _source(tester, answers: false);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        previews: first.previews,
      );
      final bar = tester.getRect(h.seekBar);
      final mouse = await h.mouse(bar.center);
      await mouse.moveTo(bar.center + const Offset(1, 0));
      await _load(tester);
      expect(first.sheets, hasLength(1));
      final second = await _source(tester, id: 'next', answers: false);
      h.previews = second.previews;
      await h.openNext();
      expect(first.cancelled, 1);
      expect(_image, findsNothing);
      await mouse.moveTo(bar.center);
      await _load(tester);
      expect(first.sheets, hasLength(1));
      expect(second.sheets, hasLength(1));
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      expect(second.cancelled, 1);
      // The test framework fails on pending timers.
    });

    testWidgets('neither an open panel nor picture in picture shows any', (
      tester,
    ) async {
      const pip = MethodChannel('openplayx/picture_in_picture');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        pip,
        (_) async => true,
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          pip,
          null,
        ),
      );
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        previews: source.previews,
      );
      final mouse = await h.mouse(tester.getCenter(h.seekBar));
      await mouse.moveTo(tester.getCenter(h.seekBar) + const Offset(1, 0));
      await _load(tester);
      expect(_image, findsOneWidget);
      // Docked beside the video, so the timeline stays usable.
      await h.tap(find.byTooltip('设置与效果').first);
      await tester.pumpAndSettle();
      await mouse.moveTo(tester.getCenter(h.seekBar));
      await tester.pump();
      expect(_image, findsNothing);
      await h.press(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      await mouse.moveTo(tester.getCenter(h.seekBar) + const Offset(2, 0));
      await tester.pump();
      expect(_image, findsOneWidget);

      final done = Completer<void>();
      tester.binding.channelBuffers.push(
        pip.name,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('changed', true),
        ),
        (_) => done.complete(),
      );
      await done.future;
      await tester.pumpAndSettle();
      if (h.seekBar.evaluate().isNotEmpty) {
        await mouse.moveTo(tester.getCenter(h.seekBar));
        await tester.pump();
      }
      expect(_image, findsNothing);
      expect(h.backend.seeks, isEmpty);
    });

    testWidgets('live media asks for nothing', (tester) async {
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        duration: Duration.zero,
        previews: source.previews,
      );
      final mouse = await h.mouse(tester.getCenter(h.seekBar));
      await mouse.moveTo(tester.getCenter(h.seekBar) + const Offset(1, 0));
      await _load(tester);
      expect(source.sheets, isEmpty);
      expect(_image, findsNothing);
    });

    testWidgets('right-to-left and large text keep picture and time aligned', (
      tester,
    ) async {
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        previews: source.previews,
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
      final bar = tester.getRect(h.seekBar);
      final mouse = await h.mouse(bar.center);
      final at = bar.centerLeft + Offset(bar.width * .8, 0);
      await mouse.moveTo(at);
      await _load(tester);
      expect(_tile(tester), _expected(480));
      final image = tester.getRect(_image);
      expect(image.center.dx, closeTo(at.dx, 1));
      expect(image.bottom, lessThan(tester.getRect(_label).top));
      expect(tester.takeException(), isNull);
    });
  });

  for (final (name, size, start) in [
    ('landscape', const Size(844, 390), const Offset(.3, .3)),
    ('portrait', const Size(390, 844), const Offset(.3, .45)),
    ('a small landscape', const Size(568, 320), const Offset(.3, .3)),
  ]) {
    testWidgets('mobile $name: a drag shows the picture below its time', (
      tester,
    ) async {
      final source = await _source(tester);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.mobile,
        size: size,
        position: const Duration(minutes: 2),
        previews: source.previews,
      );
      final drag = await h.pointerDown(h.videoAt(start.dx, start.dy));
      await drag.moveBy(const Offset(60, 0));
      await drag.moveBy(const Offset(30, 0));
      await tester.pump();
      expect(_osd, findsOneWidget);
      expect(_image, findsNothing);
      final card = tester.getRect(_osd);
      await _load(tester);
      final target = h.page.previewTarget!;
      expect(_tile(tester), _expected(target.inMilliseconds / 1000));
      expect(tester.getRect(_osd), card);
      final image = tester.getRect(_image);
      expect(image.top, greaterThan(card.bottom));
      expect(image.center.dx, closeTo(card.center.dx, 1));
      // Clear of the subtitles at the bottom of the picture.
      expect(image.bottom, lessThan(size.height * .81));

      await drag.cancel();
      await tester.pump();
      expect(_image, findsNothing);
      _expectPlaybackUntouched(h);
      await tester.pumpAndSettle();
    });
  }

  testWidgets('mobile: a very low screen leaves the picture out', (
    tester,
  ) async {
    final source = await _source(tester);
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.mobile,
      size: const Size(568, 180),
      previews: source.previews,
    );
    final drag = await h.pointerDown(tester.getCenter(h.seekBar));
    await drag.moveBy(const Offset(60, 0));
    await drag.moveBy(const Offset(30, 0));
    await _load(tester);
    expect(_osd, findsOneWidget);
    expect(_image, findsNothing);
    expect(tester.takeException(), isNull);
    await drag.cancel();
    await tester.pumpAndSettle();
  });

  testWidgets('TV: the timeline previews with a picture, Back drops it', (
    tester,
  ) async {
    final source = await _source(tester);
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.tv,
      position: const Duration(minutes: 2),
      size: const Size(960, 540),
      previews: source.previews,
    );
    await h.backend.pause();
    await tester.pump();
    await h.focusTv('seek');
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    final card = tester.getRect(_osd);
    await _load(tester);
    expect(_tile(tester), _expected(130));
    expect(tester.getRect(_osd), card);
    final image = tester.getRect(_image);
    expect(image.top, greaterThan(card.bottom));
    expect(
      image.bottom,
      lessThan(
        tester.getRect(find.byKey(const ValueKey('tv-player-seek'))).top,
      ),
    );
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(_tile(tester), _expected(140));
    expect(source.sheets, [1]);

    await h.press(LogicalKeyboardKey.goBack);
    await tester.pump();
    expect(_image, findsNothing);
    expect(h.backend.seeks, isEmpty);

    await h.press(LogicalKeyboardKey.arrowRight);
    await h.press(LogicalKeyboardKey.select);
    await tester.pump();
    expect(_image, findsNothing);
    expect(h.backend.seeks, [const Duration(seconds: 130)]);
    expect(h.log.of(InteractionEvent.play), isEmpty);
    await tester.pumpAndSettle();
  });
}
