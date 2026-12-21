import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/sources/source_config.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import 'connector_source_setup.dart';
import 'scan_scope_page.dart';
import 'source_instance_form.dart';
import 'widgets/scan_progress_sheet.dart';
import 'widgets/source_kind_icon.dart';

/// The one add entry, shared by Home and Sources: common sources, Connector
/// sources, saved connections, and expanded protocol groups (media servers,
/// network storage, cloud storage).
///
/// Without a [library] (no media library yet) it only adds connections.
class AddVideoPage extends StatefulWidget {
  const AddVideoPage({super.key, required this.sources, this.library});
  final SourceManager sources;
  final LibraryService? library;

  static Future<bool?> open(
    BuildContext context, {
    required SourceManager sources,
    LibraryService? library,
  }) {
    final page = AddVideoPage(sources: sources, library: library);
    const settings = RouteSettings(name: 'AddVideoPage');
    if (Theme.of(context).platform == TargetPlatform.windows) {
      return showDialog<bool>(
        context: context,
        useRootNavigator: false,
        routeSettings: settings,
        builder: (context) => Dialog(
          key: const ValueKey('desktop-source-picker'),
          clipBehavior: Clip.antiAlias,
          insetPadding: const EdgeInsets.all(20),
          constraints: const BoxConstraints(maxWidth: 720, maxHeight: 700),
          child: page,
        ),
      );
    }
    return Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(settings: settings, builder: (_) => page));
  }

  @override
  State<AddVideoPage> createState() => _AddVideoPageState();
}

