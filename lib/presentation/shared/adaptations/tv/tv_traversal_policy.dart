import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Where the arrows of a television remote go.
///
/// Flutter prefers a control straight above or below the focused one, however
/// far away, and so jumps over anything standing to the side in between.
/// Sideways it leaves the line for whatever is nearest. Here:
///
/// * Up and Down go to the next line that has controls, then to the control
///   of that line closest to where the viewer is. A list is finished before
///   the controls around it get their turn.
/// * Left and Right stay on the line and stop at its end.
/// * The opposite arrow returns to where the viewer came from.
class TvTraversalPolicy extends ReadingOrderTraversalPolicy {
  TvTraversalPolicy();

  static final instance = TvTraversalPolicy();

  /// Moves from [node], whatever [FocusTraversalGroup]s are around it: those
  /// without a policy of their own would bring Flutter's rules back.
  static bool move(FocusNode node, TraversalDirection direction) =>
      instance.inDirection(node, direction);

  /// Call right after [FocusNode.requestFocus] when the viewer only arrives at
  /// [node]. A field would open the keyboard, which covers the page and takes
  /// the arrows, so nothing below the field could be reached. Select opens it.
  static void keepKeyboardClosed(FocusNode node) {
    final text = node.context?.findAncestorStateOfType<EditableTextState>();
    if (text == null) return;
    node.consumeKeyboardToken();
    // Flutter also opens it to place the caret in a field that has none, as
    // after filling the field in for the viewer.
    final controller = text.widget.controller;
    if (!controller.selection.isValid) {
      controller.selection = TextSelection.collapsed(
        offset: controller.text.length,
      );
    }
    // And to select the text, where the platform does that.
    if (text.widget.selectAllOnFocus) {
      scheduleMicrotask(() {
        if (node.hasPrimaryFocus) {
          unawaited(
            SystemChannels.textInput.invokeMethod<void>('TextInput.hide'),
          );
        }
      });
    }
  }

  /// The control each one was reached from, and the arrow back to it.
  static var _origins = Expando<(TraversalDirection, FocusNode)>();

  @override
  void invalidateScopeData(FocusScopeNode node) {
    super.invalidateScopeData(node);
    _origins = Expando();
  }

  /// What the viewer sees of a control. The node of a text field covers only
  /// its text, without the frame around it.
  static Rect rectOf(FocusNode node) {
    final box = _field(node)?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return node.rect;
    return MatrixUtils.transformRect(
      box.getTransformTo(null),
      Offset.zero & box.size,
    );
  }

  /// The whole text field around [node], if it is the text of one.
  static BuildContext? _field(FocusNode node) {
    final context = node.context;
    final text = context?.findAncestorStateOfType<EditableTextState>();
    if (text == null) return null;
    return context!.findAncestorStateOfType<ShadInputState>()?.context ??
        _decorator(context) ??
        text.context;
  }

  static BuildContext? _decorator(BuildContext context) {
    BuildContext? found;
    context.visitAncestorElements((element) {
      if (element.widget is InputDecorator) found = element;
      return found == null;
    });
    return found;
  }

  /// The list a control belongs to, which for a field is the one around it
  /// rather than the one scrolling its text.
  static ScrollableState? _list(FocusNode node, Axis axis) {
    return Scrollable.maybeOf(_field(node) ?? node.context!, axis: axis);
  }

  /// Whether a control is not scrolled out of its list.
  static bool _inWindow(FocusNode node, Rect rect) {
    final box = _list(node, Axis.vertical)?.context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return true;
    final window = MatrixUtils.transformRect(
      box.getTransformTo(null),
      Offset.zero & box.size,
    );
    return rect.center.dy >= window.top && rect.center.dy <= window.bottom;
  }

  static double _overlap(double a1, double a2, double b1, double b2) =>
      (a2 < b2 ? a2 : b2) - (a1 > b1 ? a1 : b1);

  /// Whether two controls stand next to each other.
  static bool sameLine(Rect a, Rect b) =>
      _overlap(a.top, a.bottom, b.top, b.bottom) * 2 >=
      (a.height < b.height ? a.height : b.height);

  static Map<FocusNode, Rect> _others(FocusScopeNode scope, FocusNode focused) {
    final around = focused.ancestors.toSet();
    final result = <FocusNode, Rect>{};
    for (final node in scope.traversalDescendants) {
      if (node is FocusScopeNode ||
          identical(node, focused) ||
          around.contains(node) ||
          !(node.context?.mounted ?? false)) {
        continue;
      }
      final box = node.context!.findRenderObject();
      if (box is! RenderBox || !box.attached || !box.hasSize) continue;
      final rect = rectOf(node);
      if (!rect.isEmpty) result[node] = rect;
    }
    return result;
  }

