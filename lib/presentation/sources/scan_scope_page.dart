import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/library/file_source.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/sources/source_config.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/media/content_row.dart';
import '../shared/foundations/tokens/app_metrics.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import '../shared/foundations/icons/app_icons.dart';

/// Result returned by [ScanScopePage]: either a newly chosen [entry] to import,
/// or an existing [reused] file source when the user chooses to reuse an
/// overlapping folder instead of indexing it again.
class ScanScopeSelection {
  const ScanScopeSelection.entry(this.entry) : reused = null;
  const ScanScopeSelection.reuse(this.reused) : entry = null;

  final SourceEntry? entry;
  final FileSource? reused;
}

enum _OverlapAction { adjust, reuse, continueImport }

/// Picks the folder of a connection that a new file source scans.
class ScanScopePage extends StatefulWidget {
  const ScanScopePage({
    super.key,
    required this.sources,
    required this.source,
    this.library,
    this.forHome = false,
    this.requireFolder = false,
  });
  final SourceManager sources;
  final String source;
  final LibraryService? library;
  final bool forHome;
  final bool requireFolder;
  @override
  State<ScanScopePage> createState() => _ScanScopePageState();
}

class _ScanScopePageState extends State<ScanScopePage> {
  AppLocalizations get l => AppLocalizations.of(context);
  final List<SourceEntry> _path = [];
  List<SourceEntry> _folders = [];
  List<SourceEntry> _files = [];
  int? _next;
  String? _error;
  bool _busy = false;
  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load({bool more = false}) async {
    setState(() {
      _busy = true;
      _error = null;
      if (!more) {
        _folders = [];
        _files = [];
        _next = null;
      }
    });
    try {
      final page = await widget.sources.browse(
        widget.source,
        BrowseRequest(node: _path.lastOrNull?.ref, offset: more ? _next! : 0),
      );
      if (mounted) {
        setState(() {
          _folders = [
            ...(more ? _folders : <SourceEntry>[]),
            ...page.entries.where((e) => e.isFolder),
          ];
          _files = [
            ...(more ? _files : <SourceEntry>[]),
            ...page.entries.where(
              (e) =>
                  !e.isFolder &&
                  (e.isDisc ||
                      matchesScanExtension(
                        e.name,
                        widget.sources.scanExtensions,
                      )),
            ),
          ];
          _next = page.nextOffset;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is PluginException ? error.message : l.browseFailed;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _overlapMessage(ScopeOverlap overlap, SourceConfig? connection) {
    final existingName =
        overlap.existing.name ?? connection?.displayName ?? l.rootFolder;
    final existingPath = overlap.existing.isRoot
        ? l.sourceRootFolder
        : overlap.existing.root!;
    return switch (overlap.kind) {
      ScopeOverlapKind.exact => l.scopeOverlapExact(existingName, existingPath),
      ScopeOverlapKind.coveredByExisting => l.scopeOverlapCoveredBy(
        existingName,
        existingPath,
      ),
      ScopeOverlapKind.coversExisting => l.scopeOverlapCovers(
        existingName,
        existingPath,
      ),
    };
  }

  Future<void> _confirm(
    SourceEntry selected,
    List<ScopeOverlap> overlaps,
    SourceConfig? connection,
  ) async {
    if (overlaps.isEmpty) {
      Navigator.pop(context, ScanScopeSelection.entry(selected));
      return;
    }
    final primary = overlaps.first;
    final isExact = primary.kind == ScopeOverlapKind.exact;
    final extraCount = overlaps.length - 1;
    final details = [
      _overlapMessage(primary, connection),
      if (extraCount > 0) l.scopeOverlapMore(extraCount),
    ].join('\n');
    final decision = await showShadDialog<_OverlapAction>(
      context: context,
      builder: (c) => ShadDialog.alert(
        title: Text(l.scopeOverlapTitle),
        description: Text(details),
        actions: [
          ShadButton.outline(
            key: const ValueKey('scope-overlap-adjust'),
            onPressed: () => Navigator.pop(c, _OverlapAction.adjust),
            child: Text(l.scopeOverlapAdjust),
          ),
          if (!isExact)
            ShadButton.secondary(
              key: const ValueKey('scope-overlap-continue'),
              onPressed: () => Navigator.pop(c, _OverlapAction.continueImport),
              child: Text(l.scopeOverlapContinue),
            ),
          ShadButton(
            key: const ValueKey('scope-overlap-reuse'),
            onPressed: () => Navigator.pop(c, _OverlapAction.reuse),
            child: Text(l.scopeOverlapReuse),
          ),
        ],
      ),
    );
    if (!mounted || decision == null || decision == _OverlapAction.adjust) {
      return;
    }
    if (decision == _OverlapAction.reuse) {
      Navigator.pop(context, ScanScopeSelection.reuse(primary.existing));
      return;
    }
    Navigator.pop(context, ScanScopeSelection.entry(selected));
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final connection = widget.sources.configs
        .where((config) => config.id == widget.source)
        .firstOrNull;
    final folder = _path.lastOrNull;
    final canConfirm =
        !_busy && _error == null && (!widget.requireFolder || folder != null);
    final overlaps =
        widget.library?.detectScopeOverlaps(
          widget.source,
          folder?.ref.id ?? '',
        ) ??
        const <ScopeOverlap>[];
    final exact = overlaps.firstOrNull;
    final existing = exact?.kind == ScopeOverlapKind.exact
        ? exact?.existing
        : null;
    final windows = switch (Theme.of(context).platform) {
      TargetPlatform.windows ||
      TargetPlatform.macOS ||
      TargetPlatform.linux => true,
      _ => false,
    };
    final pathLabel = [
      connection?.displayName ?? l.rootFolder,
      for (final entry in _path) entry.name,
    ].join(' / ');
    final padding = AppSpacing.page(context);

    return AppPage(
      pageContext: const PageContextData(pageType: 'scan_scope_picker'),
      title: Text(
        widget.forHome ? l.sourceChooseMediaFolder : l.chooseScanScope,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppMetrics.formWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_busy) ShadProgress(),
              Expanded(
                child: ListView(
                  padding: padding,
                  children: [
                    if (windows)
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 4,
                        children: [
                          for (
                            var depth = 0;
                            depth <= _path.length;
                            depth++
                          ) ...[
                            if (depth > 0) const Icon(AppIcons.next, size: 14),
                            if (depth == _path.length)
                              Text(
                                depth == 0
                                    ? connection?.displayName ?? l.rootFolder
                                    : _path[depth - 1].name,
                                style: theme.textTheme.small,
                              )
                            else
                              ShadButton.ghost(
                                size: ShadButtonSize.sm,
                                onPressed: _busy
                                    ? null
                                    : () {
                                        _path.removeRange(depth, _path.length);
                                        unawaited(_load());
                                      },
                                child: Text(
                                  depth == 0
                                      ? connection?.displayName ?? l.rootFolder
                                      : _path[depth - 1].name,
                                ),
                              ),
                          ],
                        ],
                      )
                    else
                      Text(pathLabel, style: theme.textTheme.small),
                    const SizedBox(height: AppSpacing.sm),
                    Text(l.scopeDescription, style: theme.textTheme.muted),
                    if (overlaps.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.md),
                      AppAlert(
                        key: const ValueKey('scope-overlap-banner'),
                        kind: FeedbackKind.warning,
                        title: l.scopeOverlapTitle,
                        description: [
                          _overlapMessage(overlaps.first, connection),
                          if (overlaps.length > 1)
                            l.scopeOverlapMore(overlaps.length - 1),
                        ].join('\n'),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    if (!windows && _path.isNotEmpty)
                      ContentRow(
                        leading: const Icon(AppIcons.parent),
                        title: Text(l.parent),
                        onTap: _busy
                            ? null
                            : () {
                                _path.removeLast();
                                unawaited(_load());
                              },
                      ),
                    if (_error case final error?)
                      AppAlert.error(
                        title: error,
                        action: ShadButton.ghost(
                          onPressed: () => _load(more: _next != null),
                          child: Text(l.retry),
                        ),
                      ),
                    if (!_busy &&
                        _error == null &&
                        _folders.isEmpty &&
                        _files.isEmpty &&
                        _next == null)
                      ContentRow(title: Text(l.folderEmpty)),
                    for (final folder in _folders)
                      ContentRow(
                        leading: const Icon(AppIcons.folder),
                        title: Text(folder.name),
                        trailing: const Icon(AppIcons.next, size: 18),
                        onTap: _busy
                            ? null
                            : () {
                                _path.add(folder);
                                unawaited(_load());
                              },
                      ),
                    for (final file in _files)
                      ContentRow(
                        leading: const Icon(AppIcons.openFile),
                        title: Text(file.name),
                      ),
                    if (_next != null && _error == null)
                      ShadButton.ghost(
                        onPressed: _busy ? null : () => _load(more: true),
                        enabled: !_busy,
                        child: Text(l.loadMore),
                      ),
                  ],
                ),
              ),
              Divider(height: 1, color: theme.colorScheme.border),
              Padding(
                padding: padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l.scanScopeCurrentTarget(pathLabel),
                      key: const ValueKey('scan-scope-target-path'),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.muted,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (windows && existing != null)
                      ShadButton(
                        key: const ValueKey('scope-open-existing'),
                        onPressed: canConfirm
                            ? () => Navigator.pop(
                                context,
                                ScanScopeSelection.reuse(existing),
                              )
                            : null,
                        child: Text(l.scopeOverlapReuse),
                      )
                    else
                      ShadButton(
                        onPressed: canConfirm
                            ? () => _confirm(
                                folder ??
                                    SourceEntry(
                                      ResourceRef(widget.source, ''),
                                      l.rootFolder,
                                      isFolder: true,
                                    ),
                                overlaps,
                                connection,
                              )
                            : null,
                        enabled: canConfirm,
                        child: Text(
                          widget.forHome
                              ? l.sourceAddFolderToLibrary
                              : l.confirmScanScope,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
