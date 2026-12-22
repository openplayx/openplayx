import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/controllers/media_preview_controller.dart';
import 'package:openplayx/core/capabilities/media_preview_capability.dart';

MediaPreviewGrid _grid({
  int width = 32,
  int height = 18,
  int columns = 10,
  int rows = 10,
  int count = 1000,
  Duration interval = const Duration(seconds: 10),
}) => MediaPreviewGrid.tryCreate(
  width: width,
  height: height,
  columns: columns,
  rows: rows,
  count: count,
  interval: interval,
)!;

ui.Image _image(int width, int height) {
  final recorder = ui.PictureRecorder();
  ui.Canvas(recorder);
  final picture = recorder.endRecording();
  final image = picture.toImageSync(width, height);
  picture.dispose();
  return image;
}

/// A source whose requests the test answers.
class _Source {
  final requests =
      <({int sheet, Completer<Uint8List> reply, List<bool> cancelled})>[];
  int inFlight = 0, maxInFlight = 0;

  /// Like a real source, a cancelled request ends at once.
  bool endsWhenCancelled = true;

  Future<Uint8List> load(int sheet, Future<void> cancelled) {
    final reply = Completer<Uint8List>();
    final flags = <bool>[];
    if (++inFlight > maxInFlight) maxInFlight = inFlight;
    unawaited(
      cancelled.then((_) {
        flags.add(true);
        if (endsWhenCancelled && !reply.isCompleted) {
          reply.completeError(StateError('cancelled'));
        }
      }),
    );
    requests.add((sheet: sheet, reply: reply, cancelled: flags));
    return reply.future.whenComplete(() => inFlight--);
  }

  List<int> get sheets => [for (final r in requests) r.sheet];
  void answer([int? index]) =>
      requests[index ?? requests.length - 1].reply.complete(Uint8List(100));
}

Duration _s(int seconds) => Duration(seconds: seconds);

