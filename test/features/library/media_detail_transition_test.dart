import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/features/library/view/media_detail_page.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/fake_sources.dart';
import '../../support/library_test_helpers.dart';

class _Artwork extends ArtworkService {
  _Artwork(super.sources, this.file);
  final File file;

  @override
  ArtworkLoad acquire(ArtworkDescriptor artwork) =>
      ArtworkLoad.unmanaged(Future.value(file));
}

void main() {
  testWidgets('detail artwork stays inside the page during swipe back', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final tmp = Directory.systemTemp.createTempSync('opx_detail_transition_');
    late ui.Image decoded;
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawPaint(Paint()..color = const Color(0xFFFFAA66));
    final picture = recorder.endRecording();
    final file = (await tester.runAsync(() async {
      final image = await picture.toImage(16, 16);
      decoded = image.clone();
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return File('${tmp.path}/art.png')
        ..writeAsBytesSync(png!.buffer.asUint8List());
    }))!;
    picture.dispose();
    final imageKey = await ResizeImage(
      FileImage(file),
      width: 96,
    ).obtainKey(ImageConfiguration.empty);
    PaintingBinding.instance.imageCache.putIfAbsent(
      imageKey,
      () =>
          OneFrameImageStreamCompleter(Future.value(ImageInfo(image: decoded))),
    );
    addTearDown(() => PaintingBinding.instance.imageCache.evict(imageKey));
    final library = LibraryService(sqlite3.openInMemory());
    final sources = Sources();
    final artwork = _Artwork(sources, file);
    addTearDown(() {
      artwork.dispose();
      library.close();
      tmp.deleteSync(recursive: true);
    });
    final id = library.register(
      const SourceEntry(
        ResourceRef('s', '/film.mkv'),
        'Film.mkv',
        isFolder: false,
      ),
    );
    addToLibrary(library, id);
    library.metadata.apply(
      id,
      const MetadataRecord(
        ref: MetadataRef('tmdb', MediaKind.movie, '1'),
        fields: {'title': 'Film'},
        artwork: [ArtworkDescriptor(id: 'poster', type: 'poster')],
      ),
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: 0,
      operationId: 'transition',
      select: true,
    );
    final capture = GlobalKey();
    final detail = GlobalKey();
    late BuildContext homeContext;
    await tester.pumpWidget(
      RepaintBoundary(
        key: capture,
        child: OpenPlayXApp(
          home: Builder(
            builder: (context) {
              homeContext = context;
              return const ColoredBox(color: Color(0xFF000000));
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    Navigator.of(homeContext).push(
      CupertinoPageRoute<void>(
        builder: (_) => MediaDetailPage(
          key: detail,
          service: library,
          sources: sources,
          artwork: artwork,
          media: library.query().first,
          play: (_, _) async {},
          resourceLabel: (v) => v.name,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(
      tester.widget<RawImage>(find.byType(RawImage).first).image,
      isNotNull,
    );

    Future<void> expectNoSpill() async {
      final edge = tester.getTopLeft(find.byKey(detail)).dx;
      expect(edge, greaterThan(80));
      await tester.runAsync(() async {
        final boundary =
            capture.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final frame = await boundary.toImage();
        final bytes = (await frame.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        ))!;
        // Outside the route and its edge shadow, only the black home is visible.
        final offset = (600 * frame.width + (edge - 40).floor()) * 4;
        expect(
          [for (var c = 0; c < 3; c++) bytes.getUint8(offset + c)],
          [0, 0, 0],
        );
        frame.dispose();
      });
    }

    var gesture = await tester.startGesture(const Offset(1, 400));
    await gesture.moveBy(const Offset(20, 0));
    await gesture.moveBy(const Offset(150, 0));
    await tester.pump();
    await expectNoSpill();
    await gesture.cancel();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byKey(detail)).dx, 0);

    gesture = await tester.startGesture(const Offset(1, 400));
    await gesture.moveBy(const Offset(20, 0));
    await gesture.moveBy(const Offset(250, 0));
    await tester.pump();
    await expectNoSpill();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.byKey(detail), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
