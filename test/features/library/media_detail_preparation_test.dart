import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import '../../support/library_test_helpers.dart';

class PreparingSources extends Sources {
  final tokens = <PlaybackPreparationCancellation>[];
  final refs = <ResourceRef>[];
  @override
  List<SourceConfig> get configs => [
    const SourceConfig(
      id: 's',
      kind: SourceKind.smb,
      name: 'Relay',
      address: 'smb://host/share',
      remote: SourceRemote(proxy: 'smb'),
    ),
  ];
  @override
  Future<void> preparePlayback(
    ResourceRef ref,
    PlaybackPreparationCancellation cancellation,
  ) async {
    refs.add(ref);
    tokens.add(cancellation);
  }
}

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized()
        .handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });
  testWidgets(
    'detail prefetch cancels in background/dispose and restarts on resume',
    (tester) async {
      final sources = PreparingSources();
      final library = LibraryService(sqlite3.openInMemory());
      final artwork = ArtworkService(sources);
      addTearDown(library.close);
      addTearDown(artwork.dispose);
      final id = library.register(
        const SourceEntry(
          ResourceRef('s', '/share/movie.mp4'),
          'Movie.mp4',
          isFolder: false,
        ),
      );
      addToLibrary(library, id);
      await tester.pumpWidget(
        TestApp(
          home: MediaDetailPage(
            service: library,
            sources: sources,
            artwork: artwork,
            media: {'id': id, 'title': 'Movie'},
            play: (_, _) async {},
            resourceLabel: (_) => 'Relay',
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 400));
      expect(sources.refs.single.id, '/share/movie.mp4');
      expect(sources.tokens.single.cancelled, isFalse);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(sources.tokens.single.cancelled, isTrue);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 400));
      expect(sources.tokens, hasLength(2));
      await tester.pumpWidget(const SizedBox());
      expect(sources.tokens.last.cancelled, isTrue);
    },
  );
  testWidgets(
    'covering the detail page cancels prefetch and returning retries',
    (tester) async {
      final sources = PreparingSources();
      final library = LibraryService(sqlite3.openInMemory()),
          artwork = ArtworkService(sources);
      addTearDown(library.close);
      addTearDown(artwork.dispose);
      final id = library.register(
        const SourceEntry(
          ResourceRef('s', '/share/movie.mp4'),
          'Movie.mp4',
          isFolder: false,
        ),
      );
      addToLibrary(library, id);
      await tester.pumpWidget(
        TestApp(
          home: MediaDetailPage(
            service: library,
            sources: sources,
            artwork: artwork,
            media: {'id': id, 'title': 'Movie'},
            play: (_, _) async {},
            resourceLabel: (_) => 'Relay',
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 400));
      expect(sources.tokens, hasLength(1));
      final context = tester.element(find.byType(MediaDetailPage));
      final navigator = Navigator.of(context);
      unawaited(
        navigator.push<void>(
          MaterialPageRoute(
            builder: (_) => const Scaffold(body: Text('Other')),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(sources.tokens.first.cancelled, isTrue);
      navigator.pop();
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 400));
      expect(sources.tokens, hasLength(2));
      await tester.pumpWidget(const SizedBox());
    },
  );
}
