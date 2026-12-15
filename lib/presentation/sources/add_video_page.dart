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
import '../shared/foundations/icons/app_icons.dart';
import 'connector_source_setup.dart';
import 'scan_scope_page.dart';
import 'source_instance_form.dart';
import 'widgets/source_kind_icon.dart';

/// The one add entry, shared by Home and Sources: Connector sources, scopes
/// of saved connections, and new connections.
///
/// Without a [library] (no media library yet) it only adds connections.
class AddVideoPage extends StatefulWidget {
  const AddVideoPage({super.key, required this.sources, this.library});
  final SourceManager sources;
  final LibraryService? library;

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
      if (existing || (config.kind != SourceKind.local && !config.kind.oauth)) {
        scope = await Navigator.of(context).push<SourceEntry>(
          MaterialPageRoute(
            settings: const RouteSettings(name: 'ScanScopePage'),
            builder: (_) => ScanScopePage(
              sources: widget.sources,
              source: id,
              forHome: true,
              requireFolder: _needsFolder(config),
            ),
          ),
        );
        if (scope == null || !mounted) return false;
      }
      final binding = await library.addToHomeAsync(
        id,
        root: scope?.ref.id,
        name: scope == null || scope.ref.id.isEmpty
            ? config.displayName
            : scope.name,
        entry: scope,
      );
      library.startScan(binding, widget.sources);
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

  Future<void> _chooseCategory(_SourceCategory category) async {
    final added = category.kinds.length == 1
        ? await _add(category.kinds.single)
        : await Navigator.of(context).push<bool>(
            MaterialPageRoute(
              settings: const RouteSettings(name: 'SourceProviderPage'),
              builder: (context) => AppPage(
                title: Text(category.title(AppLocalizations.of(context))),
                pageContext: const PageContextData(pageType: 'source_provider'),
                body: SettingsListView(
                  children: [
                    SettingsSection(
                      children: [
                        for (final kind in category.kinds)
                          SettingsRow(
                            key: ValueKey('add-video-${kind.name}'),
                            snapshotPage: 'add-source-${kind.name}',
                            title: kind.label,
                            leading: SourceKindIcon(kind),
                            chevron: true,
                            onTap: () async {
                              if (await _add(kind) && context.mounted) {
                                Navigator.pop(context, true);
                              }
                            },
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
    if (added == true && mounted) Navigator.pop(context, true);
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

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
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
                  footer: widget.library == null ? null : l.sourcePickerHelp,
                  children: [
                    for (final category in _SourceCategory.values)
                      SettingsRow(
                        key: ValueKey('source-category-${category.name}'),
                        snapshotPage: category == _SourceCategory.local
                            ? 'add-source-local'
                            : 'source-providers-${category.name}',
                        title: category.title(l),
                        description: category == _SourceCategory.local
                            ? l.localFolder
                            : category.kinds
                                  .map((kind) => kind.label)
                                  .join(' · '),
                        icon: category.icon,
                        chevron: true,
                        onTap: _busy ? null : () => _chooseCategory(category),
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
                    children: [
                      for (final config in widget.sources.visibleConfigs.where(
                        (c) => c.enabled,
                      ))
                        SettingsRow(
                          snapshotPage: 'scan-scope',
                          title: config.displayName,
                          leading: SourceKindIcon(config.kind),
                          chevron: true,
                          onTap: _busy ? null : () => _existing(config.id),
                        ),
                    ],
                  ),
              ],
            ),
    );
  }
}

enum _SourceCategory {
  mediaServer(AppIcons.server, [
    SourceKind.jellyfin,
    SourceKind.plex,
    SourceKind.emby,
    SourceKind.dlna,
  ]),
  network(LucideIcons.network, [
    SourceKind.smb,
    SourceKind.ftp,
    SourceKind.sftp,
    SourceKind.webdav,
  ]),
  cloud(LucideIcons.cloud, [
    SourceKind.googledrive,
    SourceKind.onedrive,
    SourceKind.dropbox,
    SourceKind.s3,
  ]),
  local(AppIcons.folder, [SourceKind.local]);

  const _SourceCategory(this.icon, this.kinds);

  final IconData icon;
  final List<SourceKind> kinds;

  String title(AppLocalizations l) => switch (this) {
    mediaServer => l.sourceCategoryMediaServer,
    network => l.catLocationNetwork,
    cloud => l.sourceCategoryCloud,
    local => l.sourceCategoryLocal,
  };
}
