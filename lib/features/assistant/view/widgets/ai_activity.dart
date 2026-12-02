import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../../assistant/conversation/conversation_coordinator.dart';
import '../../model/ai_tool_labels.dart';
import 'ai_disclosure.dart';

/// Three dots, one highlighted in turn. Stepped by a timer rather than a
/// continuous animation: cheap, and static when animations are disabled.
class AiTypingDots extends StatefulWidget {
  const AiTypingDots({super.key, this.size = 6});
  final double size;
  @override
  State<AiTypingDots> createState() => _AiTypingDotsState();
}

class _AiTypingDotsState extends State<AiTypingDots> {
  Timer? _timer;
  int _active = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    _timer = MediaQuery.disableAnimationsOf(context)
        ? null
        : Timer.periodic(const Duration(milliseconds: 550), (_) {
            if (mounted) setState(() => _active = (_active + 1) % 3);
          });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = ShadTheme.of(context).colorScheme.mutedForeground;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 3; i++)
          Padding(
            padding: EdgeInsets.only(right: i < 2 ? widget.size * 0.6 : 0),
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: color.withValues(alpha: i == _active ? 0.65 : 0.22),
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}

/// Elapsed time since [since], refreshed every second.
class AiElapsed extends StatefulWidget {
  const AiElapsed({super.key, required this.since, this.style});
  final DateTime? since;
  final TextStyle? style;
  @override
  State<AiElapsed> createState() => _AiElapsedState();
}

class _AiElapsedState extends State<AiElapsed> {
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final since = widget.since;
    if (since == null) return const SizedBox.shrink();
    return Text(
      AiToolLabels.elapsed(context, DateTime.now().difference(since)),
      style: widget.style,
    );
  }
}

/// Status stays readable while the decorative dots appear only after output
/// pauses. Text reveal frames also count as activity, so the dots do not
/// compete with an answer that is still appearing on screen.
class AiActivityRow extends StatefulWidget {
  const AiActivityRow({
    super.key,
    required this.turn,
    required this.activity,
    this.tool,
    this.step = 0,
    this.updates,
  });
  final ConversationTurn turn;
  final String activity;
  final String? tool;
  final int step;
  final Listenable? updates;

  @override
  State<AiActivityRow> createState() => _AiActivityRowState();
}

class _AiActivityRowState extends State<AiActivityRow> {
  static const _idleDelay = Duration(milliseconds: 1000);
  Timer? _idleTimer;
  bool _showDots = false;

  @override
  void initState() {
    super.initState();
    widget.updates?.addListener(_onActivity);
    _onActivity();
  }

  @override
  void didUpdateWidget(AiActivityRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.updates != widget.updates) {
      oldWidget.updates?.removeListener(_onActivity);
      widget.updates?.addListener(_onActivity);
    }
    if (oldWidget.updates != widget.updates ||
        oldWidget.activity != widget.activity ||
        oldWidget.step != widget.step ||
        !identical(oldWidget.turn, widget.turn)) {
      _onActivity();
    }
  }

  void _onActivity() {
    if (_showDots) setState(() => _showDots = false);
    _idleTimer?.cancel();
    _idleTimer = widget.activity == 'confirm'
        ? null
        : Timer(_idleDelay, () {
            if (mounted) setState(() => _showDots = true);
          });
  }

  @override
  void dispose() {
    widget.updates?.removeListener(_onActivity);
    _idleTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final turn = widget.turn,
        activity = widget.activity,
        tool = widget.tool,
        step = widget.step;
    final theme = ShadTheme.of(context);
    final muted = theme.textTheme.muted;
    return Semantics(
      liveRegion: true,
      label: AiToolLabels.activity(context, activity, tool),
      child: Align(
        alignment: AlignmentDirectional.bottomStart,
        child: Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Wrap(
            spacing: 10,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ExcludeSemantics(
                child: SizedBox(
                  width: 24,
                  height: 10,
                  child: _showDots ? const AiTypingDots(size: 5) : null,
                ),
              ),
              Text(
                AiToolLabels.activity(context, activity, tool),
                style: theme.textTheme.small,
              ),
              if (step > 0)
                Text(AiToolLabels.step(context, step), style: muted),
              AiElapsed(since: turn.activitySince, style: muted),
            ],
          ),
        ),
      ),
    );
  }
}

/// The model's reasoning, folded behind a one-line header: "Thinking…"
/// shimmering while it streams, then how long it took. Tap to read it.
class AiReasoningBlock extends StatelessWidget {
  const AiReasoningBlock({
    super.key,
    required this.text,
    this.streaming = false,
    this.duration,
  });
  final String text;
  final bool streaming;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final body = text.trim();
    return AiDisclosure(
      active: streaming,
      leading: streaming ? const AiSpinner() : null,
      label: Text(
        AiToolLabels.reasoning(
          context,
          streaming: streaming,
          duration: duration,
        ),
      ),
      body: body.isEmpty
          ? null
          : Container(
              margin: const EdgeInsets.only(top: 2, bottom: 6),
              padding: const EdgeInsetsDirectional.only(start: 12),
              decoration: BoxDecoration(
                border: BorderDirectional(
                  start: BorderSide(color: theme.colorScheme.border, width: 2),
                ),
              ),
              child: SelectableText(
                body,
                style: theme.textTheme.muted.copyWith(height: 1.5),
              ),
            ),
    );
  }
}
