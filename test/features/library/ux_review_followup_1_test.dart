import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx/capabilities/playback/models/player_state.dart';
import 'package:openplayx/capabilities/playback/playback_launcher.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx/presentation/sources/widgets/source_kind_icon.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/fake_sources.dart';
import '../player/player_page_test.dart' show FakeBackend;

class _NarrowSeriesSources extends Sources {
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    final node = request.node?.id;
    if (node == null) {
      return const BrowseResult([
        SourceEntry(
          ResourceRef('s', 'show'),
          'Show',
          isFolder: true,
          media: SourceMediaInfo(id: 'show', title: 'Show', kind: 'series'),
        ),
      ]);
    }
    if (node == 'show') {
      return const BrowseResult([
        SourceEntry(
          ResourceRef('s', 's1'),
          'Season 1',
          isFolder: true,
          media: SourceMediaInfo(
            id: 's1',
            title: 'Season 1',
            kind: 'season',
            parentId: 'show',
            season: 1,
          ),
        ),
      ]);
    }
    return BrowseResult([
      for (var episode = 1; episode <= 24; episode++)
        SourceEntry(
          ResourceRef('s', 's1-e$episode.mkv'),
          's1-e$episode.mkv',
          isFolder: false,
          media: SourceMediaInfo(
            id: 's1-e$episode',
            title: 'Episode 1.$episode',
            kind: 'episode',
            parentId: 's1',
            season: 1,
            episode: episode,
          ),
        ),
    ]);
  }
}

