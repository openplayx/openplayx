import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../shared/foundations/tokens/app_semantic_colors.dart';
import '../../shared/adaptive/app_experience.dart';
import '../../shared/adaptations/tv/tv_action.dart';
import '../../shared/components/surfaces/glass.dart';
import '../adaptations/tv/player_panel_controls.dart';
import '../state/seek_session.dart';
import 'player_picture_probe.dart';

/// Player-only visual constants (design §2.2). The player is always dark.
abstract final class PlayerStyle {
  static const glass = Color(0xEB18181B);
  static const glassStroke = Color(0x17FFFFFF);
  static const hover = Color(0x14FFFFFF);
  static const track = Color(0x33FFFFFF);
  static const recording = Color(0xFFEF4444);
  static const error = Color(0xFFF87171);

  /// Remote access badge: playback is using relay (server) traffic.
  static const remote = Color(0xFFF2B84B);
  static const fg = AppSemanticColors.playerForeground;
  static const muted = AppSemanticColors.playerMuted;
  static const radius = BorderRadius.all(Radius.circular(12));
  static const tabular = [FontFeature.tabularFigures()];
  static const focusBorder = Border.fromBorderSide(
    BorderSide(color: fg, width: 2),
  );
  static const shadow = [
    Shadow(color: Color(0x99000000), blurRadius: 3, offset: Offset(0, 1)),
  ];

  static Color accent(BuildContext context) => PlayerStyle.fg;
}

/// Smallest side of what a finger has to hit.
const touchTarget = 44.0;

bool _phone(BuildContext context) =>
    AppExperience.interactionOf(context) == AppInteraction.mobile;

/// Semi-opaque dark surface for menus, panels and sheets.
class PlayerGlass extends StatelessWidget {
  const PlayerGlass({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(8),
    this.radius = PlayerStyle.radius,
    this.width,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius radius;
  final double? width;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    padding: padding,
    decoration: BoxDecoration(
      color: PlayerStyle.glass,
      borderRadius: radius,
      border: Border.all(color: PlayerStyle.glassStroke),
      boxShadow: const [
        BoxShadow(
          color: Color(0x73000000),
          blurRadius: 40,
          offset: Offset(0, 12),
        ),
      ],
    ),
    child: DefaultTextStyle.merge(
      style: const TextStyle(color: PlayerStyle.fg, fontSize: 13),
      child: IconTheme.merge(
        data: const IconThemeData(color: PlayerStyle.fg, size: 18),
        child: child,
      ),
    ),
  );
}

/// Translucent control chrome over video; clipping keeps blur local to the
/// pill, so the native video surface and its lifecycle stay untouched. It uses
/// shader liquid glass over a texture picture and system liquid glass over a
/// native video view on Apple OS 26+.
class PlayerControlSurface extends StatelessWidget {
  const PlayerControlSurface({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.radius = const BorderRadius.all(Radius.circular(24)),
    this.shape,
    this.clipChild = true,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius radius;

  /// Optional explicit shape (e.g. [CircleBorder] for round transport buttons).
  final OutlinedBorder? shape;

  /// False lets [child] paint outside the pill, e.g. a hover label above it.
  final bool clipChild;

  @override
  Widget build(BuildContext context) {
    final resolvedShape = shape ?? RoundedRectangleBorder(borderRadius: radius);
    final kind = PlayerPictureScope.kindOf(context);
    final refract = kind == PlayerPictureKind.texture;
    final nativeBackdrop = kind == PlayerPictureKind.native;
    if (clipChild) {
      return GlassSurface(
        shape: resolvedShape,
        padding: padding,
        refract: refract,
        nativeBackdrop: nativeBackdrop,
        clear: true,
        child: child,
      );
    }
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: GlassSurface(
            shape: resolvedShape,
            refract: refract,
            nativeBackdrop: nativeBackdrop,
            clear: true,
            child: const SizedBox.expand(),
          ),
        ),
        Padding(padding: padding, child: child),
      ],
    );
  }
}

