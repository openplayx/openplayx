import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_palette.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/library/library_browse_page.dart';
import 'package:openplayx/presentation/library/library_search_page.dart';
import 'package:openplayx/presentation/library/media_tiles.dart';
import 'package:openplayx/presentation/shared/components/surfaces/media_canvas.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import '../../support/library_test_helpers.dart';

void main() {
  testWidgets(
    'Windows long bilingual titles keep their full tooltip after changing language',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      tester.view.devicePixelRatio = 1.5;
      tester.view.physicalSize = const Size(1536, 900);
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      final sources = Sources();
      final appearances = [
        AppThemeController(initialLanguage: 'zh-Hans'),
        AppThemeController(initialLanguage: 'en'),
      ];
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        tester.view.reset();
        debugDefaultTargetPlatformOverride = null;
        for (final appearance in appearances) {
          appearance.dispose();
        }
        await sources.dispose();
        library.close();
      });
      const title =
          '一个很长的中英文影片标题与副标题 · A very long bilingual movie title and subtitle';
      final id = library.register(
        const SourceEntry(
          ResourceRef('s', '/媒体/一个非常长的目录与文件名.mp4'),
          title,
          isFolder: false,
        ),
      );
      addToLibrary(library, id);
      for (final appearance in appearances) {
        await tester.pumpWidget(
          OpenPlayXApp(
            key: ValueKey(appearance.language),
            appearance: appearance,
            home: MediaCanvas(
              child: LibrarySearchPage(
                service: library,
                sources: sources,
                onPlay: (_) {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('library-search-input')),
          'bilingual',
        );
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();
        expect(
          Localizations.localeOf(
            tester.element(find.byType(LibrarySearchPage)),
          ),
          appearance.locale,
        );
        expect(find.byTooltip(title), findsOneWidget);
        expect(tester.widget<Text>(find.text(title)).maxLines, 2);
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets('search filters the paged library and clearing returns to categories', (
    tester,
  ) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = Sources();
    addTearDown(library.close);
    addTearDown(sources.dispose);
    for (final name in ['Alpha', 'Beta']) {
      final id = library.register(
        SourceEntry(ResourceRef('s', '/$name.mp4'), name, isFolder: false),
      );
      addToLibrary(library, id);
    }
    await tester.pumpWidget(
      TestApp(
        home: MediaCanvas(
          child: LibrarySearchPage(
            service: library,
            sources: sources,
            onPlay: (_) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsNothing);
    expect(find.byType(LibraryBrowseView), findsOneWidget);
    final input = find.byKey(const ValueKey('library-search-input'));
    // The field follows the App theme.
    expect(
      ShadTheme.of(tester.element(input)).brightness,
      (AppThemeController.debugDefaultPalette ?? AppPalette.dark).brightness,
    );
    final editable = find.descendant(
      of: input,
      matching: find.byType(EditableText),
    );
    expect(tester.widget<EditableText>(editable).focusNode.hasFocus, isFalse);
    expect(tester.testTextInput.isVisible, isFalse);
    await tester.tap(input);
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(editable).focusNode.hasFocus, isTrue);
    expect(tester.testTextInput.isVisible, isTrue);
    await tester.enterText(input, 'Alpha');
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsOneWidget);
    expect(find.text('Alpha'), findsWidgets);
    expect(find.text('Beta'), findsNothing);
    await tester.tapAt(
      tester.getRect(find.byType(LibraryGridPage)).bottomRight -
          const Offset(20, 20),
    );
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(editable).focusNode.hasFocus, isFalse);
    expect(tester.testTextInput.isVisible, isFalse);
    expect(tester.widget<EditableText>(editable).controller.text, 'Alpha');
    expect(find.byType(LibraryPosterTile), findsOneWidget);
    await tester.tap(input);
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(editable).focusNode.hasFocus, isTrue);
    expect(tester.testTextInput.isVisible, isTrue);
    await tester.enterText(input, 'not a title');
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsNothing);
    expect(
      find.text(
        AppLocalizations.of(tester.element(find.byType(LibrarySearchPage)))
            .aiNoResults,
      ),
      findsOneWidget,
    );
    await tester.enterText(input, '');
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsNothing);
    expect(find.byType(LibraryBrowseView), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
