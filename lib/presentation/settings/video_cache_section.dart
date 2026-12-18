import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../core/format/byte_size.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/components/feedback/app_feedback.dart';

class VideoCacheSection extends StatefulWidget {
  const VideoCacheSection({super.key, required this.sources});
  final SourceManager sources;
  @override
  State<VideoCacheSection> createState() => _VideoCacheSectionState();
}

class _VideoCacheSectionState extends State<VideoCacheSection> {
  StreamSubscription<void>? _changes;
  Timer? _timer;
  Timer? _debounce;
  int? _bytes;
  int _quota = 512;
  bool _busy = false, _failed = false, _refreshing = false;
  bool _available = true;
  String? _message;
  String? _messageDetail;

  @override
  void initState() {
    super.initState();
    _quota = widget.sources.videoCacheQuotaMb;
    unawaited(_refresh());
    _changes = widget.sources.videoCachePool.changes.listen((_) {
      _debounce ??= Timer(const Duration(milliseconds: 400), () {
        _debounce = null;
        unawaited(_refresh());
      });
    });
    // Other Flutter engines use another SQLite connection to the same pool.
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => _refresh());
  }

  Future<void> _refresh() async {
    if (!mounted || _busy || _refreshing) return;
    _refreshing = true;
    try {
      await widget.sources.load();
      final stats = await widget.sources.videoCachePool.stats();
      if (mounted)
        setState(() {
          _bytes = stats.bytes;
          _available = true;
          _quota = widget.sources.videoCacheQuotaMb;
        });
    } catch (_) {
      if (mounted)
        setState(() {
          _bytes = null;
          _available = false;
        });
    } finally {
      _refreshing = false;
    }
  }

  Future<void> _quotaChanged(int value) async {
    final l = AppLocalizations.of(context), old = _quota;
    setState(() {
      _quota = value;
      _busy = true;
      _message = null;
      _messageDetail = null;
    });
    try {
      await widget.sources.setVideoCacheQuotaMb(value);
    } catch (_) {
      if (mounted)
        setState(() {
          _quota = old;
          _failed = true;
          _message = l.preferenceSaveFailed;
        });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    await _refresh();
  }

  Future<void> _clear() async {
    final l = AppLocalizations.of(context);
    final beforeBytes = _bytes ?? 0;
    final confirmed = await showSettingsConfirm(
      context,
      title: l.videoCacheClearTitle,
      message: l.videoCacheClearDescription,
      confirmLabel: l.videoCacheClear,
      cancelLabel: l.cancel,
      destructive: true,
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _busy = true;
      _message = null;
      _messageDetail = null;
      _failed = false;
    });
    try {
      await widget.sources.clearVideoCache();
      final stats = await widget.sources.videoCachePool.stats();
      final afterBytes = stats.bytes;
      final freed = (beforeBytes - afterBytes).clamp(0, beforeBytes);
      if (mounted) {
        setState(() {
          _bytes = afterBytes;
          _available = true;
          _message = l.videoCacheCleared;
          _messageDetail = l.videoCacheClearedDetail(
            formatBytes(freed, locale: l.localeName),
            formatBytes(afterBytes, locale: l.localeName),
          );
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _failed = true;
          _message = l.videoCacheClearFailed;
          _messageDetail = null;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    await _refresh();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _debounce?.cancel();
    unawaited(_changes?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SettingsSection(
      title: l.videoCacheTitle,
      footer: l.videoCacheDescription,
      children: [
        SettingsRow(
          title: l.videoCacheUsed,
          control: Text(
            _bytes == null
                ? (_available ? l.scrapeLoading : l.videoCacheUnavailable)
                : formatBytes(_bytes!, locale: l.localeName),
            key: const ValueKey('video-cache-used'),
          ),
        ),
        SettingsChoiceRow<int>(
          key: const ValueKey('video-cache-limit'),
          title: l.videoCacheSize,
          description: l.videoCacheLimitDescription,
          value: _quota,
          enabled: !_busy,
          options: {
            for (final mb in SourceManager.videoCacheQuotaChoicesMb)
              mb: mb == 0
                  ? l.videoCacheDisabled
                  : formatBytes(
                      mb * 1024 * 1024,
                      locale: l.localeName,
                      fractionDigits: 0,
                    ),
          },
          onChanged: _quotaChanged,
        ),
        SettingsRow(
          key: const ValueKey('video-cache-clear'),
          title: l.videoCacheClear,
          description: _bytes == 0 ? l.videoCacheEmptyHint : null,
          destructive: (_bytes ?? 0) > 0,
          onTap: _busy || (_bytes ?? 0) <= 0 ? null : _clear,
        ),
        if (_busy) const ShadProgress(),
        if (_message != null)
          AppAlert.result(
            title: _message!,
            description: _messageDetail,
            failed: _failed,
          ),
      ],
    );
  }
}
