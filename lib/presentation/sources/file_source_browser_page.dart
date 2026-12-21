import 'dart:async';

import '../../capabilities/playback/playback_launcher.dart';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../core/capabilities/source_capability.dart';
import '../../data/sources/source_config.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/media/content_row.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import '../shared/components/feedback/app_feedback.dart';
import 'source_browse_memory.dart';
import '../shared/components/forms/text_context_menu.dart';

/// Browses the folders of one file source, starting at its root; files play.
class FileSourceBrowserPage extends StatefulWidget {
  const FileSourceBrowserPage({
    super.key,
    required this.manager,
    required this.sourceId,
    required this.title,
    this.root,
    this.onPlay,
  });
  final SourceManager manager;
  final String sourceId;
  final String title;

  /// Where the file source starts; null browses the connection's own root.
  final ResourceRef? root;
  final ValueChanged<SourceSelection>? onPlay;
  @override
  State<FileSourceBrowserPage> createState() => _FileSourceBrowserPageState();
}

class _FileSourceBrowserPageState extends State<FileSourceBrowserPage> {
  AppLocalizations get l => AppLocalizations.of(context);
  final _folders = <SourceEntry>[];
  final _entries = <SourceEntry>[];
  final _scrollOffsets = <String, double>{};
  final _scrollController = ScrollController();
  int? _next;
  String? _error;
  bool _busy = true;

  String get _rootId => widget.root?.id ?? '';
  String get _nodeKey => _node?.id ?? '';

  @override
  void initState() {
    super.initState();
    final saved = SourceBrowseMemory.read(
      widget.manager,
      widget.sourceId,
      rootId: _rootId,
    );
    if (saved != null) {
      _folders.addAll(saved.folders);
      _scrollOffsets.addAll(saved.scrollOffsets);
    }
    _scrollController.addListener(_onScroll);
    unawaited(_load(restoring: _folders.isNotEmpty));
  }

