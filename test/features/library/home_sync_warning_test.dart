import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/library/adaptations/mobile/home_hero_mobile.dart';
import 'package:openplayx/presentation/library/home_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import '../../support/library_test_helpers.dart';
import '../../support/tv_remote_audit.dart';
import '../player/player_page_test.dart' show FakeBackend;

enum _Device { phone, desktop, tv, linuxTv }

void main() {
  final warning = find.byKey(const ValueKey('home-sync-warning'));
  final retry = find.byKey(const ValueKey('home-retry-sync'));
  final recover = find.byKey(const ValueKey('home-sync-recover'));

  void failure(String? error) => SpaceModel.debugDisplayOverride.value = {
    'usesSpaceSession': true,
    'error': error,
  };

  void addMovie(LibraryService library, {required bool hero}) {
    final id = library.register(
      const SourceEntry(ResourceRef('s', '/film.mp4'), 'Film', isFolder: false),
    );
    addToLibrary(library, id);
    if (!hero) return;
    library.transaction(
      () => library.metadata.apply(
        id,
        MetadataRecord(
          ref: const MetadataRef('tmdb', MediaKind.movie, 'film'),
          fields: const {
            'title': 'Film',
            'kind': 'movie',
            'overview': 'Overview.',
            'rating': 8.4,
          },
          artwork: const [
            ArtworkDescriptor(id: 'poster', type: 'poster'),
            ArtworkDescriptor(id: 'backdrop', type: 'backdrop'),
          ],
        ),
        sourceKey: 'tmdb',
        authority: 100,
        expectedRevision: 0,
        operationId: 'seed',
        select: true,
      ),
    );
  }

  Future<LibraryService> open(
    WidgetTester tester,
    _Device device, {
    bool movie = true,
    bool hero = true,
    String? error = 'sync_unavailable',
    bool shell = false,
    VoidCallback? onBackToWelcome,
  }) async {
    debugDefaultTargetPlatformOverride = switch (device) {
      _Device.phone || _Device.tv => TargetPlatform.android,
      _Device.desktop => TargetPlatform.macOS,
      _Device.linuxTv => TargetPlatform.linux,
    };
    tester.view.physicalSize = device == _Device.phone
        ? const Size(390, 844)
        : const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    if (device == _Device.phone) {
      tester.view.padding = const FakeViewPadding(top: 44);
    }
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = Sources();
    addTearDown(() async {
      debugDefaultTargetPlatformOverride = null;
      SpaceModel.debugDisplayOverride.value = const {};
      tester.view.reset();
      await sources.dispose();
      library.close();
    });
    failure(error);
    if (movie) addMovie(library, hero: hero);
    await tester.pumpWidget(
      AppExperience(
        television: device == _Device.tv || device == _Device.linuxTv,
        child: TestApp(
          home: shell
              ? AppShell(
                  library: library,
                  sources: sources,
                  backend: FakeBackend(),
                )
              : HomePage(
                  sources: sources,
                  service: library,
                  onPlay: (_) {},
                  onResume: (_) {},
                  onOpenFile: () {},
                  onBackToWelcome: onBackToWelcome,
                ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return library;
  }

  Future<void> close(WidgetTester tester) async {
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    debugDefaultTargetPlatformOverride = null;
  }

  for (final device in _Device.values) {
    for (final hero in [true, false]) {
      testWidgets('a filled home warns of a failed sync: $device hero=$hero', (
        tester,
      ) async {
        var recovered = 0;
        await open(
          tester,
          device,
          hero: hero,
          onBackToWelcome: () => recovered++,
        );
        expect(warning, findsOneWidget);
        expect(find.byType(SharedLibrarySyncFailure), findsNothing);
        if (recover.hitTestable().evaluate().isEmpty) {
          await tester.ensureVisible(recover);
        }
        await tester.pumpAndSettle();
        await tester.tap(retry);
        await tester.pumpAndSettle();
        await tester.tap(recover);
        expect(recovered, 1);

        failure('content_confirmation_required');
        await tester.pumpAndSettle();
        expect(warning, findsNothing);
        failure(null);
        await tester.pumpAndSettle();
        expect(warning, findsNothing);
        await close(tester);
      });
    }
  }

  for (final device in [_Device.phone, _Device.tv, _Device.linuxTv]) {
    testWidgets('an empty home shows only the whole failure: $device', (
      tester,
    ) async {
      await open(tester, device, movie: false);
      expect(find.byType(SharedLibrarySyncFailure), findsOneWidget);
      expect(warning, findsNothing);
      await close(tester);
    });
  }

  testWidgets('the phone hero still runs under the status bar', (tester) async {
    await open(tester, _Device.phone);
    final hero = tester.getRect(find.byType(MobileHomeHero));
    expect(hero.top, 0);
    expect(tester.getRect(warning).top, greaterThanOrEqualTo(hero.bottom));
    await close(tester);
  });

  testWidgets('going on with local media hides that failure until a sync '
      'succeeds', (tester) async {
    final library = await open(tester, _Device.phone, movie: false);
    await tester.tap(find.byKey(const ValueKey('sync-continue-local')));
    await tester.pumpAndSettle();
    addMovie(library, hero: false);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.text('Film'), findsWidgets);
    expect(warning, findsNothing);

    // Another failure is news.
    failure('sync_device_revoked');
    await tester.pumpAndSettle();
    expect(warning, findsOneWidget);
    failure('sync_unavailable');
    await tester.pumpAndSettle();
    expect(warning, findsNothing);
    // So is the same one after a sync that worked.
    failure(null);
    await tester.pumpAndSettle();
    failure('sync_unavailable');
    await tester.pumpAndSettle();
    expect(warning, findsOneWidget);
    await close(tester);
  });

  for (final hero in [true, false]) {
    testWidgets('the remote reaches the warning, which takes no focus by '
        'itself: hero=$hero', (tester) async {
      await open(tester, _Device.tv, hero: hero, shell: true);
      expect(warning, findsOneWidget);
      final audit = TvRemoteAudit(tester);
      final start = audit.focused;
      expect(start, isNotNull);
      bool inWarning(FocusNode? node) =>
          node?.context?.findAncestorWidgetOfExactType<Wrap>() != null &&
          TvRemoteAudit.describe(node).contains('home-');
      expect(inWarning(start), isFalse);
      final toggle = tester.getRect(
        find.byKey(const ValueKey('tv-nav-toggle')),
      );
      expect(tester.getRect(warning).overlaps(toggle), isFalse);

      final arrow = hero
          ? LogicalKeyboardKey.arrowDown
          : LogicalKeyboardKey.arrowUp;
      String at() => TvRemoteAudit.describe(audit.focused);
      for (var i = 0; i < 4 && !at().contains('home-retry-sync'); i++) {
        await audit.press(arrow);
      }
      expect(at(), contains('home-retry-sync'));
      await audit.press(LogicalKeyboardKey.select);
      expect(at(), contains('home-retry-sync'), reason: 'keeps the focus');
      await audit.press(LogicalKeyboardKey.arrowRight);
      expect(at(), contains('home-sync-recover'));
      expect(await audit.page(), isEmpty);
      await close(tester);
    });
  }
}
