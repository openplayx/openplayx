import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../shared/adaptations/tv/tv_action.dart';
import '../../shared/adaptive/app_experience.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../../capabilities/playback/controllers/subtitle_alignment_controller.dart';
import '../../../capabilities/playback/controllers/subtitle_controller.dart';
import '../../../capabilities/playback/models/playback_tools_state.dart';
import '../../../capabilities/playback/models/subtitle_state.dart';
import 'player_widgets.dart';

/// The desktop dock and mobile sheet share feature content, not navigation.
/// The footer stays visible while the body scrolls, including in landscape.
class SubtitleAlignmentPanel extends StatefulWidget {
  const SubtitleAlignmentPanel({
    super.key,
    required this.controller,
    required this.subtitles,
    required this.pickReference,
    required this.addSubtitle,
    required this.seek,
    required this.close,
    required this.supportsDelay,
    this.onTvChanged,
  });
  final SubtitleAlignmentController controller;
  final SubtitleController subtitles;
  final Future<Uri?> Function() pickReference;
  final VoidCallback addSubtitle, close;
  final Future<void> Function(Duration) seek;
  final bool supportsDelay;

  /// On a television the content changed, maybe with the focused control.
  final VoidCallback? onTvChanged;

  @override
  State<SubtitleAlignmentPanel> createState() => _SubtitleAlignmentPanelState();
}

enum _ButtonLook { outline, text, primary }

class _SubtitleAlignmentPanelState extends State<SubtitleAlignmentPanel> {
  int _tab = 0;
  bool _picking = false, _pickerFailed = false;
  AppLocalizations get l => AppLocalizations.of(context);
  SubtitleAlignmentController get c => widget.controller;
  bool get _tv => AppExperience.isTelevision(context);

  /// The controller takes no second change, so on a television the buttons
  /// need not be disabled, and lose the focus, for the moment one takes.
  bool get locked =>
      c.running || c.changing && !_tv || c.previewing || c.applied;

