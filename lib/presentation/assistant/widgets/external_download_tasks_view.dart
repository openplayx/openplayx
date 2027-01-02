import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/plugins/external/external_file_transfer.dart';
import '../../../assistant/plugins/external/external_video_capabilities.dart';
import '../../../capabilities/sources/source_manager.dart';
import '../../../core/format/byte_size.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/adaptive/app_page.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/components/forms/text_context_menu.dart';
import '../../shared/components/settings/settings_section.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_spacing.dart';
import '../state/ai_tool_labels.dart';

/// Full-page view of de-branded video download tasks.
class ExternalDownloadTasksPage extends StatelessWidget {
  const ExternalDownloadTasksPage({
    super.key,
    required this.transfers,
    this.sources,
    this.onPlayMedia,
    this.onAddToLibrary,
  });

  final ExternalFileTransfers transfers;
  final SourceManager? sources;
  final Future<void> Function(Map<String, dynamic> task)? onPlayMedia;
  final Future<void> Function(Map<String, dynamic> task)? onAddToLibrary;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      pageContext: const PageContextData(pageType: 'video_download_tasks'),
      title: Text(l.extDownloadTasksTitle),
      body: ExternalDownloadTasksView(
        transfers: transfers,
        sources: sources,
        onPlayMedia: onPlayMedia,
        onAddToLibrary: onAddToLibrary,
      ),
    );
  }
}

/// Live list of video download tasks backed by [ExternalFileTransfers].
class ExternalDownloadTasksView extends StatelessWidget {
  const ExternalDownloadTasksView({
    super.key,
    required this.transfers,
    this.sources,
    this.onPlayMedia,
    this.onAddToLibrary,
  });

  final ExternalFileTransfers transfers;
  final SourceManager? sources;
  final Future<void> Function(Map<String, dynamic> task)? onPlayMedia;
  final Future<void> Function(Map<String, dynamic> task)? onAddToLibrary;

  static bool _isRunningStatus(String? status) =>
      status == 'queued' || status == 'running' || status == 'cancelling';

  static bool _isRetryableStatus(String? status) =>
      status == 'failed' || status == 'interrupted' || status == 'cancelled';

  String _taskTitle(Map<String, dynamic> task, AppLocalizations l) {
    final raw = task['resource_name'] ?? task['name'] ?? task['task_id'];
    if (raw is String && raw.trim().isNotEmpty) return raw.trim();
    return l.extDownloadTasksTitle;
  }

  String? _byteSummary(Map<String, dynamic> task, AppLocalizations l) {
    final total = task['total_bytes'];
    final transferred = task['transferred_bytes'];
    if (total is num && total > 0) {
      final done = transferred is num ? transferred.toInt() : 0;
      return '${formatBytes(done, locale: l.localeName)} / ${formatBytes(total.toInt(), locale: l.localeName)}';
    }
    if (transferred is num && transferred > 0) {
      return formatBytes(transferred.toInt(), locale: l.localeName);
    }
    return null;
  }