  @override
  bool inDirection(FocusNode currentNode, TraversalDirection direction) {
    final scope = currentNode.nearestScope;
    final focused = scope?.focusedChild;
    if (scope == null ||
        focused == null ||
        focused is FocusScopeNode ||
        focused.context == null) {
      return super.inDirection(currentNode, direction);
    }
    final from = rectOf(focused);
    final others = _others(scope, focused);
    final target = switch (direction) {
      TraversalDirection.up || TraversalDirection.down => _nextLine(
        focused,
        from,
        others,
        direction,
        loops:
            scope.directionalTraversalEdgeBehavior ==
            TraversalEdgeBehavior.closedLoop,
      ),
      TraversalDirection.left ||
      TraversalDirection.right => _alongLine(focused, from, others, direction),
    };
    if (target == null) return false;
    _origins[target] = (
      switch (direction) {
        TraversalDirection.up => TraversalDirection.down,
        TraversalDirection.down => TraversalDirection.up,
        TraversalDirection.left => TraversalDirection.right,
        TraversalDirection.right => TraversalDirection.left,
      },
      focused,
    );
    requestFocusCallback(
      target,
      alignmentPolicy:
          direction == TraversalDirection.up ||
              direction == TraversalDirection.left
          ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
          : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
    keepKeyboardClosed(target);
    return true;
  }

  FocusNode? _nextLine(
    FocusNode focused,
    Rect from,
    Map<FocusNode, Rect> others,
    TraversalDirection direction, {
    required bool loops,
  }) {
    final down = direction == TraversalDirection.down;
    final list = _list(focused, Axis.vertical);
    var ahead = [
      for (final MapEntry(key: node, value: rect) in others.entries)
        if (down
            ? rect.center.dy >= from.bottom - 1
            : rect.center.dy <= from.top + 1)
          node,
    ];
    if (ahead.isEmpty && loops) ahead = [...others.keys];
    if (ahead.isEmpty) return null;
    final inList = list == null
        ? const <FocusNode>[]
        : [
            for (final node in ahead)
              if (_list(node, Axis.vertical) == list) node,
          ];
    if (inList.isNotEmpty) {
      ahead = inList;
    } else {
      // Entering a list at what it shows, not at a row scrolled out of it.
      final shown = [
        for (final node in ahead)
          if (_inWindow(node, others[node]!)) node,
      ];
      if (shown.isNotEmpty) ahead = shown;
    }

    double edge(FocusNode node) =>
        down ? others[node]!.top : -others[node]!.bottom;
    final nearest = ahead.reduce((a, b) => edge(b) < edge(a) ? b : a);
    final line = [
      for (final node in ahead)
        if (sameLine(others[node]!, others[nearest]!)) node,
    ];
    if (_origins[focused] case (final back, final origin)
        when back == direction && line.contains(origin)) {
      return origin;
    }

    // Below something as wide as several controls, reading starts over.
    final covered = [
      for (final node in line)
        if (others[node]! case final rect
            when rect.left >= from.left - 1 && rect.right <= from.right + 1)
          node,
    ];
    if (covered.length > 1) {
      final rtl = Directionality.maybeOf(focused.context!) == TextDirection.rtl;
      return covered.reduce((a, b) {
        final (x, y) = (others[a]!, others[b]!);
        final before = rtl ? y.right > x.right : y.left < x.left;
        return before ? b : a;
      });
    }
    // Controls above or below come first, the closest edge otherwise.
    double aside(FocusNode node) {
      final rect = others[node]!;
      final overlap = _overlap(rect.left, rect.right, from.left, from.right);
      return overlap > 0
          ? (rect.center.dx - from.center.dx).abs() / 1e6
          : 1 - overlap;
    }

    return line.reduce((a, b) {
      final by = aside(b).compareTo(aside(a));
      return by < 0 || by == 0 && edge(b) < edge(a) ? b : a;
    });
  }

  FocusNode? _alongLine(
    FocusNode focused,
    Rect from,
    Map<FocusNode, Rect> others,
    TraversalDirection direction,
  ) {
    final right = direction == TraversalDirection.right;
    // Buttons inside a field, such as the one revealing a password, are
    // beside its text.
    final text = focused.rect;
    double gap(FocusNode node) => right
        ? others[node]!.left - text.right
        : text.left - others[node]!.right;
    var ahead = [
      for (final MapEntry(key: node, value: rect) in others.entries)
        if (sameLine(rect, from) &&
            (right
                ? rect.center.dx >= text.right - 1
                : rect.center.dx <= text.left + 1) &&
            _inWindow(node, rect))
          node,
    ];
    final list = _list(focused, Axis.horizontal);
    if (list != null) {
      final inList = [
        for (final node in ahead)
          if (_list(node, Axis.horizontal) == list) node,
      ];
      if (inList.isNotEmpty) ahead = inList;
    }
    if (ahead.isEmpty) return null;
    double off(FocusNode node) =>
        (others[node]!.center.dy - from.center.dy).abs();
    return ahead.reduce((a, b) {
      final by = (gap(b) - gap(a)).abs() <= 1 ? 0.0 : gap(b) - gap(a);
      return by < 0 || by == 0 && off(b) < off(a) ? b : a;
    });
  }
}
