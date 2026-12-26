import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/library/media_models.dart';
import '../../core/models/media_age_rating.dart';
import '../../core/models/media_genres.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptations/tv/tv_action.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/surfaces/media_canvas.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import 'media_tiles.dart';

/// Opens the detail page of library [row] above [context]'s page.
typedef OpenLibraryRow = void Function(BuildContext context, dynamic row);

/// The library's categories, shown by the search page until something is
/// typed. Categories without titles are left out.
class LibraryBrowseView extends StatefulWidget {
  const LibraryBrowseView({
    super.key,
    required this.service,
    required this.artwork,
    required this.onOpen,
    this.onExternalSearch,
  });
  final LibraryService service;
  final ArtworkService artwork;
  final OpenLibraryRow onOpen;

  /// Searches outside the library; offered after the categories.
  final VoidCallback? onExternalSearch;

  @override
  State<LibraryBrowseView> createState() => _LibraryBrowseViewState();
}

class _LibraryBrowseViewState extends State<LibraryBrowseView> {
  LibraryFacets? _facets;
  bool _failed = false, _loading = false, _stale = false;
  Timer? _refresh;
  StreamSubscription<void>? _changes;
  late (String, int) _revision;

  (String, int) get _currentRevision => (
    widget.service.repository.posterRevision,
    widget.service.repository.progressRevision,
  );

  @override
  void initState() {
    super.initState();
    _revision = _currentRevision;
    unawaited(_load());
    _changes = widget.service.changes.listen((_) {
      if (!mounted || widget.service.isClosing) return;
      final revision = _currentRevision;
      if (revision == _revision) return;
      _revision = revision;
      // A scan reports many changes; count again once they pause.
      _refresh?.cancel();
      _refresh = Timer(const Duration(milliseconds: 500), _load);
    });
  }

  @override
  void dispose() {
    _refresh?.cancel();
    unawaited(_changes?.cancel());
    super.dispose();
  }

  Future<void> _load() async {
    if (_loading) {
      _stale = true;
      return;
    }
    _loading = true;
    try {
      do {
        _stale = false;
        final facets = await widget.service.browseFacetsAsync();
        if (!mounted) return;
        setState(() {
          _facets = facets;
          _failed = false;
        });
      } while (_stale);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      _loading = false;
    }
  }

  void _open(
    String title, {
    String? contentType,
    String? genre,
    int? year,
    int? age,
    int? score,
    bool? watched,
    BuildContext? from,
  }) => openLibraryCategory(
    from ?? context,
    title: title,
    contentType: contentType,
    genre: genre,
    year: year,
    age: age,
    score: score,
    watched: watched,
    service: widget.service,
    artwork: widget.artwork,
    onOpen: widget.onOpen,
  );