  @override
  void dispose() {
    _captureScrollOffset();
    _persistBrowseState();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      _scrollOffsets[_nodeKey] = _scrollController.offset;
    }
  }

  void _captureScrollOffset() {
    if (_scrollController.hasClients) {
      _scrollOffsets[_nodeKey] = _scrollController.offset;
    }
  }

  void _persistBrowseState() {
    SourceBrowseMemory.save(
      widget.manager,
      widget.sourceId,
      rootId: _rootId,
      folders: _folders,
      scrollOffsets: _scrollOffsets,
    );
  }

  void _restoreScrollOffset(String nodeKey) {
    final target = _scrollOffsets[nodeKey] ?? 0;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients || _nodeKey != nodeKey) {
        return;
      }
      final clamped = target
          .clamp(0.0, _scrollController.position.maxScrollExtent)
          .toDouble();
      if ((_scrollController.offset - clamped).abs() > 0.5) {
        _scrollController.jumpTo(clamped);
      }
    });
  }

  ResourceRef? get _node => _folders.isEmpty ? widget.root : _folders.last.ref;

  Future<void> _load({bool more = false, bool restoring = false}) async {
    final requestedNode = _nodeKey;
    setState(() {
      _busy = true;
      _error = null;
    });
    var loaded = false;
    try {
      await widget.manager.load();
      final result = await widget.manager.browse(
        widget.sourceId,
        BrowseRequest(node: _node, offset: more ? _next! : 0),
      );
      if (!mounted) return;
      if (!more) _entries.clear();
      _entries.addAll(result.entries);
      _next = result.nextOffset;
      loaded = true;
    } catch (error) {
      if (restoring && _folders.isNotEmpty && mounted) {
        _folders.clear();
        _entries.clear();
        _next = null;
        _persistBrowseState();
        await _load();
        return;
      }
      if (mounted) {
        _error = error is PluginException ? error.message : l.loadSourcesFailed;
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        if (loaded && !more) {
          _restoreScrollOffset(requestedNode);
        }
      }
    }
  }

  Future<void> _open(SourceEntry entry) async {
    _captureScrollOffset();
    if (entry.isFolder) {
      _folders.add(entry);
      _entries.clear();
      _next = null;
      _persistBrowseState();
      await _load();
      return;
    }
    _persistBrowseState();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final selection = await PlaybackLauncher(widget.manager)
          .select(entry.ref, entry.name, entry: entry, wanted: () => mounted);
      if (selection == null) return;
      if (!mounted) {
        await selection.stream.release();
        return;
      }
      if (widget.onPlay != null) {
        widget.onPlay!(selection);
        setState(() => _busy = false);
      } else {
        Navigator.of(context).pop(selection);
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is PluginException ? error.message : l.filePlayFailed;
          _busy = false;
        });
      }
    }
  }

  void _up() => _goToDepth(_folders.length - 1);

  void _goToDepth(int depth) {
    _captureScrollOffset();
    _folders.removeRange(depth, _folders.length);
    _entries.clear();
    _next = null;
    _persistBrowseState();
    unawaited(_load());
  }

  String get _fullPath {
    final connectionName = widget.manager.configs
        .where((c) => c.id == widget.sourceId)
        .firstOrNull
        ?.displayName;
    final rootPath = (widget.root?.id ?? '').trim();
    final normalizedRoot = rootPath.replaceAll(RegExp(r'^/+|/+$'), '');
    final parts = <String>[
      if (connectionName != null &&
          connectionName.isNotEmpty &&
          connectionName != widget.title)
        connectionName,
      widget.title,
      if (normalizedRoot.isNotEmpty)
        ...normalizedRoot.split('/').where((s) => s.isNotEmpty),
      for (final folder in _folders) folder.name,
    ];
    return parts.join(' / ');
  }

  Future<void> _showFullPathDialog() => showShadDialog<void>(
    context: context,
    builder: (dialogContext) => ShadDialog(
      title: Text(l.browseFullPathTitle),
      actions: [
        ShadButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(l.close),
        ),
      ],
      child: SelectableText(
        contextMenuBuilder: buildTextContextMenu,
        _fullPath,
        key: const ValueKey('browser-full-path-text'),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final leafTitle = _folders.isEmpty ? widget.title : _folders.last.name;
    final windows = switch (Theme.of(context).platform) {
      TargetPlatform.windows ||
      TargetPlatform.macOS ||
      TargetPlatform.linux => true,
      _ => false,
    };
    final entries = windows
        ? (_entries.toList()..sort((a, b) {
            if (a.isFolder != b.isFolder) return a.isFolder ? -1 : 1;
            final names = a.name.toLowerCase().compareTo(b.name.toLowerCase());
            return names == 0 ? a.ref.id.compareTo(b.ref.id) : names;
          }))
        : _entries;
    final showParentRow = !windows && _folders.isNotEmpty;
    final rootName =
        widget.manager.configs
            .where((source) => source.id == widget.sourceId)
            .firstOrNull
            ?.displayName ??
        widget.title;
    return PopScope(
      // Back goes up one folder first, then leaves the browser.
      canPop: _folders.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_busy) _up();
      },
      child: AppPage(
        pageContext: PageContextData(
          pageType: 'file_source_browser',
          title: leafTitle,
          entity: {'source_id': widget.sourceId},
          state: {
            'folderDepth': _folders.length,
            'loading': _busy,
            'visibleEntryCount': _entries.length,
          },
        ),
        title: Tooltip(
          message: l.browseViewFullPath,
          child: InkWell(
            key: const ValueKey('browser-title-path-trigger'),
            borderRadius: BorderRadius.circular(6),
            onTap: _showFullPathDialog,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    leafTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Icon(
                  AppIcons.info,
                  size: 16,
                  color: theme.colorScheme.mutedForeground,
                ),
              ],
            ),
          ),
        ),
        body: Column(
          children: [
            if (_busy) ShadProgress(),
            if (windows)
              Padding(
                padding: AppSpacing.page(context),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Row(
                      children: [
                        for (
                          var depth = 0;
                          depth <= _folders.length;
                          depth++
                        ) ...[
                          if (depth > 0) const Icon(AppIcons.next, size: 16),
                          if (depth == _folders.length)
                            Text(depth == 0 ? rootName : _folders.last.name)
                          else
                            ShadButton.ghost(
                              key: ValueKey('browser-ancestor-$depth'),
                              size: ShadButtonSize.sm,
                              onPressed: _busy ? null : () => _goToDepth(depth),
                              child: Text(
                                depth == 0
                                    ? rootName
                                    : _folders[depth - 1].name,
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    AppAlert.error(title: _error!),
                    ShadButton.ghost(
                      onPressed: _busy ? null : _load,
                      child: Text(l.retry),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: AppSpacing.page(context),
                itemCount:
                    (showParentRow ? 1 : 0) +
                    (_entries.isEmpty && !_busy && _error == null
                        ? 1
                        : entries.length) +
                    (_next != null ? 1 : 0),
                itemBuilder: (context, index) {
                  if (showParentRow) {
                    if (index == 0)
                      return ContentRow(
                        leading: Icon(AppIcons.parent),
                        title: Text(l.backToParent),
                        onTap: _busy ? null : _up,
                      );
                    index--;
                  }
                  if (_entries.isEmpty &&
                      !_busy &&
                      _error == null &&
                      index == 0) {
                    return ContentRow(title: Text(l.folderEmpty));
                  }
                  if (index >= entries.length)
                    return ShadButton.ghost(
                      onPressed: _busy ? null : () => _load(more: true),
                      child: Text(l.loadMore),
                    );
                  final entry = entries[index];
                  // Files outside the scan extensions (pdf, zip, ...) are listed
                  // for context but can't be played.
                  final playable =
                      entry.isFolder ||
                      matchesScanExtension(
                        entry.name,
                        widget.manager.scanExtensions,
                      );
                  final row = ContentRow(
                    leading: Icon(
                      entry.isFolder
                          ? AppIcons.folder
                          : playable
                          ? AppIcons.playMedia
                          : AppIcons.otherFile,
                    ),
                    title: Text(entry.name),
                    onTap: _busy || !playable ? null : () => _open(entry),
                  );
                  if (!playable) return Opacity(opacity: .5, child: row);
                  if (!windows || _busy) return row;
                  return GestureDetector(
                    onSecondaryTapDown: (event) async {
                      final overlay =
                          Navigator.of(context).overlay!.context
                                  .findRenderObject()!
                              as RenderBox;
                      final point = overlay.globalToLocal(event.globalPosition);
                      final open = await showMenu<bool>(
                        context: context,
                        position: RelativeRect.fromSize(
                          point & Size.zero,
                          overlay.size,
                        ),
                        items: [
                          PopupMenuItem(
                            value: true,
                            child: Text(
                              entry.isFolder ? l.browseSourceFiles : l.play,
                            ),
                          ),
                        ],
                      );
                      if (open == true &&
                          mounted &&
                          !_busy &&
                          _entries.contains(entry)) {
                        await _open(entry);
                      }
                    },
                    child: row,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