void main() {
  group('grid', () {
    test('finds the thumbnail of a time at every edge', () {
      final grid = _grid(count: 250);
      expect(grid.tileAt(Duration.zero), (sheet: 0, column: 0, row: 0));
      expect(grid.tileAt(const Duration(milliseconds: 9999)), (
        sheet: 0,
        column: 0,
        row: 0,
      ));
      expect(grid.tileAt(_s(10)), (sheet: 0, column: 1, row: 0));
      expect(grid.tileAt(_s(999)), (sheet: 0, column: 9, row: 9));
      expect(grid.tileAt(_s(1000)), (sheet: 1, column: 0, row: 0));
      // The last sheet holds only fifty.
      expect(grid.tileAt(_s(2499)), (sheet: 2, column: 9, row: 4));
      expect(grid.tileAt(-_s(5)), (sheet: 0, column: 0, row: 0));
    });

    test('the end may lie one interval behind the last thumbnail', () {
      final grid = _grid(count: 250);
      expect(grid.tileAt(_s(2505)), (sheet: 2, column: 9, row: 4));
      // Further on nothing is known about the picture.
      expect(grid.tileAt(_s(2510)), isNull);
    });

    test('rejects descriptions that cannot be right', () {
      MediaPreviewGrid? grid({
        int width = 320,
        int height = 180,
        int columns = 10,
        int rows = 10,
        int count = 5,
        Duration interval = const Duration(seconds: 10),
      }) => MediaPreviewGrid.tryCreate(
        width: width,
        height: height,
        columns: columns,
        rows: rows,
        count: count,
        interval: interval,
      );
      expect(grid(), isNotNull);
      expect(grid(width: 0), isNull);
      expect(grid(height: -1), isNull);
      expect(grid(columns: 0), isNull);
      expect(grid(rows: 0), isNull);
      expect(grid(count: 0), isNull);
      expect(grid(interval: Duration.zero), isNull);
      // A sheet of this size must never be decoded.
      expect(grid(width: 3840, height: 2160), isNull);
    });

    test('survives the way to another window', () {
      final grid = _grid(count: 250);
      final copy = MediaPreviewGrid.fromJson(grid.toJson())!;
      expect(copy.toJson(), grid.toJson());
      expect(MediaPreviewGrid.fromJson({'width': 'x'}), isNull);
      expect(MediaPreviewGrid.fromJson(null), isNull);
    });
  });

  group('controller', () {
    late _Source source;
    late MediaPreviewController controller;
    late List<ui.Image> decoded;
    late int notified;
    Object? decodeError;
    (int, int)? decodeSize;
    var open = false;

    Future<DecodedPreviewSheet> decode(Uint8List bytes) async {
      if (decodeError case final error?) throw error;
      final (width, height) = decodeSize ?? (320, 180);
      final image = _image(width, height);
      decoded.add(image);
      return (image: image, scale: 1.0);
    }

    MediaPreviews previews(_Source source, {String id = 'a', int? count}) =>
        MediaPreviews(
          id: id,
          grid: _grid(count: count ?? 1000),
          load: source.load,
        );

    void start(WidgetTester tester) {
      source = _Source();
      decoded = [];
      notified = 0;
      decodeError = null;
      decodeSize = null;
      controller = MediaPreviewController(
        now: tester.binding.clock.now,
        decode: decode,
      )..addListener(() => notified++);
      open = true;
      controller.open(previews(source));
      addTearDown(() {
        if (open) controller.dispose();
      });
    }

    Future<void> settle(WidgetTester tester) =>
        tester.pump(MediaPreviewController.debounce);

    testWidgets('shows the thumbnail of the target and shares its sheet', (
      tester,
    ) async {
      start(tester);
      expect(controller.frameAt(_s(125)), isNull);
      controller.request(_s(125));
      await tester.pump(const Duration(milliseconds: 99));
      expect(source.requests, isEmpty);
      await tester.pump(const Duration(milliseconds: 1));
      expect(source.sheets, [0]);
      source.answer();
      await tester.pump();
      expect(notified, 1);
      final frame = controller.frameAt(_s(125))!;
      expect(frame.source, const ui.Rect.fromLTWH(64, 18, 32, 18));

      // Neighbours come from the same sheet, at once.
      controller.request(_s(990));
      await settle(tester);
      final other = controller.frameAt(_s(990))!;
      expect(other.source, const ui.Rect.fromLTWH(288, 162, 32, 18));
      expect(other.image, same(frame.image));
      expect(source.requests, hasLength(1));
      expect(decoded, hasLength(1));
      // Other sheets were not loaded: no wrong picture for them.
      expect(controller.frameAt(_s(1000)), isNull);
    });

    testWidgets('a hundred quick targets become one request for the last', (
      tester,
    ) async {
      start(tester);
      for (var i = 0; i < 100; i++) {
        controller.request(_s(i * 95));
        await tester.pump(const Duration(milliseconds: 10));
      }
      await settle(tester);
      expect(source.maxInFlight, 1);
      expect(source.sheets, hasLength(1));
      source.answer();
      await tester.pump();
      expect(controller.frameAt(_s(9405)), isNotNull);
      expect(source.inFlight, 0);
      expect(source.sheets, [9]);
    });

    testWidgets('slow moves over one sheet do not hold its request back', (
      tester,
    ) async {
      start(tester);
      for (var i = 0; i < 7; i++) {
        controller.request(_s(i * 10));
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect(source.sheets, isEmpty);
      for (var i = 7; i < 20; i++) {
        controller.request(_s(i * 10));
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect(source.sheets, [0]);
    });

    testWidgets('one request at a time; the newest replaces the one running', (
      tester,
    ) async {
      start(tester);
      controller.request(_s(0));
      await settle(tester);
      controller.request(_s(1000));
      // Coming back in time keeps the first request.
      controller.request(_s(5));
      await settle(tester);
      expect(source.sheets, [0]);
      expect(source.requests.first.cancelled, isEmpty);

      controller.request(_s(2000));
      await settle(tester);
      await tester.pump();
      expect(source.requests.first.cancelled, [true]);
      expect(source.sheets, [0, 2]);
      expect(source.maxInFlight, 1);
      source.answer();
      await tester.pump();
      expect(controller.frameAt(_s(2000)), isNotNull);
      expect(controller.frameAt(_s(0)), isNull);
    });

    testWidgets('a late answer never appears at another time', (tester) async {
      start(tester);
      source.endsWhenCancelled = false;
      controller.request(_s(0));
      await settle(tester);
      controller.request(_s(1000));
      await settle(tester);
      // Still one: the source has not let go of the first.
      expect(source.sheets, [0]);
      source.answer(0);
      await tester.pump();
      await tester.pump();
      expect(controller.frameAt(_s(1000)), isNull);
      expect(source.sheets, [0, 1]);
      source.answer(1);
      await tester.pump();
      expect(controller.frameAt(_s(1000)), isNotNull);
    });

    testWidgets('leaving the timeline drops the request and its timers', (
      tester,
    ) async {
      start(tester);
      controller.request(_s(0));
      controller.cancel();
      await tester.pump(_s(1));
      expect(source.requests, isEmpty);
      controller.request(_s(0));
      await settle(tester);
      controller.cancel();
      await tester.pump();
      expect(source.requests.single.cancelled, [true]);
      expect(source.inFlight, 0);
      // A dropped request is no failure.
      controller.request(_s(0));
      await settle(tester);
      expect(source.sheets, [0, 0]);
    });

    testWidgets('other media never shows an answer of the old one', (
      tester,
    ) async {
      start(tester);
      source.endsWhenCancelled = false;
      controller.request(_s(0));
      await settle(tester);
      final next = _Source();
      controller.open(previews(next, id: 'b'));
      expect(controller.frameAt(_s(0)), isNull);
      await tester.pump();
      expect(source.requests.single.cancelled, [true]);
      // The new source does not wait for the old one.
      controller.request(_s(0));
      await settle(tester);
      expect(next.sheets, [0]);
      source.answer();
      await tester.pump();
      expect(controller.frameAt(_s(0)), isNull);
      expect(decoded, isEmpty);
      next.answer();
      await tester.pump();
      expect(controller.frameAt(_s(0)), isNotNull);

      controller.open(null);
      expect(controller.frameAt(_s(0)), isNull);
      expect(controller.grid, isNull);
      expect(decoded.single.debugDisposed, isTrue);
      controller.request(_s(0));
      await tester.pump(_s(1));
      expect(next.requests, hasLength(1));
    });

    testWidgets('a decode that outlives its media is thrown away', (
      tester,
    ) async {
      source = _Source();
      final gate = Completer<void>();
      final image = _image(320, 180);
      final controller = MediaPreviewController(
        now: tester.binding.clock.now,
        decode: (_) async {
          await gate.future;
          return (image: image, scale: 1.0);
        },
      )..open(previews(source));
      controller.request(_s(0));
      await settle(tester);
      source.answer();
      await tester.pump();
      controller.dispose();
      gate.complete();
      await tester.pump();
      expect(image.debugDisposed, isTrue);
    });

    testWidgets('reopening the same media keeps its sheets', (tester) async {
      start(tester);
      controller.request(_s(0));
      await settle(tester);
      source.answer();
      await tester.pump();
      final again = _Source();
      controller.open(previews(again));
      expect(controller.frameAt(_s(0)), isNotNull);
      controller.request(_s(1000));
      await settle(tester);
      expect(source.sheets, [0]);
      expect(again.sheets, [1]);
    });

    testWidgets('gives up after a while and frees the source', (tester) async {
      start(tester);
      source.endsWhenCancelled = false;
      controller.request(_s(0));
      await settle(tester);
      await tester.pump(MediaPreviewController.timeout);
      expect(source.requests.single.cancelled, [true]);
      expect(controller.frameAt(_s(0)), isNull);
      controller.request(_s(1000));
      await settle(tester);
      expect(source.sheets, [0, 1]);
    });

    testWidgets('failed sheets rest before they are asked for again', (
      tester,
    ) async {
      start(tester);
      Future<void> fail(int seconds) async {
        controller.request(_s(seconds));
        await settle(tester);
        source.requests.last.reply.completeError(StateError('404'));
        await tester.pump();
        controller.cancel();
      }

      await fail(0);
      expect(source.sheets, [0]);
      controller.request(_s(5));
      await settle(tester);
      expect(source.sheets, [0]);
      controller.cancel();

      // A damaged picture counts as well; the third in a row stops them all.
      decodeError = StateError('broken');
      controller.request(_s(1000));
      await settle(tester);
      source.answer();
      await tester.pump();
      controller.cancel();
      decodeError = null;
      await fail(2000);
      controller.request(_s(3000));
      await settle(tester);
      expect(source.sheets, [0, 1, 2]);
      controller.cancel();
      await tester.pump(MediaPreviewController.pauseAfterFailures);
      controller.request(_s(5));
      await settle(tester);
      source.answer();
      await tester.pump();
      expect(controller.frameAt(_s(5)), isNotNull);
    });

    testWidgets('a sheet that ends early has no picture for the rest', (
      tester,
    ) async {
      start(tester);
      decodeSize = (320, 90);
      controller.request(_s(400));
      await settle(tester);
      source.answer();
      await tester.pump();
      expect(controller.frameAt(_s(400)), isNotNull);
      expect(controller.frameAt(_s(500)), isNull);
      controller.request(_s(500));
      await settle(tester);
      expect(source.requests, hasLength(1));
    });

    testWidgets('keeps decoded sheets within the budget', (tester) async {
      start(tester);
      // 16 MiB each.
      decodeSize = (2048, 2048);
      Future<void> show(int seconds) async {
        controller.request(_s(seconds));
        await settle(tester);
        await tester.pump();
        if (!source.requests.last.reply.isCompleted) source.answer();
        await tester.pump();
        expect(controller.frameAt(_s(seconds)), isNotNull);
        expect(
          controller.cachedBytes,
          lessThanOrEqualTo(MediaPreviewController.cacheBytes),
        );
      }

      await show(0);
      await show(1000);
      expect(decoded.map((i) => i.debugDisposed), [true, false]);
      await show(2000);
      expect(decoded.map((i) => i.debugDisposed), [true, true, false]);
      // Only decoded again: the file itself was kept.
      await show(0);
      expect(source.sheets, [0, 1, 2]);
      expect(decoded, hasLength(4));
      controller.dispose();
      open = false;
      expect(decoded.every((i) => i.debugDisposed), isTrue);
    });

    testWidgets('disposing leaves neither a request nor a timer', (
      tester,
    ) async {
      start(tester);
      controller.request(_s(0));
      await settle(tester);
      controller.request(_s(1000));
      controller.dispose();
      open = false;
      controller.request(_s(0));
      controller.open(null);
      await tester.pump();
      expect(source.requests.single.cancelled, [true]);
      // The test framework fails on pending timers.
    });
  });

  testWidgets('decodes a sheet and shrinks one that is too large', (
    tester,
  ) async {
    await tester.runAsync(() async {
      Future<Uint8List> png(int width, int height) async {
        final image = _image(width, height);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        image.dispose();
        return data!.buffer.asUint8List();
      }

      final small = await decodePreviewSheet(await png(320, 180));
      expect((small.image.width, small.image.height), (320, 180));
      expect(small.scale, 1);
      small.image.dispose();

      final large = await decodePreviewSheet(await png(4000, 2250));
      expect(
        large.image.width * large.image.height * 4,
        lessThanOrEqualTo(MediaPreviewController.sheetBytes),
      );
      expect(large.scale, closeTo(large.image.width / 4000, 1e-9));
      large.image.dispose();

      await expectLater(
        decodePreviewSheet(Uint8List.fromList([1, 2, 3])),
        throwsA(anything),
      );
    });
  });
}
