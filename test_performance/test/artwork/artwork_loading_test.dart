import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/features/library/view/metadata_artwork.dart';

import '../../../test/app_test_host.dart';
import '../../../test/metadata/metadata_test.dart' show FixtureSources;

class ControlledArtworkSources extends FixtureSources {
  ControlledArtworkSources(super.root);
  final gate = Completer<void>();
  final started = <String>[];
  final png = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAusB9Wl6zX8AAAAASUVORK5CYII=',
  );
  @override
  Future<List<int>> readAttachment(
    ResourceRef ref, {
    int maxBytes = 1024 * 1024,
  }) async {
    started.add(ref.id);
    await gate.future;
    return png;
  }
}

ArtworkDescriptor poster(String id) =>
    ArtworkDescriptor(id: id, type: 'poster', source: ResourceRef('files', id));

Future<void> until(bool Function() ready) async {
  final stop = DateTime.now().add(const Duration(seconds: 5));
  while (!ready()) {
    if (DateTime.now().isAfter(stop)) fail('Artwork scheduler timeout');
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('2,000 superseded views do not leave 2,000 downloads queued', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final root = await Directory.systemTemp.createTemp('artwork-queue-');
      final sources = ControlledArtworkSources(root);
      final art = ArtworkService(
        sources,
        directory: Directory('${root.path}/cache'),
      );
      try {
        final first = art.acquire(poster('first')),
            second = art.acquire(poster('second'));
        await until(() => sources.started.length == 2);
        first.release();
        second.release();
        ArtworkLoad? previous;
        for (var i = 0; i < 2000; i++) {
          final next = art.acquire(poster('scroll-$i'));
          previous?.release();
          previous = next;
          expect(art.loadStats.pending, lessThanOrEqualTo(4));
        }
        await until(() => art.loadStats.queued == 1);
        sources.gate.complete();
        await previous!.file;
        await art.waitForIdle();
        expect(
          sources.started,
          unorderedEquals(['first', 'second', 'scroll-1999']),
        );
        expect(sources.started.last, 'scroll-1999');
        expect(art.loadStats, (active: 0, queued: 0, pending: 0));
        previous.release();
      } finally {
        art.dispose();
        await root.delete(recursive: true);
      }
    });
  });

  testWidgets('shared views and persistent consumers keep one download alive', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final root = await Directory.systemTemp.createTemp('artwork-shared-');
      final sources = ControlledArtworkSources(root);
      final art = ArtworkService(
        sources,
        directory: Directory('${root.path}/cache'),
      );
      try {
        final one = art.acquire(poster('same')),
            two = art.acquire(poster('same'));
        final background = art.load(poster('same'));
        one.release();
        two.release();
        await until(() => sources.started.length == 1);
        sources.gate.complete();
        expect(await (await background).exists(), isTrue);
        expect((await one.file).path, (await two.file).path);
        expect(sources.started, ['same']);
        await art.waitForIdle();
      } finally {
        art.dispose();
        await root.delete(recursive: true);
      }
    });
  });

  testWidgets('unbounded background producers receive retryable backpressure', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final root = await Directory.systemTemp.createTemp('artwork-bounded-');
      final sources = ControlledArtworkSources(root);
      final art = ArtworkService(
        sources,
        directory: Directory('${root.path}/cache'),
      );
      try {
        final outcomes = [
          for (var i = 0; i < 2000; i++)
            art
                .load(poster('$i'))
                .then<Object>((f) => f, onError: (Object e) => e),
        ];
        expect(
          art.loadStats.pending,
          lessThanOrEqualTo(ArtworkService.maxQueuedLoads + 2),
        );
        sources.gate.complete();
        final results = await Future.wait(outcomes);
        expect(results.whereType<File>().length, lessThanOrEqualTo(66));
        expect(
          results.whereType<PluginException>().every(
            (e) => e.code == 'busy' && e.retryable,
          ),
          isTrue,
        );
        expect(results.whereType<File>(), isNotEmpty);
        await art.waitForIdle();
      } finally {
        art.dispose();
        await root.delete(recursive: true);
      }
    });
  });

  testWidgets('releasing one view keeps the other view subscribed', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final root = await Directory.systemTemp.createTemp('artwork-two-views-');
      final sources = ControlledArtworkSources(root);
      final art = ArtworkService(
        sources,
        directory: Directory('${root.path}/cache'),
      );
      try {
        final first = art.acquire(poster('same')),
            second = art.acquire(poster('same'));
        first.release();
        await until(() => sources.started.length == 1);
        sources.gate.complete();
        expect(await (await second.file).exists(), isTrue);
        expect(sources.started, ['same']);
        second.release();
        await art.waitForIdle();
      } finally {
        art.dispose();
        await root.delete(recursive: true);
      }
    });
  });

  testWidgets('visible artwork starts before queued background downloads', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final root = await Directory.systemTemp.createTemp('artwork-priority-');
      final sources = ControlledArtworkSources(root);
      final art = ArtworkService(
        sources,
        directory: Directory('${root.path}/cache'),
      );
      try {
        final active = [
          art.load(poster('active-1')),
          art.load(poster('active-2')),
        ];
        await until(() => sources.started.length == 2);
        final waiting = [
          for (var i = 0; i < 5; i++) art.load(poster('background-$i')),
        ];
        await until(() => art.loadStats.queued == 5);
        final visible = art.acquire(poster('visible'));
        await until(() => art.loadStats.queued == 6);
        sources.gate.complete();
        await Future.wait([...active, ...waiting, visible.file]);
        expect(sources.started[2], 'visible');
        visible.release();
        await art.waitForIdle();
      } finally {
        art.dispose();
        await root.delete(recursive: true);
      }
    });
  });

  testWidgets(
    'small cards decode to bucketed physical width instead of 600px',
    (tester) async {
      await tester.runAsync(() async {
        final root = await Directory.systemTemp.createTemp('artwork-decode-');
        final sources = ControlledArtworkSources(root)..gate.complete();
        final art = ArtworkService(
          sources,
          directory: Directory('${root.path}/cache'),
        );
        tester.view.devicePixelRatio = 3;
        try {
          await art.load(poster('small'));
          await tester.pumpWidget(
            TestApp(
              home: Center(
                child: SizedBox(
                  width: 100,
                  height: 150,
                  child: MetadataArtwork(
                    service: art,
                    artwork: poster('small'),
                  ),
                ),
              ),
            ),
          );
          await art.waitForIdle();
          await tester.pump();
          for (
            var turn = 0;
            turn < 30 && find.byType(Image).evaluate().isEmpty;
            turn++
          ) {
            await Future<void>.delayed(const Duration(milliseconds: 20));
            await tester.pump();
          }
          expect(find.byType(Image), findsOneWidget);
          expect(
            (tester.widget<Image>(find.byType(Image)).image as ResizeImage)
                .width,
            320,
          );
          await tester.pumpWidget(TestApp(home: const SizedBox()));
        } finally {
          tester.view.resetDevicePixelRatio();
          art.dispose();
          await root.delete(recursive: true);
        }
      });
    },
  );
}