/// Status pill for a setting that differs from its default (design L3). On a
/// television it only tells: the remote would have to pass every one of them,
/// and the panels change the same settings.
class PlayerChip extends StatelessWidget {
  const PlayerChip({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.onReset,
    this.tooltip,
    this.iconColor,
  });
  final IconData icon;
  final String label;
  final VoidCallback? onTap, onReset;
  final String? tooltip;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final television =
        AppExperience.interactionOf(context) == AppInteraction.tv;
    final pill = Container(
      constraints: BoxConstraints(minHeight: television ? 38 : 26),
      padding: EdgeInsets.symmetric(horizontal: television ? 14 : 10),
      decoration: BoxDecoration(
        color: PlayerStyle.glass,
        borderRadius: BorderRadius.circular(television ? 19 : 13),
        border: Border.all(color: PlayerStyle.glassStroke),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: television ? 20 : 14,
            color: iconColor ?? PlayerStyle.accent(context),
          ),
          SizedBox(width: television ? 8 : 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: PlayerStyle.fg,
                fontSize: television ? 18 : 12,
                fontFeatures: PlayerStyle.tabular,
              ),
            ),
          ),
        ],
      ),
    );
    if (television) {
      return Semantics(
        container: true,
        label: tooltip ?? label,
        value: tooltip == null ? null : label,
        excludeSemantics: true,
        child: pill,
      );
    }
    final phone = _phone(context);
    final chip = MergeSemantics(
      child: Semantics(
        button: true,
        label: tooltip ?? label,
        value: tooltip == null ? null : label,
        child: PlayerFocusRing(
          radius: 13,
          child: InkWell(
            borderRadius: BorderRadius.circular(13),
            onTap: onTap,
            onLongPress: onReset,
            onSecondaryTap: onReset,
            child: ExcludeSemantics(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: phone ? touchTarget : 0,
                  minHeight: phone ? touchTarget : 0,
                ),
                child: Center(widthFactor: 1, heightFactor: 1, child: pill),
              ),
            ),
          ),
        ),
      ),
    );
    return tooltip == null
        ? chip
        : Tooltip(message: tooltip, excludeFromSemantics: true, child: chip);
  }
}

/// Feedback card over the video (jump, volume, speed, track switch…); the
/// parent shows one at a time and removes it. It never takes input or focus,
/// except for its optional [action].
class PlayerOsd extends StatelessWidget {
  const PlayerOsd({
    super.key,
    this.icon,
    required this.text,
    this.detail,
    this.note,
    this.level,
    this.status,
    this.action,
    this.large = false,
    this.announce = true,
    this.semanticLabel,
  });
  final IconData? icon;
  final String text;
  final String? detail;

  /// What the message still waits for, e.g. "Buffering…".
  final String? note;

  /// 0–1, drawn as a bar.
  final double? level;

  /// Small sign after the text, e.g. an hourglass.
  final Widget? status;

  /// Button of a message that offers one.
  final Widget? action;

  /// Sizes for a television.
  final bool large;

  /// False keeps screen readers quiet, e.g. during a burst of input.
  final bool announce;

