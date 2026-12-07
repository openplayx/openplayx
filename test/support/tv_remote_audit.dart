import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shell/navigation/app_navigation.dart';

const _arrows = [
  LogicalKeyboardKey.arrowDown,
  LogicalKeyboardKey.arrowUp,
  LogicalKeyboardKey.arrowRight,
  LogicalKeyboardKey.arrowLeft,
];

/// Walks the page on screen the way a television viewer does, with nothing but
/// the remote's arrows, and reports what the remote cannot use.
class TvRemoteAudit {
  TvRemoteAudit(this.tester);
  final WidgetTester tester;

  Future<void> settle() async {
    // Pages may show an endless spinner, so this never waits for idle.
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> press(LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await settle();
  }

  static bool _current(BuildContext context) {
    BuildContext? at = context;
    while (at != null) {
      final route = ModalRoute.of(at);
      if (route == null) return true;
      if (!route.isCurrent) return false;
      at = route.navigator?.context;
    }
    return true;
  }

  static bool inNavigation(FocusNode node) =>
      node.context?.findAncestorWidgetOfExactType<TvNavigation>() != null;

  /// Everything on the current page that takes remote focus.
  List<FocusNode> targets() => [
    for (final node in FocusManager.instance.rootScope.descendants)
      if (node is! FocusScopeNode &&
          node.canRequestFocus &&
          !node.skipTraversal &&
          (node.context?.mounted ?? false) &&
          node.context!.findRenderObject() is RenderBox &&
          !inNavigation(node) &&
          _current(node.context!))
        node,
  ];

  /// The route on top, across nested navigators and dialogs.
  Route<dynamic>? get route {
    Route<dynamic>? found;
    for (final node in targets()) {
      found = ModalRoute.of(node.context!) ?? found;
    }
    return found;
  }

  Future<void> menu() async {
    await tester.binding.handlePopRoute();
    await settle();
  }

  FocusNode? get focused {
    final node = FocusManager.instance.primaryFocus;
    return node == null || node is FocusScopeNode || node.context == null
        ? null
        : node;
  }

  static String describe(FocusNode? node) {
    if (node == null) return '<nothing>';
    final context = node.context;
    if (context == null || !context.mounted) return '<detached>';
    final action = context.findAncestorWidgetOfExactType<TvAction>();
    final texts = <String>[];
    void visit(Element element) {
      final widget = element.widget;
      if (widget is Text && widget.data != null) texts.add(widget.data!);
      if (widget is Icon) texts.add('icon:${widget.icon?.codePoint}');
      element.visitChildren(visit);
    }

    context.visitChildElements(visit);
    final tooltip = context.findAncestorWidgetOfExactType<Tooltip>()?.message;
    return [
      ?action?.key?.toString(),
      ?tooltip,
      if (context.findAncestorStateOfType<EditableTextState>() != null) 'field',
      texts.take(3).join('/'),
    ].join(' ');
  }

  void _checkVisible(FocusNode node, List<String> problems) {
    final box = node.context?.findRenderObject();
    if (!node.hasPrimaryFocus || box is! RenderBox || !box.attached) return;
    final at = box.localToGlobal(box.size.center(Offset.zero));
    final size = tester.view.physicalSize / tester.view.devicePixelRatio;
    if (!(Offset.zero & size).contains(at)) {
      problems.add('focused off screen: ${describe(node)} at $at');
    }
  }

  /// Problems on the page on screen; empty when the remote can use all of it.
  Future<List<String>> page() async {
    final problems = <String>[];
    final all = targets();
    if (all.isEmpty) return ['no remote target at all'];
    final start = focused;
    if (start == null || !all.contains(start)) {
      problems.add('initial focus is ${describe(start)}');
    }
    // Like a viewer whose page shows no focus: the first press must find it.
    for (final arrow in _arrows) {
      if (focused == null) await press(arrow);
    }
    final first = focused;
    if (first == null) return [...problems, 'arrows never find a control'];
    final seen = <FocusNode>{first};
    final labels = {describe(first)};
    final queue = [first];
    while (queue.isNotEmpty && seen.length < 150) {
      final from = queue.removeLast();
      var moved = false;
      for (final arrow in _arrows) {
        if (from.context == null || !from.context!.mounted) {
          moved = true;
          break;
        }
        from.requestFocus();
        await settle();
        await press(arrow);
        final to = focused;
        if (to != null && !identical(to, from)) _checkVisible(to, problems);
        if (to == null) {
          problems.add('${arrow.keyLabel} on ${describe(from)} loses focus');
          continue;
        }
        if (!identical(to, from)) moved = true;
        if (inNavigation(to)) continue;
        labels.add(describe(to));
        if (seen.add(to)) queue.add(to);
      }
      if (!moved && (from.context?.mounted ?? false) && targets().length > 1) {
        problems.add('${describe(from)} traps the remote');
      }
    }
    // Lists rebuild rows that scroll away and return, with new focus nodes.
    for (final node in targets()) {
      if (!seen.contains(node) && !labels.contains(describe(node))) {
        problems.add('unreachable: ${describe(node)}');
      }
    }
    // Controls a finger can press and a remote cannot focus.
    for (final element in find.byType(GestureDetector).evaluate()) {
      final widget = element.widget as GestureDetector;
      if (widget.onTap == null || !_current(element)) continue;
      final box = element.renderObject;
      if (box is! RenderBox || !box.hasSize || box.size.isEmpty) continue;
      final owner = Focus.maybeOf(element, scopeOk: true);
      var inside = false;
      void visit(Element child) {
        if (child.widget is Focus) inside = true;
        if (!inside) child.visitChildren(visit);
      }

      element.visitChildren(visit);
      if (owner is FocusScopeNode && !inside) {
        final texts = <String>[];
        void text(Element child) {
          if (child.widget case Text(:final data?)) texts.add(data);
          child.visitChildren(text);
        }

        element.visitChildren(text);
        problems.add(
          'tap only: ${widget.key ?? ''} ${texts.take(2).join('/')}',
        );
      }
    }
    if (start != null && start.context != null && start.context!.mounted) {
      start.requestFocus();
      await settle();
    }
    return problems;
  }
}
