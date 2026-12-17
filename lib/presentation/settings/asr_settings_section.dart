import 'dart:async';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../capabilities/speech/asr_backend_config.dart';
import '../../capabilities/speech/asr_model_store.dart';
import '../assistant/plugins/plugin_management_page.dart'
    show PluginOriginBadge, StatusBadge;
import '../shared/foundations/tokens/app_spacing.dart';
import 'asr_http_service_settings_page.dart';
import '../shared/components/settings/settings_section.dart';

/// Settings → Subtitles → Speech recognition: the on-device model and
/// the user's HTTP recognition services. Downloads happen only from an
/// explicit action here; tokens live in secure storage.
class AsrSettingsSection extends StatefulWidget {
  const AsrSettingsSection({super.key, required this.registry});
  final AsrBackendRegistry registry;

  @override
  State<AsrSettingsSection> createState() => _AsrSettingsSectionState();
}

class _AsrSettingsSectionState extends State<AsrSettingsSection> {
  AppLocalizations get l => AppLocalizations.of(context);
  AsrBackendRegistry get registry => widget.registry;
  AsrModelStore get models => registry.models;
  Set<String> _installed = const {};
  bool _showLocalModels = false;
  final _progress = <String, int>{};
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_reload());
  }

  Future<void> _reload() async {
    final installed = await models.installed();
    if (mounted) setState(() => _installed = installed);
  }

  static String _mb(int bytes) => '${(bytes / 1024 / 1024).round()} MB';

  Future<void> _download(AsrModelSpec spec) async {
    final d = models.download(spec.id);
    setState(() {
      _progress[spec.id] = 0;
      _error = null;
    });
    final sub = d.progress.listen((n) {
      if (mounted) setState(() => _progress[spec.id] = n);
    });
    try {
      await d.done;
    } on AsrModelCancelled {
      // user action
    } catch (_) {
      if (mounted) setState(() => _error = l.asrModelDownloadFailed);
    } finally {
      await sub.cancel();
      if (mounted) setState(() => _progress.remove(spec.id));
      await _reload();
    }
  }

  Future<void> _import() async {
    final file = await openFile();
    if (file == null) return;
    try {
      await models.import(File(file.path));
    } on FormatException {
      if (mounted) setState(() => _error = l.asrModelImportRejected);
    }
    await _reload();
  }

  Future<void> _remove(AsrModelSpec spec) async {
    await models.remove(spec.id);
    await _reload();
  }

  void _select(AsrModelSpec spec) {
    final c = registry.get('embedded')!;
    registry.save(c.copyWith(modelId: spec.id));
    registry.selectDefault(c.id);
    setState(() {});
  }

  Future<void> _editHttp([AsrBackendConfig? existing]) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        settings: const RouteSettings(name: 'AsrHttpServiceSettingsPage'),
        builder: (_) =>
            AsrHttpServiceSettingsPage(registry: registry, existing: existing),
      ),
    );
    if (!mounted) return;
    setState(() {});
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    final embedded = registry.get('embedded')!;
    final services = registry.list().where((c) => c.kind == 'http').toList();
    final theme = ShadTheme.of(context);
    final selected = registry.get(registry.defaultBackendId)!;
    final localReady = _installed.isNotEmpty;
    final httpReady = services.isNotEmpty;
    Widget option({
      required String id,
      required String title,
      required String description,
      required String statusLabel,
      required bool statusReady,
      required VoidCallback choose,
      PluginOriginBadge? originBadge,
    }) => SettingsRow(
      key: ValueKey('asr-mode-$id'),
      title: title,
      titlePrefix: originBadge,
      description: description,
      control: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.end,
        children: [
          StatusBadge(
            key: ValueKey('asr-mode-status-$id'),
            label: statusLabel,
            positive: statusReady,
          ),
          Icon(
            selected.kind == id
                ? Icons.radio_button_checked
                : Icons.radio_button_unchecked,
          ),
        ],
      ),
      onTap: choose,
    );
    return Column(
      children: [
        SettingsSection(
          title: l.asrSectionBackend,
          children: [
            option(
              id: 'platform',
              originBadge: const PluginOriginBadge.preset(),
              title: l.asrPlatform,
              description: l.asrPlatformHint,
              statusLabel: l.asrModeReady,
              statusReady: true,
              choose: () {
                registry.selectDefault('platform');
                setState(() => _showLocalModels = false);
              },
            ),
            option(
              id: 'embedded',
              originBadge: const PluginOriginBadge.local(),
              title: l.asrLocal,
              description: l.asrLocalHint,
              statusLabel: localReady ? l.asrModeReady : l.asrModeNeedDownload,
              statusReady: localReady,
              choose: () {
                if (!localReady) {
                  // Only expand the model download list; do not switch the
                  // active backend until a local model is installed.
                  setState(() => _showLocalModels = true);
                  return;
                }
                if (!_installed.contains(embedded.modelId)) {
                  registry.save(embedded.copyWith(modelId: _installed.first));
                }
                registry.selectDefault('embedded');
                setState(() => _showLocalModels = true);
              },
            ),
            option(
              id: 'http',
              title: l.asrCustom,
              description: l.asrCustomHint,
              statusLabel: httpReady ? l.asrModeReady : l.asrModeNeedConfig,
              statusReady: httpReady,
              choose: () {
                if (!httpReady) {
                  unawaited(_editHttp());
                } else {
                  registry.selectDefault(services.first.id);
                  setState(() => _showLocalModels = false);
                }
              },
            ),
          ],
        ),
        if (selected.kind == 'embedded' || _showLocalModels)
          SettingsSection(
            key: const ValueKey('asr-models'),
            title: l.asrSettingsTitle,
            footer: _error ?? l.asrModelFooter,
            children: [
              for (final spec in asrModelCatalog)
                SettingsRow(
                  key: ValueKey('asr-model-${spec.id}'),
                  title: '${spec.label} · ${_mb(spec.bytes)}',
                  description: _progress.containsKey(spec.id)
                      ? l.asrModelDownloading(
                          _mb(_progress[spec.id]!),
                          _mb(spec.bytes),
                        )
                      : _installed.contains(spec.id)
                      ? (embedded.modelId == spec.id
                            ? l.asrModelInUse
                            : l.asrModelInstalled)
                      : l.asrModelNotInstalled,
                  control: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_progress.containsKey(spec.id))
                        ShadButton.ghost(
                          size: ShadButtonSize.sm,
                          onPressed: () =>
                              models.activeDownload(spec.id)?.cancel(),
                          child: Text(l.cancel),
                        )
                      else if (!_installed.contains(spec.id))
                        ShadButton.outline(
                          size: ShadButtonSize.sm,
                          onPressed: () => _download(spec),
                          child: Text(l.asrModelDownload),
                        )
                      else ...[
                        if (embedded.modelId != spec.id)
                          ShadButton.outline(
                            size: ShadButtonSize.sm,
                            onPressed: () => _select(spec),
                            child: Text(l.asrModelUse),
                          ),
                        ShadButton.ghost(
                          size: ShadButtonSize.sm,
                          foregroundColor: theme.colorScheme.destructive,
                          onPressed: () => _remove(spec),
                          child: Text(l.asrModelRemove),
                        ),
                      ],
                    ],
                  ),
                ),
              // tvOS has no file picker.
              if (Platform.operatingSystem != 'tvos')
                SettingsRow(
                  title: l.asrModelImport,
                  chevron: true,
                  onTap: _import,
                ),
            ],
          ),
        SettingsSection(
          key: const ValueKey('asr-services'),
          title: l.asrCustom,
          children: [
            for (final c in services)
              SettingsRow(
                title: c.name,
                description:
                    '${c.host} · ${c.modelId}${selected.id == c.id ? ' · ${l.asrModelInUse}' : ''}',
                chevron: true,
                snapshotPage: 'asr-edit-service',
                onTap: () => _editHttp(c),
              ),
            SettingsRow(
              key: const ValueKey('asr-add-service'),
              snapshotPage: 'asr-add-service',
              title: l.asrAddService,
              chevron: true,
              onTap: _editHttp,
            ),
          ],
        ),
      ],
    );
  }
}
