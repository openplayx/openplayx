import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'scroll_steps.dart';

/// A part of the desktop player that scrolling works on.
///
/// It takes every wheel and trackpad event over [child], also while it does
/// nothing with them: neither what is around it nor a drag recognizer below
/// it (a seek bar, a slider) gets the fingers of a trackpad. Mouse and touch
/// drags are not affected.
class PlayerScrollRegion extends StatefulWidget {
  const PlayerScrollRegion({
    super.key,
    required this.onStep,
    required this.allowed,
    required this.scope,
    required this.now,
    required this.child,
    this.shiftSeeks = false,
    this.horizontal = false,
  });

  /// See [ScrollSteps.onStep].
  final void Function(Axis axis, int steps) onStep;

  /// Whether scrolling may do something now. A gesture made while it may not
  /// stays without effect until it is over.
  final bool Function() allowed;

  /// What the scrolling applies to, such as the media: a gesture does not go
  /// on in the next one.
  final Object? Function() scope;
  final DateTime Function() now;

  /// Both axes are the horizontal one: while Shift is held, or always. Which
  /// axis a system reports with Shift does not matter then.
  final bool shiftSeeks, horizontal;
  final Widget child;

  @override
  State<PlayerScrollRegion> createState() => _PlayerScrollRegionState();
}

class _PlayerScrollRegionState extends State<PlayerScrollRegion> {
  late final _steps = ScrollSteps(
    onStep: (axis, steps) => widget.onStep(axis, steps),
    now: () => widget.now(),
  );

  bool get _horizontal =>
      widget.horizontal ||
      widget.shiftSeeks && HardwareKeyboard.instance.isShiftPressed;

  void _signal(PointerSignalEvent event) {
    if (event is PointerScrollInertiaCancelEvent) return _steps.end();
    if (event is! PointerScrollEvent) return;
    GestureBinding.instance.pointerSignalResolver.register(event, (_) {
      if (!mounted) return;
      _steps.wheel(
        event.scrollDelta,
        units: WheelUnits.of(
          defaultTargetPlatform,
          View.of(context).devicePixelRatio,
        ),
        hasNotches: event.kind == PointerDeviceKind.mouse,
        horizontal: _horizontal,
        allowed: widget.allowed(),
        scope: widget.scope(),
      );
    });
  }

  void _trackpad(PointerEvent event) {
    switch (event) {
      case PointerPanZoomStartEvent():
        _steps.trackpadStart();
      case PointerPanZoomUpdateEvent():
        if (!mounted) return;
        _steps.trackpadMove(
          event.panDelta,
          scale: event.scale,
          rotation: event.rotation,
          horizontal: _horizontal,
          allowed: widget.allowed(),
          scope: widget.scope(),
        );
      case PointerPanZoomEndEvent():
        _steps.end();
      default:
    }
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerSignal: _signal,
    child: RawGestureDetector(
      excludeFromSemantics: true,
      gestures: {
        _TrackpadRecognizer:
            GestureRecognizerFactoryWithHandlers<_TrackpadRecognizer>(
              () => _TrackpadRecognizer(debugOwner: this),
              (recognizer) => recognizer.onEvent = _trackpad,
            ),
      },
      child: widget.child,
    ),
  );
}

/// Wins every trackpad gesture at once.
class _TrackpadRecognizer extends OneSequenceGestureRecognizer {
  _TrackpadRecognizer({super.debugOwner})
    : super(supportedDevices: const {PointerDeviceKind.trackpad});
  void Function(PointerEvent event)? onEvent;

  @override
  void addAllowedPointerPanZoom(PointerPanZoomStartEvent event) {
    super.addAllowedPointerPanZoom(event);
    startTrackingPointer(event.pointer, event.transform);
    resolve(GestureDisposition.accepted);
  }

  @override
  void handleEvent(PointerEvent event) {
    onEvent?.call(event);
    stopTrackingIfPointerNoLongerDown(event);
  }

  @override
  void didStopTrackingLastPointer(int pointer) {}

  @override
  String get debugDescription => 'trackpad scroll';
}
