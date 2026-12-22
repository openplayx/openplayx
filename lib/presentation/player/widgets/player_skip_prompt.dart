import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:openplayx_playback/playback.dart';

import '../../../capabilities/media_processing/media_processing_service.dart';
import '../../../capabilities/media_processing/season_skip_service.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Suggested intervals only: seeking always follows a user's button press.
class PlayerSkipPrompt extends StatefulWidget {
  const PlayerSkipPrompt({
    super.key,
    required this.backend,
    required this.ref,
    required this.enabled,
    required this.seek,
    this.store,
    this.focusNode,
    this.onFocusLost,
  });
  final PlayerBackend backend;
  final ResourceRef? ref;
  final bool enabled;
  final Future<void> Function(Duration) seek;
  final SkipSegmentStore? store;

  /// Of the button that skips. The prompt never requests it.
  final FocusNode? focusNode;

  /// The prompt went away while one of its buttons had the focus.
  final VoidCallback? onFocusLost;
  @override
  State<PlayerSkipPrompt> createState() => _PlayerSkipPromptState();
}

class _PlayerSkipPromptState extends State<PlayerSkipPrompt> {
  List<SkipSegment> _segments = [];
  StreamSubscription<ResourceRef>? _subscription;
  int _generation = 0;
  String? _dismissed;
  bool _focused = false;
  SkipSegmentStore? get _service {
    if (widget.store != null) return widget.store;
    final media = MediaProcessingService.current;
    return media == null ? null : SeasonSkipService.of(media);
  }

  @override
  void initState() {
    super.initState();
    _listen();
  }

  @override
  void didUpdateWidget(covariant PlayerSkipPrompt oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.ref?.instanceId != widget.ref?.instanceId ||
        oldWidget.ref?.id != widget.ref?.id) {
      _listen();
    }
  }

  void _listen() {
    unawaited(_subscription?.cancel());
    _segments = [];
    _dismissed = null;
    final ref = widget.ref;
    _subscription = _service?.changes.listen((changed) {
      if (changed.instanceId == ref?.instanceId && changed.id == ref?.id) {
        unawaited(_load());
      }
    });
    unawaited(_load());
  }

  Future<void> _load() async {
    final generation = ++_generation, ref = widget.ref;
    final segments = ref == null
        ? <SkipSegment>[]
        : await _service?.segments(ref) ?? [];
    if (mounted && generation == _generation) {
      setState(() => _segments = segments);
    }
  }

  @override
  void dispose() {
    _generation++;
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  Widget _nothing() {
    if (_focused) {
      _focused = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onFocusLost?.call();
      });
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.backend,
    builder: (context, _) {
      if (!widget.enabled) return _nothing();
      final value = widget.backend.value;
      final position = value.position.inMilliseconds;
      final segment = activeSkipSegment(
        _segments,
        position: value.position,
        duration: value.duration,
        dismissed: _dismissed,
      );
      if (segment == null) return _nothing();
      final l = AppLocalizations.of(context);
      return Focus(
        canRequestFocus: false,
        skipTraversal: true,
        includeSemantics: false,
        onFocusChange: (focused) => _focused = focused,
        child: Material(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                focusNode: widget.focusNode,
                onPressed: () =>
                    widget.seek(Duration(milliseconds: segment.endMs)),
                child: Text(
                  segment.kind == 'intro' ? l.skipIntro : l.skipOutro,
                ),
              ),
              PopupMenuButton<String>(
                tooltip: l.skipAdjust,
                onSelected: (action) async {
                  if (action == 'dismiss') {
                    setState(() => _dismissed = segment.kind);
                    return;
                  }
                  final ref = widget.ref;
                  if (ref == null) return;
                  final start = action == 'start' ? position : segment.startMs;
                  final end = action == 'end' ? position : segment.endMs;
                  if (end <= start) return;
                  await _service?.correct(
                    ref,
                    SkipSegment(segment.kind, start, end, 1),
                  );
                },
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'start', child: Text(l.skipStartHere)),
                  PopupMenuItem(value: 'end', child: Text(l.skipEndHere)),
                  PopupMenuItem(value: 'dismiss', child: Text(l.skipDismiss)),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
