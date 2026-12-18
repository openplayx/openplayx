import 'dart:async';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../core/format/byte_size.dart';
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
/// explicit action here.
class AsrSettingsSection extends StatefulWidget {
  const AsrSettingsSection({super.key, required this.registry})
    : _view = _AsrSettingsView.all;

  const AsrSettingsSection.models({super.key, required this.registry})
    : _view = _AsrSettingsView.models;

  const AsrSettingsSection.services({super.key, required this.registry})
    : _view = _AsrSettingsView.services;

  final _AsrSettingsView _view;
  final AsrBackendRegistry registry;

  @override
  State<AsrSettingsSection> createState() => _AsrSettingsSectionState();
}

enum _AsrSettingsView { all, models, services }

class _AsrSettingsSectionState extends State<AsrSettingsSection> {
  AppLocalizations get l => AppLocalizations.of(context);
  AsrBackendRegistry get registry => widget.registry;
  AsrModelStore get models => registry.models;
  Set<String> _installed = const {};
  bool _showLocalModels = false;
  final _progress = <String, int>{};
  final _failedDownloads = <String>{};
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget._view != _AsrSettingsView.services) {
      unawaited(_reload());
      for (final spec in asrModelCatalog) {
        if (models.activeDownload(spec.id) case final download?) {
          unawaited(_observeDownload(download));
        }
      }
    }
  }

  Future<void> _reload() async {
    final installed = await models.installed();
    if (mounted) setState(() => _installed = installed);
  }

  static String _mb(int bytes, AppLocalizations l) => formatBytes(
    bytes,
    locale: l.localeName,
    fractionDigits: 0,
    unit: ByteUnit.megabytes,
  );

  Future<void> _download(AsrModelSpec spec) =>
      _observeDownload(models.download(spec.id));

  Future<void> _observeDownload(AsrModelDownload d) async {
    final id = d.spec.id;
    if (_progress.containsKey(id)) return;
    setState(() {
      _progress[id] = d.bytesReceived;
      _failedDownloads.remove(id);
      _error = null;
    });
    final sub = d.progress.listen((n) {
      if (mounted) setState(() => _progress[id] = n);
    });
    try {
      await d.done;
    } on AsrModelCancelled {
      // user action
    } catch (_) {
      if (mounted) setState(() => _failedDownloads.add(id));
    } finally {
      await sub.cancel();
      if (mounted) setState(() => _progress.remove(id));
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
    registry.saveAsDefault(c.copyWith(modelId: spec.id));
    setState(() {});
  }

  Future<void> _editHttp([AsrBackendConfig? existing]) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        settings: const RouteSettings(name: 'AsrHttpServiceSettingsPage'),
        builder: (_) => AsrHttpServiceSettingsPage(
          registry: registry,
          existing: existing,
          verifyBeforeSave: widget._view == _AsrSettingsView.services,
        ),
      ),
    );
    if (!mounted) return;
    setState(() {});
    if (widget._view != _AsrSettingsView.services) await _reload();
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
    SettingsRow modelRow(AsrModelSpec spec) {
      final ready = _installed.contains(spec.id);
      final downloading = _progress[spec.id];
      final failed = _failedDownloads.contains(spec.id);
      final active =
          ready && selected.kind == 'embedded' && embedded.modelId == spec.id;
      final details = switch (spec.id) {
        final id when id.startsWith('whisper-tiny-') => l.pluginWhisperTiny,
        final id when id.startsWith('whisper-small-') => l.pluginWhisperSmall,
        _ => l.pluginWhisperBase,
      };
      return SettingsRow(
        key: ValueKey('asr-model-${spec.id}'),
        title: spec.label,
        accent: active,
        description: [
          if (active)
            l.pluginCurrentSelection
          else if (ready)
            l.asrModelInstalled,
          if (downloading != null)
            l.asrModelDownloading(_mb(downloading, l), _mb(spec.bytes, l))
          else if (failed)
            l.asrModelDownloadFailed
          else ...[
            if (!ready && spec.id == AsrBackendRegistry.recommendedLocalModelId)
              l.pluginWhisperRecommended,
            _mb(spec.bytes, l),
            details,
          ],
        ].join(' · '),
        stacked: true,
        control: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (downloading != null)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: LinearProgressIndicator(
                  value: (downloading / spec.bytes).clamp(0.0, 1.0),
                ),
              ),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                if (downloading != null)
                  ShadButton.ghost(
                    size: ShadButtonSize.sm,
                    onPressed: () => models.activeDownload(spec.id)?.cancel(),
                    child: Text(l.cancel),
                  )
                else if (!ready)
                  ShadButton.outline(
                    size: ShadButtonSize.sm,
                    onPressed: () => _download(spec),
                    child: Text(failed ? l.retry : l.asrModelDownload),
                  )
                else ...[
                  if (!active)
                    ShadButton.outline(
                      size: ShadButtonSize.sm,
                      onPressed: () => _select(spec),
                      child: Text(l.pluginSetAsDefault),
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
          ],
        ),
      );
    }

    return Column(
      children: [
        if (widget._view == _AsrSettingsView.all)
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
                statusLabel: localReady
                    ? l.asrModeReady
                    : l.asrModeNeedDownload,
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
        if (widget._view == _AsrSettingsView.models ||
            (widget._view == _AsrSettingsView.all &&
                (selected.kind == 'embedded' || _showLocalModels)))
          Column(
            key: const ValueKey('asr-models'),
            children: [
              if (_installed.isNotEmpty)
                SettingsSection.cards(
                  title: l.asrModelInstalled,
                  children: [
                    for (final spec in asrModelCatalog)
                      if (_installed.contains(spec.id)) modelRow(spec),
                  ],
                ),
              if (_installed.length < asrModelCatalog.length)
                SettingsSection.cards(
                  title: l.pluginWhisperAvailable,
                  children: [
                    for (final spec in asrModelCatalog)
                      if (!_installed.contains(spec.id)) modelRow(spec),
                  ],
                ),
              if (Platform.operatingSystem != 'tvos')
                SettingsSection.cards(
                  footer: _error ?? l.asrModelFooter,
                  children: [
                    SettingsRow(
                      title: l.asrModelImport,
                      chevron: true,
                      onTap: _import,
                    ),
                  ],
                ),
            ],
          ),
        if (widget._view != _AsrSettingsView.models)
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
                  control:
                      widget._view == _AsrSettingsView.services &&
                          selected.id != c.id
                      ? ShadButton.outline(
                          size: ShadButtonSize.sm,
                          onPressed: () {
                            registry.selectDefault(c.id);
                            setState(() {});
                          },
                          child: Text(l.asrModelUse),
                        )
                      : null,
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