  Widget _button(
    String label,
    VoidCallback? onPressed, {
    Key? key,
    _ButtonLook look = _ButtonLook.outline,
    bool start = false,
  }) {
    if (_tv) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: TvAction(
          key: key,
          primary: look != _ButtonLook.text,
          onPressed: onPressed,
          child: Text(label, style: const TextStyle(fontSize: 20)),
        ),
      );
    }
    final text = start
        ? Align(alignment: Alignment.centerLeft, child: Text(label))
        : Text(label);
    return PlayerFocusRing(
      radius: 8,
      child: switch (look) {
        _ButtonLook.outline => ShadButton.outline(
          key: key,
          onPressed: onPressed,
          child: text,
        ),
        _ButtonLook.primary => ShadButton(
          key: key,
          onPressed: onPressed,
          child: text,
        ),
        _ButtonLook.text => TextButton(
          key: key,
          onPressed: onPressed,
          child: text,
        ),
      },
    );
  }

  Future<void> _pick() async {
    if (_picking || locked) return;
    final token = c.generation;
    setState(() {
      _picking = true;
      _pickerFailed = false;
    });
    try {
      final file = await widget.pickReference();
      if (mounted && token == c.generation && file != null) {
        c.setReference(file);
      }
    } catch (_) {
      if (mounted) setState(() => _pickerFailed = true);
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  Widget _note(String text) => Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Text(
      text,
      style: TextStyle(
        color: PlayerStyle.muted,
        fontSize: _tv ? 18 : 12,
        height: _tv ? 1.4 : 1.6,
      ),
    ),
  );
  Widget _entry(String label, DateTime time) {
    final at = time.toLocal().toString().split('.').first;
    // Rows can be focused, which scrolls a long history on a television.
    return _tv
        ? PlayerMenuRow(label: label, value: at)
        : _box(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(label), _note(at)],
            ),
          );
  }

  Widget _box(Widget child) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: PlayerStyle.hover,
      border: Border.all(color: PlayerStyle.glassStroke),
      borderRadius: BorderRadius.circular(8),
    ),
    child: child,
  );
  Widget _metric(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: PlayerStyle.muted, fontSize: _tv ? 18 : 12),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: PlayerStyle.accent(context),
            fontSize: _tv ? 18 : null,
            fontFeatures: PlayerStyle.tabular,
          ),
        ),
      ],
    ),
  );

  String _error(String code) => switch (code) {
    'choose_files' => l.alignChooseFiles,
    'insufficient_evidence' => l.alignInsufficient,
    'apply_failed' => l.alignApplyFailed,
    'source_changed' => l.alignSourceChanged,
    _ => l.alignReadFailed,
  };

  /// A television has no files to pick: the reference is another saved
  /// subtitle, recognized here or found online.
  List<Widget> _tvReferences(Uri? source) {
    final saved = [
      for (final option in widget.subtitles.state.recognized)
        if (option.source case RecognizedSubtitleSource(:final saved)
            when !saved.partial)
          if (SubtitleAlignmentController.fileOf(option) case final file?
              when file != source)
            (option, saved, file),
    ];
    if (saved.isEmpty) return [_note(l.alignTvNoReference)];
    return [
      PlayerSectionLabel(l.alignReference),
      for (final (option, subtitle, file) in saved)
        PlayerMenuRow(
          key: ValueKey('alignment-reference-${option.key}'),
          label: option.name,
          value: subtitle.language,
          selected: c.reference == file,
          onTap: () => c.setReference(file),
        ),
    ];
  }

  Widget _automatic() {
    final result = c.result;
    final selected = widget.subtitles.state.selected;
    final file = SubtitleAlignmentController.fileOf(selected);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.alignSource,
          style: TextStyle(color: PlayerStyle.muted, fontSize: _tv ? 18 : 12),
        ),
        const SizedBox(height: 6),
        if (widget.subtitles.state.options.isNotEmpty)
          PlayerFocusRing(
            radius: 8,
            child: Semantics(
              enabled: !locked && !c.changing,
              child: DropdownButton<String>(
                key: const Key('alignment-source'),
                value: selected?.key,
                isExpanded: true,
                hint: Text(
                  l.alignNoSource,
                  maxLines: 2,
                  style: const TextStyle(color: PlayerStyle.muted),
                ),
                // The app theme's text and focus colours are meant for light
                // pages; the player sheet is always dark.
                style: TextStyle(
                  color: PlayerStyle.fg,
                  fontSize: _tv ? 20 : 14,
                ),
                iconEnabledColor: PlayerStyle.fg,
                iconDisabledColor: PlayerStyle.muted,
                focusColor: Colors.transparent,
                underline: Container(height: 1, color: PlayerStyle.glassStroke),
                dropdownColor: PlayerStyle.glass,
                items: [
                  for (final o in widget.subtitles.state.options)
                    DropdownMenuItem(
                      value: o.key,
                      child: Text(
                        o.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: locked || c.changing
                    ? null
                    : (key) {
                        if (key != null)
                          unawaited(widget.subtitles.choose(key));
                      },
              ),
            ),
          ),
        if (file == null) _note(l.alignNoSource),
        if (!_tv)
          _button(
            l.plLoadSubtitle,
            locked ? null : widget.addSubtitle,
            key: const Key('alignment-add'),
          ),
        if (c.running) ...[
          const SizedBox(height: 22),
          const LinearProgressIndicator(),
          _note(
            c.phase == AlignmentPhase.reading
                ? l.alignReading
                : l.alignMatching,
          ),
          _note(l.alignRetained),
          _button(l.alignCollapse, widget.close, look: _ButtonLook.text),
        ] else if (result != null) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                result.safe ? AppIcons.check : AppIcons.warning,
                color: result.safe
                    ? PlayerStyle.accent(context)
                    : PlayerStyle.remote,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  c.applied
                      ? l.alignApplied
                      : c.previewing
                      ? l.alignPreviewing
                      : result.safe
                      ? l.alignResult
                      : l.alignReview,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _box(
            Column(
              children: [
                _metric(
                  l.alignCoverage,
                  '${(result.matchCoverage * 100).toStringAsFixed(1)}%',
                ),
                _metric(l.alignError, '${result.p95Ms.round()} ms'),
                _metric(
                  l.alignOffset,
                  formatDelay(
                    Duration(milliseconds: result.mapping.offsetMs.round()),
                  ),
                ),
                _metric(
                  l.alignScale,
                  '${result.mapping.scale.toStringAsFixed(6)}×',
                ),
                _metric(l.alignInvalid, '${result.invalidCues}'),
              ],
            ),
          ),
          if (!result.safe) _note(l.alignReviewHelp),
          if (!c.sourceUnchanged) _note(l.alignSourceChanged),
          if (result.safe) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _button(
                  l.alignPreview,
                  c.canApply && !c.previewing && !c.applied
                      ? () => unawaited(c.useCandidate())
                      : null,
                  key: const Key('alignment-preview'),
                ),
                _button(
                  l.alignOriginal,
                  c.canUndo ? () => unawaited(c.restore()) : null,
                  key: const Key('alignment-original'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              l.alignPreviewAnchor,
              style: TextStyle(
                color: PlayerStyle.muted,
                fontSize: _tv ? 18 : 12,
              ),
            ),
            for (final a in result.validation.take(3))
              _button(
                '${_time(a.sourceMs)} → ${_time(a.targetMs)}',
                () async {
                  await widget.seek(
                    Duration(
                      milliseconds: c.previewing || c.applied
                          ? a.targetMs
                          : a.sourceMs,
                    ),
                  );
                  if (mounted) widget.close();
                },
                key: ValueKey('alignment-anchor-${a.sourceMs}'),
                look: _ButtonLook.text,
                start: true,
              ),
          ],
          _note(l.alignEvidence),
          if (!locked)
            _button(
              l.retry,
              () => unawaited(c.start()),
              look: _ButtonLook.text,
            ),
        ] else ...[
          const SizedBox(height: 16),
          _note(l.alignIntro),
          const SizedBox(height: 12),
        ],
        if (!c.running && !c.previewing && !c.applied) ...[
          if (!_tv)
            _button(
              l.alignReference,
              _picking || c.changing ? null : () => unawaited(_pick()),
              key: const Key('alignment-reference'),
            ),
          if (!_tv)
            if (c.reference case final ref?) _note(ref.pathSegments.last),
          if (_tv)
            ..._tvReferences(file)
          else
            for (final o in widget.subtitles.state.recognized)
              if (o.source case RecognizedSubtitleSource(:final saved)
                  when !saved.partial && saved.format.toLowerCase() == 'srt')
                _button(
                  '${l.alignReferenceSaved} · ${saved.language ?? o.name}',
                  c.changing
                      ? null
                      : () => c.setReference(Uri.file(saved.path)),
                  look: _ButtonLook.text,
                ),
        ],
        if (_pickerFailed) _note(l.alignReadFailed),
        if (c.error case final code?) _note(_error(code)),
      ],
    );
  }

  String _time(int ms) =>
      '${(ms ~/ 60000).toString().padLeft(2, '0')}:${(ms ~/ 1000 % 60).toString().padLeft(2, '0')}.${(ms % 1000).toString().padLeft(3, '0')}';

  Widget _manual() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _note(l.alignDelayHelp),
      const SizedBox(height: 24),
      Center(
        child: Text(
          formatDelay(widget.subtitles.state.delay),
          key: const Key('alignment-delay-value'),
          style: TextStyle(
            fontSize: 32,
            color: PlayerStyle.accent(context),
            fontFeatures: PlayerStyle.tabular,
          ),
        ),
      ),
      const SizedBox(height: 18),
      Row(
        children: [
          for (final sign in [-1, 1])
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: _button(
                  sign < 0 ? '− 0.25 s' : '+ 0.25 s',
                  widget.supportsDelay && !locked
                      ? () => unawaited(
                          c.setManualDelay(
                            widget.subtitles.state.delay +
                                Duration(milliseconds: sign * 250),
                          ),
                        )
                      : null,
                  key: Key('alignment-delay-$sign'),
                ),
              ),
            ),
        ],
      ),
      _button(
        l.alignReset,
        widget.supportsDelay && !locked
            ? () => unawaited(c.setManualDelay(Duration.zero))
            : null,
      ),
      if (c.canRestoreManual)
        _button(
          l.alignOriginal,
          () => unawaited(c.restoreManual()),
          look: _ButtonLook.text,
        ),
    ],
  );

  Widget _history() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _note(l.alignHistorySession),
      const SizedBox(height: 16),
      if (c.history.isEmpty && c.manualHistory.isEmpty)
        _note(l.alignHistoryEmpty),
      for (final t in c.history.reversed) _entry(l.alignApplied, t),
      for (final entry in c.manualHistory.reversed)
        _entry('${l.alignManual} · ${formatDelay(entry.$2)}', entry.$1),
      if (c.canRestoreManual)
        _button(l.alignOriginal, () => unawaited(c.restoreManual())),
      if (c.canUndo) _button(l.alignOriginal, () => unawaited(c.restore())),
    ],
  );

  Widget _primary() => _button(
    c.running
        ? l.cancel
        : c.applied
        ? l.alignOriginal
        : c.result?.safe == true
        ? l.alignApply
        : l.alignStart,
    c.changing
        ? _tv
              ? () {}
              : null
        : c.running
        ? c.cancel
        : c.applied
        ? c.canUndo
              ? () => unawaited(c.restore())
              : null
        : c.result?.safe == true
        ? c.canApply
              ? () => unawaited(c.useCandidate(accept: true))
              : null
        : SubtitleAlignmentController.fileOf(widget.subtitles.state.selected) !=
                  null &&
              c.reference != null
        ? () => unawaited(c.start())
        : null,
    key: const Key('alignment-primary'),
    look: _ButtonLook.primary,
  );

  Widget _tabContent() => switch (_tab) {
    1 => _manual(),
    2 => _history(),
    _ => _automatic(),
  };

  /// The player's panel around it has the title and scrolls.
  Widget _tvBuild() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onTvChanged?.call();
    });
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PlayerChoiceWrap<int>(
          options: const [0, 1, 2],
          selected: _tab,
          label: (tab) => [l.alignAuto, l.alignManual, l.alignHistory][tab],
          onSelected: (tab) => setState(() => _tab = tab),
        ),
        const SizedBox(height: 16),
        _tabContent(),
        if (_tab == 0) ...[
          const SizedBox(height: 12),
          _primary(),
          _note(l.alignRetained),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: Listenable.merge([c, widget.subtitles]),
    builder: (context, _) => _tv
        ? _tvBuild()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
                child: Row(
                  children: [
                    Icon(
                      AppIcons.assistant,
                      color: PlayerStyle.accent(context),
                      size: 19,
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        l.alignTitle,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    PlayerFocusRing(
                      radius: 8,
                      child: IconButton(
                        key: const Key('alignment-close'),
                        tooltip: l.alignCollapse,
                        onPressed: widget.close,
                        icon: const Icon(AppIcons.close, size: 18),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    for (final entry in [
                      l.alignAuto,
                      l.alignManual,
                      l.alignHistory,
                    ].indexed)
                      Expanded(
                        child: PlayerFocusRing(
                          radius: 8,
                          child: TextButton(
                            onPressed: () => setState(() => _tab = entry.$1),
                            child: Text(
                              entry.$2,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                color: _tab == entry.$1
                                    ? PlayerStyle.accent(context)
                                    : PlayerStyle.muted,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  key: const Key('alignment-body'),
                  padding: const EdgeInsets.all(16),
                  child: _tabContent(),
                ),
              ),
              if (_tab == 0)
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: PlayerStyle.glassStroke),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [_primary(), _note(l.alignRetained)],
                  ),
                ),
            ],
          ),
  );
}
