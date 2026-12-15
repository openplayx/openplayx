import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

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

/// Picks the folder of a connection that a new file source scans.
class ScanScopePage extends StatefulWidget {
  const ScanScopePage({
    super.key,
    required this.sources,
    required this.source,
    this.forHome = false,
    this.requireFolder = false,
  });
  final SourceManager sources;
  final String source;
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

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final connection = widget.sources.configs
        .where((config) => config.id == widget.source)
        .firstOrNull;
    final folder = _path.lastOrNull;
    final canConfirm =
        !_busy && _error == null && (!widget.requireFolder || folder != null);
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
                    Text(pathLabel, style: theme.textTheme.small),
                    const SizedBox(height: AppSpacing.sm),
                    Text(l.scopeDescription, style: theme.textTheme.muted),
                    const SizedBox(height: AppSpacing.md),
                    if (_path.isNotEmpty)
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
                child: ShadButton(
                  onPressed: canConfirm
                      ? () => Navigator.pop(
                          context,
                          folder ??
                              SourceEntry(
                                ResourceRef(widget.source, ''),
                                l.rootFolder,
                                isFolder: true,
                              ),
                        )
                      : null,
                  enabled: canConfirm,
                  child: Text(
                    widget.forHome
                        ? l.sourceAddFolderToLibrary
                        : l.confirmScanScope,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
