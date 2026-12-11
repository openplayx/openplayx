import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/presentation/library/metadata_artwork.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';

class _DelayedArtwork extends ArtworkService {
  _DelayedArtwork(Directory directory)
    : super(SourceManager(), directory: directory);

  final requests = <String, Completer<File>>{};

  @override
  ArtworkLoad acquire(ArtworkDescriptor artwork) => ArtworkLoad.unmanaged(
    (requests[artwork.id] ??= Completer<File>()).future,
  );
}

void main() {
  testWidgets(
    'cached shelf artwork has no placeholder on its first frame or remount',
    (tester) async {
      final directory = Directory.systemTemp.createTempSync(
        'opx-artwork-frame-',
      );
      final service = _DelayedArtwork(directory);
      const cached = ArtworkDescriptor(id: 'cached', type: 'poster');
      const missing = ArtworkDescriptor(id: 'missing', type: 'poster');
      final file = File('${directory.path}/${service.cacheKey(cached)}')
        ..writeAsBytesSync(
          base64Decode(
            'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAusB9Wl6zX8AAAAASUVORK5CYII=',
          ),
        );
      addTearDown(() {
        service.dispose();
        directory.deleteSync(recursive: true);
      });

      Widget host(ArtworkDescriptor descriptor) => MaterialApp(
        home: MetadataArtwork(
          service: service,
          artwork: descriptor,
          width: 120,
          height: 180,
        ),
      );

      for (var i = 0; i < 2; i++) {
        await tester.pumpWidget(host(cached));
        // The file future is deliberately still pending. The cached image must
        // already be present in this very first frame after mounting the shelf.
        expect(service.requests[cached.id]!.isCompleted, isFalse);
        expect(find.byType(Image), findsOneWidget);
        expect(find.byIcon(AppIcons.movie), findsNothing);
        final image = tester.widget<Image>(find.byType(Image));
        expect((image.image as ResizeImage).imageProvider, FileImage(file));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pumpWidget(const SizedBox());
      }

      await tester.pumpWidget(host(cached));
      await tester.pumpWidget(host(missing));
      expect(find.byType(Image), findsNothing);
      expect(find.byIcon(AppIcons.movie), findsOneWidget);

      service.requests[missing.id]!.completeError(StateError('unavailable'));
      await tester.pump();
      expect(find.byIcon(AppIcons.movie), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