void main() {
  group('06-04.2 episode view-all label & narrow layout', () {
    testWidgets(
      'renders season-specific episode count without overflow on 375px mobile and preserves scroll on pop',
      (tester) async {
        tester.view.physicalSize = const Size(375, 560);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final library = LibraryService(sqlite3.openInMemory());
        final sources = _NarrowSeriesSources();
        final artwork = ArtworkService(sources);
        addTearDown(library.close);
        addTearDown(artwork.dispose);
        addTearDown(sources.dispose);

        final binding = library.addFileSource('s', name: 'Series');
        await tester.runAsync(() => library.scan(binding, sources));
        final show = library
            .query(search: 'Show')
            .firstWhere((m) => m['title'] == 'Show');

        await tester.pumpWidget(
          OpenPlayXApp(
            appearance: AppThemeController(initialLanguage: 'zh'),
            home: MediaDetailPage(
              service: library,
              sources: sources,
              artwork: artwork,
              media: show,
              resourceLabel: (_) => 'NAS',
              play: (_, _) async {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(MediaDetailPage)),
        );
        final viewAll = find.byKey(const ValueKey('detail-view-all-episodes'));
        await tester.ensureVisible(viewAll);
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: viewAll,
            matching: find.text(
              l.detailViewAllSeasonEpisodes(l.seasonLabel(1), 24),
            ),
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        final scroll = Scrollable.of(tester.element(viewAll));
        expect(scroll.position.maxScrollExtent, greaterThan(0));
        scroll.position.jumpTo(
          scroll.position.maxScrollExtent.clamp(0.0, 80.0),
        );
        await tester.pumpAndSettle();
        final scrollBefore = scroll.position.pixels;
        expect(scrollBefore, greaterThan(0));

        await tester.tap(viewAll);
        await tester.pumpAndSettle();
        expect(find.textContaining('Episode 1.1'), findsWidgets);

        await tester.pageBack();
        await tester.pumpAndSettle();

        expect(
          Scrollable.of(tester.element(viewAll)).position.pixels,
          closeTo(scrollBefore, 1.0),
        );
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 1));
      },
    );
  });

  group('G-04 SourceKindIcon & TmdbBrandIcon contrast', () {
    testWidgets('TmdbBrandIcon renders navy badge with TMDB mark in light & dark', (
      tester,
    ) async {
      for (final mode in [ThemeMode.light, ThemeMode.dark]) {
        await tester.pumpWidget(
          OpenPlayXApp(
            key: ValueKey(mode),
            appearance: AppThemeController(initialMode: mode),
            home: const Scaffold(body: Center(child: TmdbBrandIcon(size: 36))),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('TMDB'), findsOneWidget);
        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(TmdbBrandIcon),
            matching: find.byType(Container),
          ),
        );
        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.color, const Color(0xFF0D253F));
        if (mode == ThemeMode.dark) {
          expect(decoration.border, isNotNull);
        } else {
          expect(decoration.border, isNull);
        }
      }
    });

    testWidgets('SourceKindIcon uses high-contrast light colors, dark Plex pill, and light border', (
      tester,
    ) async {
      const expectedLightColors = <SourceKind, Color>{
        SourceKind.local: Color(0xFFB45309),
        SourceKind.webdav: Color(0xFF0369A1),
        SourceKind.sftp: Color(0xFF047857),
        SourceKind.s3: Color(0xFFC2410C),
        SourceKind.dlna: Color(0xFFBE185D),
        SourceKind.smb: Color(0xFF1D4ED8),
        SourceKind.ftp: Color(0xFF6D28D9),
      };

      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: AppThemeController(initialMode: ThemeMode.light),
          home: Scaffold(
            body: Wrap(
              children: [
                const SourceKindIcon(SourceKind.plex, key: ValueKey('plex')),
                for (final kind in expectedLightColors.keys)
                  SourceKindIcon(kind, key: ValueKey(kind.name)),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final plexContainer = tester.widget<Container>(
        find.descendant(
          of: find.byKey(const ValueKey('plex')),
          matching: find.byType(Container),
        ),
      );
      final plexDecoration = plexContainer.decoration! as BoxDecoration;
      expect(plexDecoration.color, const Color(0xFF1F2328));
      expect(plexDecoration.border, isNotNull);

      for (final entry in expectedLightColors.entries) {
        final finder = find.byKey(ValueKey(entry.key.name));
        final icon = tester.widget<Icon>(
          find.descendant(of: finder, matching: find.byType(Icon)),
        );
        expect(icon.color, entry.value, reason: 'light color for ${entry.key}');
        final container = tester.widget<Container>(
          find.descendant(of: finder, matching: find.byType(Container)),
        );
        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.border, isNotNull);
      }

      await tester.pumpWidget(
        OpenPlayXApp(
          key: const ValueKey('source-kind-dark'),
          appearance: AppThemeController(initialMode: ThemeMode.dark),
          home: const Scaffold(
            body: SourceKindIcon(SourceKind.plex, key: ValueKey('plex-dark')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final darkPlex = tester.widget<Container>(
        find.descendant(
          of: find.byKey(const ValueKey('plex-dark')),
          matching: find.byType(Container),
        ),
      );
      final darkDecoration = darkPlex.decoration! as BoxDecoration;
      expect(
        darkDecoration.color,
        ShadTheme.of(
          tester.element(find.byKey(const ValueKey('plex-dark'))),
        ).colorScheme.muted,
      );
      expect(darkDecoration.border, isNull);
    });
  });

  group('07-01.2 mobile player top bar', () {
    testWidgets('uses back icon and visible AI assistant pill with tooltip', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final backend = FakeBackend();
      var assistantTapped = 0;

      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: AppThemeController(initialLanguage: 'zh'),
          home: PlayerPage(
            backend: backend,
            onAssistantPressed: () => assistantTapped++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));

      // Top-left back button uses AppIcons.back and keeps tooltip l.back.
      expect(find.byKey(const ValueKey('player-back')), findsOneWidget);
      expect(find.byTooltip(l.back), findsOneWidget);
      expect(find.byIcon(AppIcons.back), findsOneWidget);
      expect(find.byIcon(AppIcons.collapsePlayer), findsNothing);

      // Top-right AI assistant button shows icon + visible label and triggers callback.
      final assistant = find.byKey(const ValueKey('player-assistant'));
      expect(assistant, findsOneWidget);
      expect(find.byIcon(AppIcons.assistant), findsOneWidget);
      expect(find.text(l.aiAssistant), findsOneWidget);
      expect(find.byTooltip(l.aiAssistant), findsOneWidget);

      await tester.tap(assistant);
      await tester.pump();
      expect(assistantTapped, 1);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    });
  });

  group('07-03.1 playback error classification & display', () {
    test('classifies MediaUnavailable and remote/identity PluginExceptions', () {
      expect(
        PlayerController.classifyError(
          const MediaUnavailable(ResourceRef('s', 'missing.mkv')),
        ),
        PlayerError.notFound,
      );
      expect(
        PlayerController.classifyError(
          const PluginException('remoteUnavailable', 'relay offline'),
        ),
        PlayerError.network,
      );
      expect(
        PlayerController.classifyError(
          const PluginException('localIdentityUnavailable', 'no identity'),
        ),
        PlayerError.network,
      );
      expect(
        PlayerController.classifyError(Exception('totally unknown failure')),
        PlayerError.playbackCommand,
      );
    });

    testWidgets('shows classified error copy vs unknown fallback on mobile', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final backend = FakeBackend();
      final key = GlobalKey<PlayerPageState>();
      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: AppThemeController(initialLanguage: 'zh'),
          home: PlayerPage(
            key: key,
            backend: backend,
            pickMedia: () async => throw const PluginException(
              'remoteUnavailable',
              'relay unreachable',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
      await key.currentState!.openFile();
      await tester.pumpAndSettle();

      expect(find.text(l.plErrorNetworkTitle), findsOneWidget);
      expect(find.text(l.plErrorNetworkHint), findsOneWidget);
      expect(find.text(l.filePlayFailed), findsNothing);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    });
  });
}