  void _openChoices(
    String title,
    List<_Choice> Function(BuildContext page) build,
  ) => unawaited(
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'LibraryChoicesPage'),
        builder: (page) => MediaCanvas(
          child: AppPage(
            pageContext: const PageContextData(pageType: 'library_choices'),
            title: Text(title),
            body: _ChoiceList(choices: build(page), autofocus: true),
          ),
        ),
      ),
    ),
  );

  /// A category whose choices are numbers.
  _Choice _group(
    String id,
    IconData icon,
    String title,
    List<LibraryFacet<int>> facets,
    String Function(int value) label,
    void Function(String label, int value, BuildContext page) open,
  ) => _Choice(
    id: '${id}s',
    icon: icon,
    label: title,
    onOpen: () => _openChoices(
      title,
      (page) => [
        for (final facet in facets)
          _Choice(
            id: '$id-${facet.value}',
            label: label(facet.value),
            count: facet.count,
            onOpen: () => open(label(facet.value), facet.value, page),
          ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final facets = _facets;
    if (facets == null) {
      return _failed
          ? Center(
              child: ShadButton.outline(
                onPressed: () => unawaited(_load()),
                child: Text(l.retry),
              ),
            )
          : const SizedBox.shrink();
    }
    final external = widget.onExternalSearch;
    if (facets.all == 0 && external == null)
      return Center(child: Text(l.aiNoResults));
    return _ChoiceList(
      choices: [
        if (facets.movies > 0)
          _Choice(
            id: 'movies',
            icon: AppIcons.movie,
            label: l.libraryBrowseAllMovies,
            count: facets.movies,
            onOpen: () => _open(l.libraryBrowseAllMovies, contentType: 'movie'),
          ),
        if (facets.series > 0)
          _Choice(
            id: 'series',
            icon: AppIcons.tv,
            label: l.libraryBrowseAllShows,
            count: facets.series,
            onOpen: () => _open(l.libraryBrowseAllShows, contentType: 'series'),
          ),
        if (facets.all > 0)
          _Choice(
            id: 'recent',
            icon: AppIcons.clock,
            label: l.recentlyAdded,
            count: facets.all,
            onOpen: () => _open(l.recentlyAdded),
          ),
        if (facets.unwatched > 0)
          _Choice(
            id: 'unwatched',
            icon: AppIcons.unwatched,
            label: l.libraryBrowseUnwatched,
            count: facets.unwatched,
            onOpen: () => _open(l.libraryBrowseUnwatched, watched: false),
          ),
        if (facets.genres.isNotEmpty)
          _Choice(
            id: 'genres',
            icon: AppIcons.genres,
            label: l.libraryBrowseByGenre,
            onOpen: () => _openChoices(
              l.libraryBrowseByGenre,
              (page) => [
                for (final genre in facets.genres)
                  () {
                    final label = MediaGenres.label(
                      genre.value,
                      l.localeName,
                      fallback: genre.label,
                    );
                    return _Choice(
                      id: 'genre-${genre.value}',
                      label: label,
                      count: genre.count,
                      onOpen: () =>
                          _open(label, genre: genre.value, from: page),
                    );
                  }(),
              ],
            ),
          ),
        if (facets.years.isNotEmpty)
          _group(
            'year',
            AppIcons.calendar,
            l.libraryBrowseByYear,
            facets.years,
            (year) => '$year',
            (label, year, page) => _open(label, year: year, from: page),
          ),
        if (facets.scores.isNotEmpty)
          _group(
            'score',
            AppIcons.score,
            l.libraryBrowseByScore,
            facets.scores,
            (score) => switch (score) {
              9 => '9.0+',
              0 => '< 6.0',
              _ => '$score.0–$score.9',
            },
            (label, score, page) => _open(label, score: score, from: page),
          ),
        if (facets.ages.isNotEmpty)
          _group(
            'age',
            AppIcons.family,
            l.libraryBrowseByAge,
            facets.ages,
            (age) => _ageLabel(l, age),
            (label, age, page) => _open(label, age: age, from: page),
          ),
        if (external != null)
          _Choice(
            id: 'external',
            icon: AppIcons.search,
            label: l.extVideoSearchEntry,
            onOpen: external,
          ),
      ],
    );
  }
}

class _Choice {
  const _Choice({
    required this.id,
    required this.label,
    required this.onOpen,
    this.icon,
    this.count,
  });
  final String id, label;
  final IconData? icon;
  final int? count;
  final VoidCallback onOpen;

  Key get key => ValueKey(
    id == 'external' ? 'external-video-search-entry' : 'library-browse-$id',
  );
}

/// One column of rows on a phone, more where the window is wide.
class _ChoiceList extends StatelessWidget {
  const _ChoiceList({required this.choices, this.autofocus = false});
  final List<_Choice> choices;

  /// Whether a remote starts on the first choice.
  final bool autofocus;

  static const _columnWidth = 320.0;

  @override
  Widget build(BuildContext context) {
    final television = AppExperience.isTelevision(context);
    return LayoutBuilder(
      builder: (context, box) {
        final gutter = television ? 48.0 : 20.0;
        final width = box.maxWidth - gutter * 2;
        final columns = (width / _columnWidth).floor().clamp(1, 4);
        return GridView.builder(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(gutter, AppSpacing.md, gutter, 32),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: columns == 1 ? 0 : AppSpacing.sm,
            mainAxisExtent:
                MediaQuery.textScalerOf(context).scale(_ChoiceRow.fontSize) *
                    1.4 +
                32,
          ),
          itemCount: choices.length,
          itemBuilder: (context, i) => _ChoiceRow(
            key: choices[i].key,
            choice: choices[i],
            divided: columns == 1 && !television,
            autofocus: autofocus && television && i == 0,
          ),
        );
      },
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    super.key,
    required this.choice,
    required this.divided,
    required this.autofocus,
  });
  final _Choice choice;
  final bool divided, autofocus;

  static const fontSize = 17.0;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final muted = TextStyle(fontSize: 15, color: colors.mutedForeground);
    final content = Row(
      children: [
        if (choice.icon != null) ...[
          Icon(choice.icon, size: 20),
          const SizedBox(width: AppSpacing.lg),
        ],
        Expanded(
          child: Text(
            choice.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: fontSize),
          ),
        ),
        if (choice.count != null) ...[
          const SizedBox(width: AppSpacing.sm),
          Text('${choice.count}', style: muted),
        ],
        const SizedBox(width: AppSpacing.sm),
        Icon(
          Directionality.of(context) == TextDirection.rtl
              ? AppIcons.previous
              : AppIcons.next,
          size: 16,
          color: colors.mutedForeground,
        ),
      ],
    );
    if (AppExperience.isTelevision(context)) {
      return TvAction(
        onPressed: choice.onOpen,
        autofocus: autofocus,
        // Full-width rows must not grow past the page gutters.
        focusScale: 1,
        quiet: true,
        child: content,
      );
    }
    return Semantics(
      button: true,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          border: divided
              ? Border(bottom: BorderSide(color: colors.border))
              : null,
        ),
        child: Material(
          color: divided ? Colors.transparent : colors.card,
          borderRadius: divided ? null : theme.radius,
          child: InkWell(
            onTap: choice.onOpen,
            borderRadius: divided ? null : theme.radius,
            hoverColor: colors.accent,
            focusColor: colors.accent,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: divided ? AppSpacing.xs : AppSpacing.lg,
              ),
              child: DefaultTextStyle.merge(
                style: TextStyle(color: colors.foreground),
                child: content,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pushes the poster wall of one category.
void openLibraryCategory(
  BuildContext context, {
  required String title,
  required LibraryService service,
  required ArtworkService artwork,
  required OpenLibraryRow onOpen,
  String? contentType,
  String? genre,
  int? year,
  int? age,
  int? score,
  bool? watched,
}) => unawaited(
  Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      settings: const RouteSettings(name: 'LibraryCategoryPage'),
      builder: (page) => MediaCanvas(
        child: LibraryGridPage(
          title: title,
          service: service,
          emptyLabel: AppLocalizations.of(page).aiNoResults,
          contentType: contentType,
          // Changes are patched in by content type only, so a page with
          // another filter loads again instead.
          posterQuery: [
            genre,
            year,
            age,
            score,
            watched,
          ].every((f) => f == null),
          refreshOnProgress: watched != null,
          fetch: (offset, limit) => service.queryAsync(
            contentType: contentType,
            genre: genre,
            year: year,
            age: age,
            score: score,
            watched: watched,
            topLevel: true,
            offset: offset,
            limit: limit,
          ),
          tileBuilder: (context, row) => LibraryPosterTile(
            key: ValueKey(row['id']),
            service: service,
            artwork: artwork,
            media: row,
            onTap: () => onOpen(context, row),
          ),
        ),
      ),
    ),
  ),
);

/// "12+ (PG-13)": the age, then the US rating the group stands for.
String _ageLabel(AppLocalizations l, int age) {
  final label = age == 0 ? l.libraryBrowseAllAges : '$age+';
  final rating = MediaAgeRating.usRatings[age];
  return switch (l.localeName.split('_').first) {
    'zh' || 'ja' => '$label（$rating）',
    _ => '$label ($rating)',
  };
}