  /// What screen readers say; the visible text by default.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: large ? 24 : 15,
      fontWeight: FontWeight.w600,
      fontFeatures: PlayerStyle.tabular,
    );
    final iconSize = large ? 28.0 : 18.0;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      liveRegion: true,
      label: announce ? semanticLabel ?? [text, ?detail].join(', ') : '',
      child: Stack(
        children: [
          // Behind the content, so that only the action can be hit.
          const Positioned.fill(
            child: IgnorePointer(child: PlayerGlass(child: SizedBox.expand())),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: large ? 24 : 16,
              vertical: action == null ? 10 : 4,
            ),
            child: DefaultTextStyle.merge(
              style: const TextStyle(color: PlayerStyle.fg, fontSize: 13),
              child: IconTheme.merge(
                data: IconThemeData(color: PlayerStyle.fg, size: iconSize),
                // Wraps on narrow screens and with large text.
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    IgnorePointer(
                      child: ExcludeSemantics(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (icon != null) ...[
                              Icon(icon),
                              const SizedBox(width: 8),
                            ],
                            Flexible(
                              child: Text(
                                text,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: style,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (level != null)
                      IgnorePointer(
                        child: Container(
                          width: large ? 160 : 100,
                          height: 6,
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: PlayerStyle.track,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: FractionallySizedBox(
                            widthFactor: level!.clamp(0, 1),
                            child: Container(
                              decoration: BoxDecoration(
                                color: PlayerStyle.fg,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (detail != null || status != null)
                      IgnorePointer(
                        child: ExcludeSemantics(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (detail != null)
                                Flexible(
                                  child: Text(
                                    detail!,
                                    style: TextStyle(
                                      color: PlayerStyle.muted,
                                      fontSize: large ? 20 : null,
                                      fontFeatures: PlayerStyle.tabular,
                                    ),
                                  ),
                                ),
                              if (detail != null && status != null)
                                const SizedBox(width: 8),
                              if (status != null)
                                SizedBox.square(
                                  dimension: iconSize - 2,
                                  child: status,
                                ),
                            ],
                          ),
                        ),
                      ),
                    if (note != null)
                      IgnorePointer(
                        child: ExcludeSemantics(
                          child: Text(
                            note!,
                            style: TextStyle(
                              color: PlayerStyle.muted,
                              fontSize: large ? 20 : null,
                            ),
                          ),
                        ),
                      ),
                    ?action,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Markers drawn on the seek bar, as fractions of its range.
class SeekMarks {
  const SeekMarks({this.a, this.b, this.origin});
  final double? a, b;

  /// Where a precise preview started.
  final double? origin;
}

/// Thin seek bar over the video: previews while dragging and commits once
/// on release; hover shows the target time above the pointer (design D05/D06).
///
/// A finger dragged up, away from the bar, zooms in on the target until the
/// release, which commits as well. In a [precise] preview, which keys and
/// buttons keep open, the bar shows its range and only moves it.
class PlayerSeekBar extends StatefulWidget {
  const PlayerSeekBar({
    super.key,
    required this.value,
    required this.max,
    required this.enabled,
    required this.label,
    required this.previewing,
    required this.onSeekStart,
    this.precise,
    this.marks = const SeekMarks(),
    this.hoverLabel,
    this.hoverChapter,
    this.timeLabel,
    this.held = false,
    this.onHover,
    this.pictureSize,
    this.picture,
    this.focusNode,
    this.lane = 20,
    this.alwaysShowThumb = false,
    this.snapshotHover = false,
  });
  final double value, max;
  final bool enabled;
  final String label;

  /// Whether [value] is a previewed position.
  final bool previewing;

  /// Begins a preview, which the bar moves and then commits or cancels. Null
  /// when the media cannot seek.
  final SeekSession? Function() onSeekStart;

  /// The open precise preview. The bar covers its range and only moves it.
  final SeekSession? precise;
  final SeekMarks marks;

  /// Text shown above the pointer while hovering, for a position in ms.
  final String Function(double value)? hoverLabel;

  /// Names the chapter of a time, null for media without them.
  final String? Function(Duration time)? hoverChapter;

  /// Names a position in ms for screen readers.
  final String Function(double value)? timeLabel;

  /// The preview is held at its origin, not under the finger.
  final bool held;

  /// Time under the pointer, null once it left the bar.
  final ValueChanged<Duration?>? onHover;

  /// Room for the pictures above [hoverLabel], null for media without them.
  final Size? pictureSize;

  /// The picture of a time, null while there is none.
  final Widget? Function(Duration time, Size size)? picture;

  /// Lets Tab reach the bar. Its keys belong to the player, which has the
  /// jump lengths.
  final FocusNode? focusNode;

  /// Height of the interactive lane.
  final double lane;

  /// Touch layouts show the full thumb even without hover (design M-1).
  final bool alwaysShowThumb;

  /// Shows the hover state without a pointer, for the snapshot tour.
  final bool snapshotHover;

  @override
  State<PlayerSeekBar> createState() => _PlayerSeekBarState();
}

/// A drag that only the primary button ends. The engine reports another
/// button pressed or released meanwhile as a move with other buttons, which
/// Flutter takes for the end of the drag, as if the pointer was released.
class _PrimaryButtonDragRecognizer extends HorizontalDragGestureRecognizer {
  _PrimaryButtonDragRecognizer({super.debugOwner});

  @override
  void handleEvent(PointerEvent event) => super.handleEvent(
    event is PointerMoveEvent &&
            event.buttons != kPrimaryButton &&
            event.buttons & kPrimaryButton != 0
        ? event.copyWith(buttons: kPrimaryButton)
        : event,
  );
}

class _PlayerSeekBarState extends State<PlayerSeekBar> {
  /// Preview of the current drag; the parent may close it at any time.
  SeekSession? _session;
  double? _pointerX, _dragX;
  bool _focused = false;

  /// This drag zoomed in; where it did, as the bar no longer has the target
  /// under the finger.
  bool _lifted = false;

  /// A mouse has other ways to zoom in, and leaves the bar in passing.
  bool _canLift = false;

  /// Width at the start of the drag, whose positions keep to that layout.
  double _dragWidth = 1;
  ({double x, Duration target})? _anchor;

  SeekRange? get _range => widget.precise?.range;
  double get _min => _range?.start.inMilliseconds.toDouble() ?? 0;
  double get _max =>
      _range?.end.inMilliseconds.toDouble() ??
      (widget.max > 0 ? widget.max : 1);
  double get _span => math.max(1, _max - _min);

  static Duration _time(double value) => Duration(milliseconds: value.round());

  /// Seeks without a drag: a tap, or a step from accessibility tools. In a
  /// precise preview they only move it.
  void _jump(double value) {
    if (widget.precise case final precise?) {
      return precise.update(_time(value));
    }
    widget.onSeekStart()
      ?..update(_time(value))
      ..commit();
  }

  /// How far above the line a drag zooms in, and how near it zooms out again.
  static const _liftAt = 56.0, _dropAt = 36.0;

  void _startDrag(Offset local, double width, {required bool finger}) {
    _lifted = false;
    _canLift = finger;
    _anchor = null;
    _dragWidth = width;
    // Taken over open, the target goes to the finger.
    final session = _session = widget.precise ?? widget.onSeekStart();
    session?.grab();
    if (session == null) return;
    session.drag(_at(local, width), perPixel: _perPixel(width));
    _followLift(session, local);
  }

  void _moveDrag(Offset local) {
    final width = _dragWidth;
    _dragX = local.dx.clamp(0, width);
    final session = _session;
    if (session == null) return;
    _followLift(session, local);
    final anchor = _anchor, range = session.range;
    if (range == null || anchor == null) {
      session.drag(_at(local, width), perPixel: _perPixel(width));
      return;
    }
    final perPixel = (range.end - range.start) * (1 / width);
    session.drag(
      anchor.target + perPixel * (local.dx - anchor.x),
      perPixel: perPixel,
    );
  }

  void _followLift(SeekSession session, Offset local) {
    final above = widget.lane / 2 - local.dy;
    if (_canLift && session.range == null && above > _liftAt) {
      session.refine();
      _lifted = true;
      _anchor = (x: local.dx, target: session.target);
    } else if (_lifted && above < _dropAt) {
      _lifted = false;
      _anchor = null;
      session.coarsen();
    }
  }

  Duration _at(Offset local, double width) =>
      _time(_min + local.dx.clamp(0, width) / width * _span);

  Duration _perPixel(double width) =>
      Duration(microseconds: (_span * 1000 / width).round());

  /// Tap and drag, set up as [GestureDetector] does. Screen readers use the
  /// increase and decrease actions of the slider instead of the drag.
  Map<Type, GestureRecognizerFactory> _gestures(
    BuildContext context,
    double width,
  ) {
    final settings = MediaQuery.maybeGestureSettingsOf(context);
    final multitouch = ScrollConfiguration.of(
      context,
    ).getMultitouchDragStrategy(context);
    return {
      if (widget.enabled)
        TapGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<TapGestureRecognizer>(
              () => TapGestureRecognizer(debugOwner: this),
              (tap) => tap
                ..onTapUp = ((event) => _jump(
                  _at(event.localPosition, width).inMilliseconds.toDouble(),
                ))
                ..gestureSettings = settings,
            ),
      _PrimaryButtonDragRecognizer:
          GestureRecognizerFactoryWithHandlers<_PrimaryButtonDragRecognizer>(
            () => _PrimaryButtonDragRecognizer(debugOwner: this),
            (drag) => drag
              ..onStart = widget.enabled
                  ? (event) => _startDrag(
                      event.localPosition,
                      width,
                      finger:
                          event.kind != PointerDeviceKind.mouse &&
                          event.kind != PointerDeviceKind.trackpad,
                    )
                  : null
              ..onUpdate = widget.enabled
                  ? (event) => _moveDrag(event.localPosition)
                  : null
              ..onEnd = widget.enabled ? ((_) => _endDrag()) : null
              ..onCancel = (() => _endDrag(cancelled: true))
              ..multitouchDragStrategy = multitouch
              ..gestureSettings = settings,
          ),
    };
  }

  void _endDrag({bool cancelled = false}) {
    final session = _session;
    setState(() => _session = _dragX = _anchor = null);
    cancelled ? session?.interrupt() : session?.letGo();
  }

  @override
  void dispose() {
    // The bar left the tree under the finger, so no end will arrive.
    final session = _session;
    if (session != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => session.interrupt());
    }
    if (_pointerX != null) widget.onHover?.call(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = PlayerStyle.accent(context);
    final current = (widget.value.clamp(_min, _max) - _min) / _span;
    final precise = widget.precise != null;
    // A second at a time in a precise preview, which reads as a time.
    final step = precise ? 1000 : 5000;
    String spoken(double value) => precise && widget.timeLabel != null
        ? widget.timeLabel!(value)
        : '${(value.clamp(0, _max) / _max * 100).round()}%';
    return Semantics(
      label: widget.label,
      slider: true,
      enabled: widget.enabled,
      value: spoken(widget.value),
      increasedValue: spoken(widget.value + step),
      decreasedValue: spoken(widget.value - step),
      onIncrease: widget.enabled ? () => _jump(widget.value + step) : null,
      onDecrease: widget.enabled ? () => _jump(widget.value - step) : null,
      child: Focus(
        focusNode: widget.focusNode,
        canRequestFocus: widget.enabled && widget.focusNode != null,
        skipTraversal: widget.focusNode == null,
        onFocusChange: (value) => setState(() => _focused = value),
        child: LayoutBuilder(
          builder: (context, box) {
            final width = box.maxWidth;
            final hoverX = widget.snapshotHover
                ? width / 2
                : precise || widget.held
                ? current * width
                : (widget.previewing
                          ? _dragX ?? (_focused ? current * width : null)
                          : null) ??
                      _pointerX;
            final hot = widget.enabled && (hoverX != null || widget.previewing);
            Duration timeAt(double x) => _at(Offset(x, 0), width);
            return MouseRegion(
              cursor: widget.enabled
                  ? SystemMouseCursors.click
                  : MouseCursor.defer,
              onHover: widget.enabled
                  ? (event) {
                      final x = event.localPosition.dx;
                      setState(() => _pointerX = x);
                      widget.onHover?.call(timeAt(x));
                    }
                  : null,
              onExit: (_) {
                setState(() => _pointerX = null);
                widget.onHover?.call(null);
              },
              child: RawGestureDetector(
                behavior: HitTestBehavior.opaque,
                gestures: _gestures(context, width),
                child: SizedBox(
                  height: widget.lane,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.centerLeft,
                    children: [
                      if (_focused)
                        const Positioned(
                          key: Key('seek-focus'),
                          left: -10,
                          right: -10,
                          top: 2,
                          bottom: 2,
                          child: IgnorePointer(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                border: PlayerStyle.focusBorder,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(14),
                                ),
                              ),
                            ),
                          ),
                        ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        height: hot ? 6 : 3,
                        decoration: BoxDecoration(
                          color: PlayerStyle.track,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      if (widget.marks.a != null)
                        Positioned(
                          left: widget.marks.a! * width,
                          width:
                              ((widget.marks.b ?? widget.marks.a!) -
                                      widget.marks.a!) *
                                  width +
                              2,
                          height: hot ? 12 : 9,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.25),
                              border: Border.symmetric(
                                vertical: BorderSide(color: accent, width: 2),
                              ),
                            ),
                          ),
                        ),
                      if (widget.marks.origin case final origin?)
                        Positioned(
                          key: const Key('seek-origin'),
                          left: origin * width - 1,
                          width: 2,
                          height: 14,
                          child: const ColoredBox(color: PlayerStyle.fg),
                        ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        width: current * width,
                        height: hot ? 6 : 3,
                        decoration: BoxDecoration(
                          color: widget.enabled ? accent : PlayerStyle.muted,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      if (widget.enabled)
                        Positioned(
                          left: current * width - 7,
                          child: AnimatedScale(
                            duration: const Duration(milliseconds: 120),
                            scale: hot || widget.alwaysShowThumb ? 1 : 0.6,
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: const BoxDecoration(
                                color: PlayerStyle.fg,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x80000000),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (hot && widget.hoverLabel != null && hoverX != null)
                        _hoverCard(hoverX, width, timeAt(hoverX)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// The time at [x] and its picture above. The time never moves: the width
  /// follows from the media, not from whether the picture is there.
  Widget _hoverCard(double x, double width, Duration time) {
    var size = widget.pictureSize;
    if (size != null && size.width > width) size *= width / size.width;
    final chapter = widget.hoverChapter?.call(time);
    final box = math.max(
      widget.hoverChapter == null ? 120.0 : 200.0,
      size?.width ?? 0,
    );
    final picture = size == null ? null : widget.picture?.call(time, size);
    return Positioned(
      left: (x - box / 2).clamp(0, math.max(0, width - box)),
      bottom: widget.lane / 2 + 12,
      width: math.min(box, math.max(120, width)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (picture != null) ...[picture, const SizedBox(height: 6)],
          PlayerGlass(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            radius: BorderRadius.circular(6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (chapter != null)
                  Text(
                    chapter,
                    key: const Key('seek-hover-chapter'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                Text(
                  widget.hoverLabel!(time.inMilliseconds.toDouble()),
                  key: const Key('seek-hover-label'),
                  style: const TextStyle(
                    fontSize: 12,
                    fontFeatures: PlayerStyle.tabular,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Indeterminate spinner sized to replace the centre play button while the
/// player is opening media.
class PlayerLoadingSpinner extends StatelessWidget {
  const PlayerLoadingSpinner({super.key, this.size = 32, this.semanticsLabel});
  final double size;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: CircularProgressIndicator(
      strokeWidth: 3,
      color: PlayerStyle.fg,
      semanticsLabel: semanticsLabel,
    ),
  );
}

/// Outlines [child] while the keyboard focus is in it. A pointer never leaves
/// the focus on a control of the player, so any focus is worth showing.
class PlayerFocusRing extends StatefulWidget {
  const PlayerFocusRing({super.key, required this.child, required this.radius});
  final Widget child;
  final double radius;

  @override
  State<PlayerFocusRing> createState() => _PlayerFocusRingState();
}

class _PlayerFocusRingState extends State<PlayerFocusRing> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    includeSemantics: false,
    onFocusChange: (focused) => setState(() => _focused = focused),
    child: DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        border: _focused ? PlayerStyle.focusBorder : null,
        borderRadius: BorderRadius.circular(widget.radius),
      ),
      child: widget.child,
    ),
  );
}

/// Small icon button on the video with a tooltip and semantic label.
class PlayerIconButton extends StatelessWidget {
  const PlayerIconButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.size = 40,
    this.iconSize = 20,
    this.active = false,
    this.color,
    this.onLongPress,
    this.badge,
    this.focusNode,
    this.label,
  });
  final String tooltip;

  /// What screen readers say instead of [tooltip].
  final String? label;
  final FocusNode? focusNode;
  final IconData icon;
  final VoidCallback? onPressed, onLongPress;
  final double size, iconSize;
  final bool active;
  final Color? color;

  /// Small text drawn over the icon, e.g. the "10" of a jump button.
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final foreground =
        color ?? (active ? PlayerStyle.accent(context) : PlayerStyle.fg);
    if (AppExperience.isTelevision(context)) {
      return Tooltip(
        message: tooltip,
        child: TvAction(
          label: tooltip,
          onPressed: onPressed,
          selected: active,
          child: Icon(icon, size: 28),
        ),
      );
    }
    // Fingers need more room than the icon does.
    final size = _phone(context) ? math.max(this.size, touchTarget) : this.size;
    return Tooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: MergeSemantics(
        child: Semantics(
          button: true,
          label: label ?? tooltip,
          child: PlayerFocusRing(
            radius: 8,
            child: ShadIconButton.ghost(
              focusNode: focusNode,
              onPressed: onPressed,
              onLongPress: onPressed == null ? null : onLongPress,
              enabled: onPressed != null,
              width: size,
              height: size,
              foregroundColor: foreground,
              icon: ExcludeSemantics(
                child: badge == null
                    ? Icon(icon, size: iconSize)
                    : Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(icon, size: iconSize),
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              badge!,
                              textScaler: TextScaler.noScaling,
                              style: TextStyle(
                                color: foreground,
                                fontSize: iconSize * 0.4,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// [text] after a [mark] in a color that stands out.
TextSpan markedText(
  String text, {
  String? mark,
  Color markColor = PlayerStyle.remote,
}) => TextSpan(
  children: [
    if (mark != null) ...[
      TextSpan(
        text: mark,
        style: TextStyle(color: markColor, fontWeight: FontWeight.w600),
      ),
      const TextSpan(text: ' · '),
    ],
    TextSpan(text: text),
  ],
);

/// A row in a player menu/panel: icon, label, value and optional check.
class PlayerMenuRow extends StatelessWidget {
  const PlayerMenuRow({
    super.key,
    required this.label,
    this.icon,
    this.value,
    this.selected = false,
    this.enabled = true,
    this.onTap,
    this.chevron = false,
    this.height = 36,
    this.subtitle,
    this.subtitleMark,
  });
  final String label;
  final IconData? icon;
  final String? value, subtitle;

  /// Stands out in front of [subtitle]; not on a television.
  final String? subtitleMark;
  final bool selected, enabled, chevron;
  final VoidCallback? onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (AppExperience.isTelevision(context)) {
      return TvPlayerMenuRow(
        label: label,
        icon: icon,
        value: value,
        subtitle: subtitle,
        selected: selected,
        enabled: enabled,
        chevron: chevron,
        onPressed: enabled ? onTap : null,
      );
    }
    final accent = PlayerStyle.accent(context);
    final color = enabled ? PlayerStyle.fg : PlayerStyle.muted;
    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      child: PlayerFocusRing(
        radius: 8,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          hoverColor: PlayerStyle.hover,
          onTap: enabled ? onTap : null,
          child: Container(
            constraints: BoxConstraints(
              minHeight: _phone(context) && onTap != null
                  ? math.max(height, touchTarget)
                  : height,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: selected
                ? BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  )
                : null,
            child: Row(
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 17,
                    color: enabled ? PlayerStyle.muted : color,
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: color, fontSize: 13.5),
                      ),
                      if (subtitle != null)
                        Text.rich(
                          markedText(subtitle!, mark: subtitleMark),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: PlayerStyle.muted,
                            fontSize: 11.5,
                          ),
                        ),
                    ],
                  ),
                ),
                if (value != null)
                  Flexible(
                    flex: 0,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 160),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          value!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: PlayerStyle.muted,
                            fontSize: 12,
                            fontFeatures: PlayerStyle.tabular,
                          ),
                        ),
                      ),
                    ),
                  ),
                if (selected)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Icon(Icons.check, size: 16, color: accent),
                  ),
                if (chevron)
                  const Padding(
                    padding: EdgeInsets.only(left: 4),
                    child: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: PlayerStyle.muted,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Section caption inside player panels.
class PlayerSectionLabel extends StatelessWidget {
  const PlayerSectionLabel(this.text, {super.key, this.trailing});
  final String text;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
    child: Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: PlayerStyle.muted,
              fontSize: AppExperience.isTelevision(context) ? 20 : 11.5,
            ),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

/// Segmented choice used for aspect ratio, zoom, fit and similar sets.
class PlayerChoiceWrap<T> extends StatelessWidget {
  const PlayerChoiceWrap({
    super.key,
    required this.options,
    required this.selected,
    required this.label,
    required this.onSelected,
  });
  final List<T> options;
  final T selected;
  final String Function(T) label;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    if (AppExperience.isTelevision(context)) {
      return TvPlayerChoiceWrap<T>(
        options: options,
        selected: selected,
        label: label,
        onSelected: onSelected,
      );
    }
    final accent = PlayerStyle.accent(context);
    final phone = _phone(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final option in options)
            Semantics(
              button: true,
              selected: option == selected,
              child: PlayerFocusRing(
                radius: 7,
                child: InkWell(
                  borderRadius: BorderRadius.circular(7),
                  onTap: () => onSelected(option),
                  child: Container(
                    constraints: phone
                        ? const BoxConstraints(
                            minWidth: touchTarget,
                            minHeight: touchTarget,
                          )
                        : null,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: option == selected
                          ? accent
                          : const Color(0x12FFFFFF),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Center(
                      widthFactor: 1,
                      heightFactor: 1,
                      child: Text(
                        label(option),
                        style: TextStyle(
                          fontSize: 12.5,
                          fontFeatures: PlayerStyle.tabular,
                          fontWeight: option == selected
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: option == selected
                              ? ShadTheme.of(
                                  context,
                                ).colorScheme.primaryForeground
                              : PlayerStyle.fg,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
