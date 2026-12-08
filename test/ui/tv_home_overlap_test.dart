import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';


import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/media/media_shelf.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:sqlite3/sqlite3.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;
import '../support/fake_sources.dart';
import '../support/library_test_helpers.dart';
import '../support/tv_remote_audit.dart';
import '../support/preview_library.dart' show loadPreviewFonts;

void main() {
  testWidgets('TV home without hero keeps shelves clear of fixed navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = Sources();
    addTearDown(library.close);
    addTearDown(sources.dispose);
    for (var i = 0; i < 8; i++) {
      final id = library.register(
        SourceEntry(
          ResourceRef('s', '/film-$i.mp4'),
          'Film $i',
          isFolder: false,
        ),
      );
      addToLibrary(library, id);
      if (i == 0) {
        final resource =
            library.db.select('SELECT id FROM resources WHERE media_id=?', [
                  id,
                ]).first['id']
                as String;
        final session = library.beginSession(resource);
        library.saveProgress(
          resource,
          session,
          const Duration(minutes: 12),
          const Duration(minutes: 90),
        );
      }
    }
    await tester.runAsync(
      () => loadPreviewFonts(const String.fromEnvironment('OPX_PREVIEW_FONT')),
    );
    final capture = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: capture,
        child: AppExperience(
          television: true,
          child: TestApp(
            home: AppShell(
              library: library,
              sources: sources,
              backend: FakeBackend(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final toggle = tester.getRect(find.byKey(const ValueKey('tv-nav-toggle')));
    final header = tester.getRect(find.byType(ShelfHeader).first);
    expect(header.left, greaterThanOrEqualTo(toggle.right + 12));
    expect(tester.takeException(), isNull);
    const output = String.fromEnvironment('OPX_PREVIEW_DIR');
    Future<void> shot(String name) async {
      if (output.isEmpty) return;
      await tester.runAsync(() async {
        final boundary =
            capture.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage();
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        await Directory(output).create(recursive: true);
        await File('$output/$name.png')
            .writeAsBytes(bytes!.buffer.asUint8List());
        image.dispose();
      });
    }

    await shot('tv-home-no-hero');
    final audit = TvRemoteAudit(tester);
    audit
        .targets()
        .firstWhere((node) => TvRemoteAudit.describe(node).contains('Film 6'))
        .requestFocus();
    await audit.settle();
    expect(tester.takeException(), isNull);
    await shot('tv-home-focused-poster');
    await tester.pumpWidget(const SizedBox());
  });
}