  void _openDetail(BuildContext context, Map<String, dynamic> task) {
    final taskId = task['task_id'] as String?;
    unawaited(
      showShadDialog<void>(
        context: context,
        builder: (_) => ShadDialog(
          title: Text(_taskTitle(task, AppLocalizations.of(context))),
          child: ExternalTransferDetailSheet(
            task: task,
            transfers: taskId == null ? null : transfers,
            sources: sources,
            onPlayMedia: onPlayMedia,
            onAddToLibrary: onAddToLibrary,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    return StreamBuilder<String>(
      stream: transfers.changes,
      builder: (context, _) {
        final items = transfers.tasks();
        if (items.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Text(
                l.extDownloadTasksEmpty,
                style: theme.textTheme.muted,
                textAlign: TextAlign.center,
              ),
            ),
          );
        }
        return Material(
          type: MaterialType.transparency,
          child: SettingsListView(
            children: [
              SettingsSection(
                children: [
                  for (final task in items) _taskTile(context, task, l, theme),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _taskTile(
    BuildContext context,
    Map<String, dynamic> task,
    AppLocalizations l,
    ShadThemeData theme,
  ) {
    final id = task['task_id'] as String? ?? '';
    final status = task['status'] as String?;
    final progress = (task['progress'] as num?)?.toDouble();
    final bytes = _byteSummary(task, l);
    final transferStatus = ExternalTransferStatus.classify(task);
    final subtitleParts = <String>[
      if (status != null) AiToolLabels.progress(context, task),
      ?bytes,
      if (transferStatus.awaitingAccessiblePath) l.extTransferAwaitingPath,
    ];
    return InkWell(
      key: ValueKey('download-task-$id'),
      onTap: () => _openDetail(context, task),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _taskTitle(task, l),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.small.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                if (_isRunningStatus(status) && id.isNotEmpty)
                  ShadButton.outline(
                    key: ValueKey('download-task-cancel-$id'),
                    size: ShadButtonSize.sm,
                    height: 28,
                    onPressed: status == 'cancelling'
                        ? null
                        : () => transfers.cancel(id),
                    child: Text(l.cancel),
                  )
                else if (_isRetryableStatus(status) && id.isNotEmpty)
                  ShadButton.outline(
                    key: ValueKey('download-task-retry-$id'),
                    size: ShadButtonSize.sm,
                    height: 28,
                    onPressed: () {
                      unawaited(
                        transfers.retry(id).catchError((Object _) {
                          if (context.mounted) {
                            showAppToast(
                              context,
                              l.aiToolFailed,
                              kind: FeedbackKind.error,
                            );
                          }
                          return <String, dynamic>{};
                        }),
                      );
                    },
                    child: Text(l.retry),
                  ),
              ],
            ),
            if (subtitleParts.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                subtitleParts.join(' · '),
                style: theme.textTheme.muted.copyWith(fontSize: 12),
              ),
            ],
            if (_isRunningStatus(status) && progress != null) ...[
              const SizedBox(height: 6),
              ShadProgress(value: progress.clamp(0.0, 1.0)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Detail sheet/dialog for a single external video transfer task.
/// Clearly separates transfer completion (100% / completed) from actual
/// media playability (having an accessible local/source video path or stream).
class ExternalTransferDetailSheet extends StatelessWidget {
  const ExternalTransferDetailSheet({
    super.key,
    required this.task,
    this.transfers,
    this.sources,
    this.onPlayMedia,
    this.onAddToLibrary,
  });

  final Map<String, dynamic> task;
  final ExternalFileTransfers? transfers;
  final SourceManager? sources;
  final Future<void> Function(Map<String, dynamic> task)? onPlayMedia;
  final Future<void> Function(Map<String, dynamic> task)? onAddToLibrary;

  String? _targetSourceDisplayName(Map<String, dynamic> data) {
    final instanceId = data['target_instance_id'] as String?;
    if (instanceId == null || instanceId.isEmpty) return null;
    final config = sources?.configs
        .where((c) => c.id == instanceId)
        .firstOrNull;
    return config?.displayName;
  }

  @override
  Widget build(BuildContext context) {
    final taskId = task['task_id'] as String?;
    if (transfers == null || taskId == null) {
      return _content(context, task);
    }
    return StreamBuilder<String>(
      stream: transfers!.changes,
      builder: (context, _) =>
          _content(context, transfers!.task(taskId) ?? task),
    );
  }

  Widget _content(BuildContext context, Map<String, dynamic> data) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final status = data['status'] as String?;
    final transferStatus = ExternalTransferStatus.classify(data);
    final total = data['total_bytes'];
    final transferred = data['transferred_bytes'];
    final sourceName = _targetSourceDisplayName(data);
    final folder = data['folder'] as String?;
    final error = AiToolLabels.transferError(context, data);
    final id = data['task_id'] as String?;
    final running =
        status == 'queued' || status == 'running' || status == 'cancelling';
    final retryable =
        status == 'failed' || status == 'interrupted' || status == 'cancelled';

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (status != null)
            Text(
              AiToolLabels.progress(context, data),
              style: theme.textTheme.small,
            ),
          if (total is num && total > 0) ...[
            const SizedBox(height: 6),
            Text(
              '${formatBytes(transferred is num ? transferred.toInt() : 0, locale: l.localeName)} / ${formatBytes(total.toInt(), locale: l.localeName)}',
              style: theme.textTheme.muted,
            ),
          ],
          if (sourceName != null && sourceName.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              '${l.extTransferTargetSource}: $sourceName',
              style: theme.textTheme.muted,
            ),
          ],
          if (folder != null && folder.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              '${l.extTransferTargetFolder}: $folder',
              style: theme.textTheme.muted,
            ),
          ],
          if (error != null) ...[
            const SizedBox(height: 8),
            Text(
              error,
              style: theme.textTheme.small.copyWith(
                color: theme.colorScheme.destructive,
              ),
            ),
          ],
          if (transferStatus.awaitingAccessiblePath) ...[
            const SizedBox(height: 12),
            Container(
              key: const ValueKey('transfer-awaiting-path'),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.muted,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                l.extTransferAwaitingPath,
                style: theme.textTheme.small,
              ),
            ),
          ],
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (transferStatus.isPlayable && onPlayMedia != null)
                ShadButton(
                  key: const ValueKey('transfer-play-now'),
                  size: ShadButtonSize.sm,
                  leading: const Icon(AppIcons.play, size: 16),
                  onPressed: () => unawaited(onPlayMedia!(data)),
                  child: Text(l.extTransferPlayNow),
                ),
              if (transferStatus.isPlayable && onAddToLibrary != null)
                ShadButton.outline(
                  key: const ValueKey('transfer-add-to-library'),
                  size: ShadButtonSize.sm,
                  leading: const Icon(AppIcons.add, size: 16),
                  onPressed: () => unawaited(onAddToLibrary!(data)),
                  child: Text(l.extTransferAddToLibrary),
                ),
              if (running && transfers != null && id != null)
                ShadButton.outline(
                  key: const ValueKey('transfer-cancel'),
                  size: ShadButtonSize.sm,
                  onPressed: status == 'cancelling'
                      ? null
                      : () => transfers!.cancel(id),
                  child: Text(l.cancel),
                ),
              if (retryable && transfers != null && id != null)
                ShadButton.outline(
                  key: const ValueKey('transfer-retry'),
                  size: ShadButtonSize.sm,
                  onPressed: () => unawaited(transfers!.retry(id)),
                  child: Text(l.retry),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Opens [ExternalDownloadConfirmDialog] and, on successful submission,
/// navigates to [ExternalDownloadTasksPage] when [transfers] is provided.
Future<bool?> showExternalDownloadConfirmDialog(
  BuildContext context, {
  required Map<String, dynamic> item,
  required ExternalVideoCapabilities capabilities,
  required Future<void> Function(String targetSourceId, String folder) onSubmit,
  ExternalFileTransfers? transfers,
  SourceManager? sources,
  Future<void> Function(Map<String, dynamic> task)? onPlayMedia,
  Future<void> Function(Map<String, dynamic> task)? onAddToLibrary,
  String initialFolder = 'OpenPlayX/Downloads',
}) async {
  final submitted = await showShadDialog<bool>(
    context: context,
    builder: (_) => ExternalDownloadConfirmDialog(
      item: item,
      capabilities: capabilities,
      onSubmit: onSubmit,
      initialFolder: initialFolder,
    ),
  );
  if (submitted == true && context.mounted && transfers != null) {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'ExternalDownloadTasksPage'),
        builder: (_) => ExternalDownloadTasksPage(
          transfers: transfers,
          sources: sources ?? transfers.sources,
          onPlayMedia: onPlayMedia,
          onAddToLibrary: onAddToLibrary,
        ),
      ),
    );
  }
  return submitted;
}

/// Confirmation dialog for creating a de-branded external video download task.
class ExternalDownloadConfirmDialog extends StatefulWidget {
  const ExternalDownloadConfirmDialog({
    super.key,
    required this.item,
    required this.capabilities,
    required this.onSubmit,
    this.initialFolder = 'OpenPlayX/Downloads',
  });

  final Map<String, dynamic> item;
  final ExternalVideoCapabilities capabilities;
  final Future<void> Function(String targetSourceId, String folder) onSubmit;
  final String initialFolder;

  @override
  State<ExternalDownloadConfirmDialog> createState() =>
      _ExternalDownloadConfirmDialogState();
}

class _ExternalDownloadConfirmDialogState
    extends State<ExternalDownloadConfirmDialog> {
  static const _defaultFolder = 'OpenPlayX/Downloads';

  late final TextEditingController _folder = TextEditingController(
    text: widget.initialFolder.trim().isEmpty
        ? _defaultFolder
        : widget.initialFolder.trim(),
  );
  String? _selectedSourceId;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final sources = widget.capabilities.writableSources;
    if (sources.isNotEmpty) {
      _selectedSourceId = sources.first.id;
    }
  }

  @override
  void dispose() {
    _folder.dispose();
    super.dispose();
  }

  String _videoTitle(AppLocalizations l) {
    for (final key in const ['title', 'name', 'resource_name']) {
      final value = widget.item[key];
      if (value is String && value.trim().isNotEmpty) return value.trim();
    }
    return l.media;
  }

  String? _locatorSummary() {
    for (final key in const [
      'magnet',
      'magnet_url',
      'download_url',
      'torrent_url',
      'file_url',
      'url',
      'link',
      'uri',
      'info_hash',
      'hash',
      'download_id',
      'job_id',
    ]) {
      final value = widget.item[key];
      if (value is String && value.trim().isNotEmpty) {
        final trimmed = value.trim();
        return trimmed.length > 80 ? '${trimmed.substring(0, 80)}…' : trimmed;
      }
    }
    return null;
  }

  String _effectiveFolder() {
    final trimmed = _folder.text.trim();
    return trimmed.isEmpty ? _defaultFolder : trimmed;
  }

  Future<void> _submit() async {
    final sourceId = _selectedSourceId;
    if (_submitting || sourceId == null) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      await widget.onSubmit(sourceId, _effectiveFolder());
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = AppLocalizations.of(context).extDownloadCreateFailed;
        });
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final writableSources = widget.capabilities.writableSources;
    final canSubmit =
        widget.capabilities.canCreateDownloadForResult(widget.item) &&
        writableSources.isNotEmpty;

    if (writableSources.isNotEmpty &&
        !writableSources.any((s) => s.id == _selectedSourceId)) {
      _selectedSourceId = writableSources.first.id;
    }

    final selectedSource = writableSources
        .where((s) => s.id == _selectedSourceId)
        .firstOrNull;
    final title = _videoTitle(l);
    final locator = _locatorSummary();
    final folder = _effectiveFolder();
    final summaryParts = <String>[
      title,
      if (selectedSource != null) selectedSource.displayName,
      folder,
    ];

    return ShadDialog(
      title: Text(l.extDownloadConfirmTitle),
      actions: [
        ShadButton.ghost(
          key: const ValueKey('ext-download-confirm-cancel'),
          enabled: !_submitting,
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l.cancel),
        ),
        if (canSubmit)
          ShadButton(
            key: const ValueKey('ext-download-confirm-submit'),
            enabled: !_submitting && _selectedSourceId != null,
            onPressed: _submit,
            child: Text(_error != null ? l.retry : l.extDownloadSubmit),
          ),
      ],
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l.extDownloadTargetVideo,
                style: theme.textTheme.muted.copyWith(fontSize: 12),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: theme.textTheme.small.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (locator != null) ...[
                const SizedBox(height: 2),
                Text(
                  locator,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.muted.copyWith(fontSize: 12),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              Text(
                l.extTransferTargetSource,
                style: theme.textTheme.muted.copyWith(fontSize: 12),
              ),
              const SizedBox(height: 6),
              if (writableSources.isEmpty)
                Text(l.statusUnavailable, style: theme.textTheme.muted)
              else
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final source in writableSources)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Material(
                          type: MaterialType.transparency,
                          child: InkWell(
                            key: ValueKey('ext-download-source-${source.id}'),
                            borderRadius: BorderRadius.circular(8),
                            onTap: _submitting
                                ? null
                                : () => setState(
                                    () => _selectedSourceId = source.id,
                                  ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: _selectedSourceId == source.id
                                      ? colors.primary
                                      : colors.border,
                                ),
                                color: _selectedSourceId == source.id
                                    ? colors.muted.withValues(alpha: 0.6)
                                    : Colors.transparent,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      source.displayName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.small,
                                    ),
                                  ),
                                  if (_selectedSourceId == source.id)
                                    Icon(
                                      AppIcons.check,
                                      size: 16,
                                      color: colors.primary,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l.extTransferTargetFolder,
                style: theme.textTheme.muted.copyWith(fontSize: 12),
              ),
              const SizedBox(height: 6),
              ShadInput(
                contextMenuBuilder: buildTextContextMenu,
                key: const ValueKey('ext-download-folder-input'),
                controller: _folder,
                enabled: !_submitting,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l.extDownloadSummary,
                style: theme.textTheme.muted.copyWith(fontSize: 12),
              ),
              const SizedBox(height: 4),
              Container(
                key: const ValueKey('ext-download-confirm-summary'),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colors.muted.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  summaryParts.join(' · '),
                  style: theme.textTheme.small,
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.md),
                Text(
                  _error!,
                  key: const ValueKey('ext-download-confirm-error'),
                  style: theme.textTheme.small.copyWith(
                    color: colors.destructive,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