class _AddVideoPageState extends State<AddVideoPage> {
  StreamSubscription<SourceChange>? _sourceChanges;
  bool _loading = true;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _sourceChanges = widget.sources.changes.listen((_) {
      if (mounted) setState(() {});
    });
    unawaited(_load());
  }

  @override
  void dispose() {
    unawaited(_sourceChanges?.cancel());
    super.dispose();
  }

  Future<void> _load() async {
    try {
      await widget.sources.load();
    } catch (_) {
      if (mounted) _error = AppLocalizations.of(context).loadSourcesFailed;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // SMB hosts and S3 endpoints must choose a share/bucket. Media servers
  // choose a library; no implicit traversal of every library on the server.
  bool _needsFolder(SourceConfig config) =>
      !config.isFileSource ||
      (config.kind == SourceKind.smb || config.kind == SourceKind.s3) &&
          Uri.parse(config.address).path.replaceAll('/', '').isEmpty;

  Future<bool> _bind(String id, {bool existing = false}) async {
    final l = AppLocalizations.of(context);
    final library = widget.library;
    if (library == null) return true;
    try {
      final config = widget.sources.configs.firstWhere((c) => c.id == id);
      SourceEntry? scope;
      String? reusedId;
      String bindingTitle = config.displayName;
      if (existing || (config.kind != SourceKind.local && !config.kind.oauth)) {
        final selection = await Navigator.of(context).push<ScanScopeSelection>(
          MaterialPageRoute(
            settings: const RouteSettings(name: 'ScanScopePage'),
            builder: (_) => ScanScopePage(
              sources: widget.sources,
              source: id,
              library: library,
              forHome: true,
              requireFolder: _needsFolder(config),
            ),
          ),
        );
        if (selection == null || !mounted) return false;
        if (selection.reused case final reused?) {
          if (!reused.enabled) library.setFileSourceEnabled(reused.id, true);
          reusedId = reused.id;
          bindingTitle = reused.name ?? config.displayName;
        } else {
          scope = selection.entry;
          if (scope != null && scope.ref.id.isNotEmpty) {
            bindingTitle = scope.name;
          }
        }
      }
      final binding =
          reusedId ??
          await library.addToHomeAsync(
            id,
            root: scope?.ref.id,
            name: scope == null || scope.ref.id.isEmpty
                ? config.displayName
                : scope.name,
            entry: scope,
          );
      library.startScan(binding, widget.sources);
      if (mounted) {
        await showScanProgressDialog(
          context,
          library: library,
          sources: widget.sources,
          bindingId: binding,
          title: bindingTitle,
        );
      }
      return true;
    } catch (_) {
      if (mounted) {
        showAppToast(context, l.homeBindingFailed, kind: FeedbackKind.error);
      }
      return false;
    }
  }

  Future<bool> _add(SourceKind kind) async {
    if (_busy) return false;
    setState(() => _busy = true);
    final added = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'SourceInstanceForm'),
        builder: (_) => SourceInstanceForm(
          manager: widget.sources,
          initialKind: kind,
          providerSelected: true,
          onAddToHome: widget.library == null ? null : (id) => _bind(id),
        ),
      ),
    );
    if (mounted) setState(() => _busy = false);
    return added == true;
  }

  Future<void> _selectKind(SourceKind kind) async {
    if (await _add(kind) && mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _existing(String id) async {
    if (_busy) return;
    setState(() => _busy = true);
    final added = await _bind(id, existing: true);
    if (!mounted) return;
    if (added) {
      Navigator.pop(context, true);
    } else {
      setState(() => _busy = false);
    }
  }

  String _kindLabel(AppLocalizations l, SourceKind kind) =>
      kind == SourceKind.local ? l.localFolder : kind.label;

  Widget _quickSourceCard(BuildContext context, SourceKind kind, {Key? key}) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: key,
          borderRadius: BorderRadius.circular(12),
          onTap: _busy ? null : () => _selectKind(kind),
          child: Ink(
            decoration: BoxDecoration(
              color: colors.muted.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.border),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.md,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SourceKindIcon(kind, size: 32),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _kindLabel(l, kind),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.small.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final windows = Theme.of(context).platform == TargetPlatform.windows;
    return AppPage(
      title: Text(l.addSource),
      pageContext: const PageContextData(pageType: 'add_video'),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SettingsListView(
              children: [
                if (_error != null)
                  AppAlert.error(
                    title: _error!,
                    action: ShadButton.ghost(
                      onPressed: () {
                        setState(() {
                          _error = null;
                          _loading = true;
                        });
                        unawaited(_load());
                      },
                      child: Text(l.retry),
                    ),
                  ),
                SettingsSection(
                  key: const ValueKey('source-common-section'),
                  title: windows ? l.localFolder : l.sourceCommonSection,
                  footer: widget.library == null ? null : l.sourcePickerHelp,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        children: [
                          _quickSourceCard(
                            context,
                            SourceKind.local,
                            key: const ValueKey('add-video-local'),
                          ),
                          if (!windows) ...[
                            const SizedBox(width: AppSpacing.sm),
                            _quickSourceCard(
                              context,
                              SourceKind.jellyfin,
                              key: const ValueKey('add-video-quick-jellyfin'),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            _quickSourceCard(
                              context,
                              SourceKind.smb,
                              key: const ValueKey('add-video-quick-smb'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                if (widget.sources.pendingDiscoveredSources.isNotEmpty)
                  SettingsSection(
                    title: l.connectorSources,
                    children: [
                      for (final source
                          in widget.sources.pendingDiscoveredSources)
                        SettingsRow(
                          title: source.name,
                          description: source.connectorName,
                          leading: SourceKindIcon(source.kind!),
                          chevron: true,
                          onTap: _busy || !source.enabled
                              ? null
                              : () async {
                                  setState(() => _busy = true);
                                  final added = await setupConnectorSource(
                                    context,
                                    widget.sources,
                                    source,
                                    library: widget.library,
                                  );
                                  if (!context.mounted) return;
                                  if (added) {
                                    Navigator.pop(context, true);
                                  } else {
                                    setState(() => _busy = false);
                                  }
                                },
                        ),
                    ],
                  ),
                if (widget.library != null &&
                    widget.sources.visibleConfigs.any((c) => c.enabled))
                  SettingsSection(
                    title: l.homeSavedConnections,
                    footer: l.savedConnectionIndexOnlyHelp,
                    children: [
                      for (final config in widget.sources.visibleConfigs.where(
                        (c) => c.enabled,
                      ))
                        SettingsRow(
                          snapshotPage: 'scan-scope',
                          title: config.displayName,
                          leading: SourceKindIcon(config.kind),
                          control: Text(l.chooseFolder),
                          chevron: true,
                          onTap: _busy ? null : () => _existing(config.id),
                        ),
                    ],
                  ),
                for (final group in _SourceProtocolGroup.values)
                  SettingsSection(
                    key: ValueKey('source-category-${group.name}'),
                    title: group.title(l),
                    children: [
                      for (final kind in group.kinds)
                        SettingsRow(
                          key: ValueKey('add-video-${kind.name}'),
                          snapshotPage: 'add-source-${kind.name}',
                          title: kind.label,
                          leading: SourceKindIcon(kind),
                          chevron: true,
                          onTap: _busy ? null : () => _selectKind(kind),
                        ),
                    ],
                  ),
              ],
            ),
    );
  }
}

enum _SourceProtocolGroup {
  mediaServer([
    SourceKind.jellyfin,
    SourceKind.plex,
    SourceKind.emby,
    SourceKind.dlna,
  ]),
  network([SourceKind.smb, SourceKind.ftp, SourceKind.sftp, SourceKind.webdav]),
  cloud([
    SourceKind.googledrive,
    SourceKind.onedrive,
    SourceKind.dropbox,
    SourceKind.s3,
  ]);

  const _SourceProtocolGroup(this.kinds);

  final List<SourceKind> kinds;

  String title(AppLocalizations l) => switch (this) {
    mediaServer => l.sourceCategoryMediaServer,
    network => l.catLocationNetwork,
    cloud => l.sourceCategoryCloud,
  };
}
