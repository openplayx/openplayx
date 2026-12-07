import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Arrow traversal that does not skip text fields.
///
/// Flutter looks for the next control among those in the same [Scrollable]. A
/// text field scrolls its own text, so it never counts as part of the form's
/// list and Down jumps over it to the next button. This policy stops at a field
/// that lies between the focused control and the one Flutter picked.
class TvTraversalPolicy extends ReadingOrderTraversalPolicy {
  TvTraversalPolicy() : super(requestFocusCallback: _request);

  // Set only while [inDirection] runs; focus requests happen synchronously.
  static ({
    FocusNode node,
    double gap,
    Rect from,
    TraversalDirection direction,
  })?
  _field;

  static void _request(
    FocusNode node, {
    ScrollPositionAlignmentPolicy? alignmentPolicy,
    double? alignment,
    Duration? duration,
    Curve? curve,
  }) {
    final field = _field;
    if (field != null &&
        field.gap < _gap(field.from, node.rect, field.direction)) {
      node = field.node;
    }
    FocusTraversalPolicy.defaultTraversalRequestFocusCallback(
      node,
      alignmentPolicy: alignmentPolicy,
      alignment: alignment,
      duration: duration,
      curve: curve,
    );
  }

  static double _gap(Rect from, Rect to, TraversalDirection direction) =>
      switch (direction) {
        TraversalDirection.down => to.top - from.bottom,
        TraversalDirection.up => from.top - to.bottom,
        TraversalDirection.right => to.left - from.right,
        TraversalDirection.left => from.left - to.right,
      };

  /// The list a control belongs to, which for a field is the one around it.
  static ScrollableState? _list(FocusNode node, Axis axis) {
    final context = node.context!;
    return Scrollable.maybeOf(
      context.findAncestorStateOfType<ShadInputState>()?.context ??
          context.findAncestorStateOfType<EditableTextState>()?.context ??
          context,
      axis: axis,
    );
  }

  @override
  bool inDirection(FocusNode currentNode, TraversalDirection direction) {
    final scope = currentNode.nearestScope;
    final focused = scope?.focusedChild;
    if (scope != null && focused?.context != null) {
      final axis = switch (direction) {
        TraversalDirection.up || TraversalDirection.down => Axis.vertical,
        _ => Axis.horizontal,
      };
      final from = focused!.rect;
      final list = _list(focused, axis);
      for (final node in scope.traversalDescendants) {
        final context = node.context;
        if (identical(node, focused) ||
            context?.findAncestorStateOfType<EditableTextState>() == null) {
          continue;
        }
        final to = node.rect;
        final gap = _gap(from, to, direction);
        final aligned = axis == Axis.vertical
            ? to.left < from.right && to.right > from.left
            : to.top < from.bottom && to.bottom > from.top;
        if (gap >= 0 &&
            aligned &&
            gap < (_field?.gap ?? double.infinity) &&
            _list(node, axis) == list) {
          _field = (node: node, gap: gap, from: from, direction: direction);
        }
      }
    }
    try {
      return super.inDirection(currentNode, direction);
    } finally {
      _field = null;
    }
  }
}
