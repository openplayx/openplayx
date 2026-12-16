import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../capabilities/library/file_source.dart';
import '../../../capabilities/library/library_service.dart';
import '../../../capabilities/sources/source_manager.dart';
import '../../../data/library/scan_status.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_semantic_colors.dart';
import '../../shared/foundations/tokens/app_spacing.dart';

/// Shows an in-flow progress dialog right after a folder is added to the
/// library, displaying live scan progress, found media count, completion or
/// failure feedback, and a direct entry to start browsing.
Future<void> showScanProgressDialog(
  BuildContext context, {
  required LibraryService library,
  required SourceManager sources,
  required String bindingId,
  required String title,
}) async {
  await showShadDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (_) => _ScanProgressDialog(
      library: library,
      sources: sources,
      bindingId: bindingId,
      title: title,
    ),
  );
}

class _ScanProgressDialog extends StatefulWidget {
  const _ScanProgressDialog({
    required this.library,
    required this.sources,
    required this.bindingId,
    required this.title,
  });

  final LibraryService library;
  final SourceManager sources;
  final String bindingId;
  final String title;

  @override
  State<_ScanProgressDialog> createState() => _ScanProgressDialogState();
}

class _ScanProgressDialogState extends State<_ScanProgressDialog> {
  StreamSubscription<void>? _changes;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _changes = widget.library.changes.listen((_) {
      if (mounted) setState(() {});
    });
    _poll = Timer.periodic(const Duration(milliseconds: 300), (_) {
      if (!mounted) return;
      final binding = _binding;
      if (binding == null ||
          binding.status == ScanStatus.done ||
          binding.status == ScanStatus.failed) {
        _poll?.cancel();
        _poll = null;
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    unawaited(_changes?.cancel());
    super.dispose();
  }

  FileSource? get _binding => widget.library
      .fileSourceList()
      .where((f) => f.id == widget.bindingId)
      .firstOrNull;

  void _retry() {
    widget.library.startScan(widget.bindingId, widget.sources);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final semantic = AppSemanticColors.of(context);
    final binding = _binding;
    final status = binding?.status ?? ScanStatus.scanning;
    final isDone = status == ScanStatus.done;
    final isFailed = status == ScanStatus.failed;
    final isScanning = !isDone && !isFailed;
    final found = isScanning
        ? widget.library.scannedMediaCount(widget.bindingId)
        : widget.library.fileSourceMediaCount(widget.bindingId);
    final canBrowse = found > 0 || isDone;

    final titleText = isDone
        ? l.scanProgressDoneTitle
        : isFailed
        ? l.scanProgressFailedTitle
        : l.scanProgressTitle;

    return ShadDialog(
      key: const ValueKey('scan-progress-dialog'),
      title: Row(
        children: [
          Icon(
            isDone
                ? AppIcons.success
                : isFailed
                ? AppIcons.error
                : AppIcons.refresh,
            size: 20,
            color: isDone
                ? semantic.success
                : isFailed
                ? theme.colorScheme.destructive
                : theme.colorScheme.primary,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(titleText)),
        ],
      ),
      description: Text(widget.title),
      actions: [
        if (isScanning)
          ShadButton.outline(
            key: const ValueKey('scan-progress-background'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.scanProgressContinueInBackground),
          ),
        if (isFailed)
          ShadButton.outline(
            key: const ValueKey('scan-progress-retry'),
            onPressed: _retry,
            child: Text(l.retry),
          ),
        if (canBrowse || isFailed)
          ShadButton(
            key: const ValueKey('scan-progress-browse'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              canBrowse ? l.scanProgressStartBrowsing : l.close,
            ),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isScanning) ...[
              LinearProgressIndicator(
                minHeight: 3,
                borderRadius: BorderRadius.circular(2),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            Text(
              l.scanFoundMedia(found),
              key: const ValueKey('scan-progress-count'),
              style: theme.textTheme.small.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            if (isScanning)
              Text(l.scanProgressScanningHint, style: theme.textTheme.muted)
            else if (isDone && found == 0)
              Text(l.scanProgressDoneEmptyHint, style: theme.textTheme.muted)
            else if (isFailed)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: AppAlert.error(
                  title:
                      ScanStatus.error(binding?.error) ?? l.scanFailedRetained,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
