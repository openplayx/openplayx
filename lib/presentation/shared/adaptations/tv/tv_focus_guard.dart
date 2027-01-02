import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'tv_action.dart';
import 'tv_text_input.dart';
import 'tv_traversal_policy.dart';

/// Controls around a page rather than in it (header buttons, the collapsed
/// navigation). [TvFocusGuard] never puts the remote there by itself; arrows
/// still reach them.
class TvPageChrome extends StatelessWidget {
  const TvPageChrome({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// The control a page opens on, where that is not its first one.
class TvDefaultFocus extends StatelessWidget {
  const TvDefaultFocus({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// Keeps a television remote usable on every page.
///
/// Pages opened without an autofocus control, controls that disappear while
/// focused and content that loads late all leave nothing focused; the guard
/// then focuses the page's main (or first) control; the X of a dialog only if
/// there is nothing else. The same happens when the focus ends up on a page
/// underneath. A control disabled while it works, and the one that opened
/// another page, get the focus back afterwards. Arrows leave text fields, and
/// scroll the page when there is no further control.
class TvFocusGuard extends StatefulWidget {
  const TvFocusGuard({super.key, required this.child});
  final Widget child;

  @override
  State<TvFocusGuard> createState() => _TvFocusGuardState();
}

class _TvFocusGuardState extends State<TvFocusGuard> {
  bool _checking = false;
  FocusNode? _previous;
  Route<dynamic>? _route;

  /// The control last used on each page.
  final _used = Expando<FocusNode>();

  /// Gets the focus back once it can take it, unless the viewer moves on.
  FocusNode? _restore;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_focusChanged);
    FocusManager.instance.addEarlyKeyEventHandler(_keyPressed);
    _watch();
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_focusChanged);
    FocusManager.instance.removeEarlyKeyEventHandler(_keyPressed);
    super.dispose();
  }

  KeyEventResult _keyPressed(KeyEvent event) {
    if (event is KeyDownEvent) _restore = null;
    return KeyEventResult.ignored;
  }

  /// Whether no control on the page holds the focus, only the page itself, a
  /// page underneath or nothing at all.
  static bool get _lost {
    final focus = FocusManager.instance.primaryFocus;
    final context = focus?.context;
    return focus is FocusScopeNode ||
        context == null ||
        !context.mounted ||
        !_onCurrentPage(context);
  }

  static bool _inChrome(BuildContext context) =>
      context.findAncestorWidgetOfExactType<TvPageChrome>() != null;

  /// The X in the corner of a dialog. Back does the same on a remote.
  static bool _closesDialog(BuildContext context) {
    final button = context.findAncestorWidgetOfExactType<ShadIconButton>();
    if (button == null) return false;
    final dialog = context.findAncestorWidgetOfExactType<ShadDialog>();
    final icon = button.icon;
    return dialog != null &&
        icon is Icon &&
        icon.icon ==
            (dialog.closeIconData ??
                ShadTheme.of(context).primaryDialogTheme.closeIconData ??
                LucideIcons.x);
  }

  void _focusChanged() {
    final previous = _previous;
    final focus = FocusManager.instance.primaryFocus;
    if (identical(focus, previous)) return;
    _previous = focus;
    if ((previous?.context?.mounted ?? false) &&
        previous is! FocusScopeNode &&
        !previous!.canRequestFocus &&
        _onCurrentPage(previous.context!)) {
      _restore = previous;
    }
    if (!_lost) {
      final context = focus!.context!;
      final route = ModalRoute.of(context);
      if (route != null && !_inChrome(context)) {
        _used[route] = focus;
      } else if (route != null && !identical(route, _route)) {
        // Back on a page whose rows are still disabled, so only its header
        // could take the focus.
        final used = _used[route];
        if (used != null && !used.canRequestFocus) _restore = used;
      }
      _route = route;
    }
    if (_lost || _restore != null) {
      _watch();
      WidgetsBinding.instance.scheduleFrame();
    }
  }

  bool _giveBack() {
    final node = _restore;
    final context = node?.context;
    if (context == null || !context.mounted) {
      _restore = null;
      return false;
    }
    if (!node!.canRequestFocus || !_onCurrentPage(context)) return false;
    _restore = null;
    node.requestFocus();
    TvTraversalPolicy.keepKeyboardClosed(node);
    return true;
  }

  /// Looks again after each frame until something is focused. Late content
  /// always draws a frame, so this needs no timer.
  void _watch() {
    if (_checking) return;
    _checking = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Let autofocus requests made during this frame win.
      scheduleMicrotask(() {
        _checking = false;
        if (!mounted || _giveBack()) return;
        if (_lost && !_recover(chrome: false) || _restore != null) _watch();
      });
    });
  }

  /// Below every route that is on top of its navigator.
  static bool _onCurrentPage(BuildContext context) {
    BuildContext? at = context;
    while (at != null) {
      final route = ModalRoute.of(at);
      if (route == null) return true;
      if (!route.isCurrent) return false;
      at = route.navigator?.context;
    }
    return true;
  }

  bool _recover({required bool chrome}) {
    final scope = FocusManager.instance.primaryFocus;
    final root =
        scope is FocusScopeNode &&
            (scope.context?.mounted ?? false) &&
            _onCurrentPage(scope.context!)
        ? scope
        : FocusManager.instance.rootScope;
    FocusNode? first, main, remembered, around, field;
    Rect? firstAt;
    for (final node in root.traversalDescendants) {
      final context = node.context;
      if (node is FocusScopeNode || context == null || !context.mounted) {
        continue;
      }
      final box = context.findRenderObject();
      if (box is! RenderBox ||
          !box.attached ||
          !box.hasSize ||
          box.size.isEmpty ||
          !_onCurrentPage(context)) {
        continue;
      }
      final chosen =
          context.findAncestorWidgetOfExactType<TvDefaultFocus>() != null;
      if (!chosen && (_inChrome(context) || _closesDialog(context))) {
        around ??= node;
        continue;
      }
      // A page shown again continues where the viewer left it.
      final route = ModalRoute.of(context);
      if (route != null && identical(_used[route], node)) remembered = node;
      if (chosen ||
          (context.findAncestorWidgetOfExactType<TvAction>()?.autofocus ??
              false)) {
        main ??= node;
      }
      // A field opens the keyboard over the page. Nobody asked for that when
      // the focus only moves because a control went away.
      if (!chosen &&
          identical(route, _route) &&
          context.findAncestorStateOfType<EditableTextState>() != null) {
        field ??= node;
        continue;
      }
      final at = TvTraversalPolicy.rectOf(node);
      if (firstAt == null ||
          (TvTraversalPolicy.sameLine(at, firstAt)
              ? at.left < firstAt.left
              : at.top < firstAt.top)) {
        first = node;
        firstAt = at;
      }
    }
    final target =
        remembered ?? main ?? first ?? field ?? (chrome ? around : null);
    if (target == null) return false;
    target.requestFocus();
    // Done on the keyboard ends here too: the field gets the focus back, and
    // opening the keyboard again would never let the viewer out of it.
    TvTraversalPolicy.keepKeyboardClosed(target);
    return true;
  }

  static final _directions = {
    LogicalKeyboardKey.arrowUp: TraversalDirection.up,
    LogicalKeyboardKey.arrowDown: TraversalDirection.down,
    LogicalKeyboardKey.arrowLeft: TraversalDirection.left,
    LogicalKeyboardKey.arrowRight: TraversalDirection.right,
  };

  KeyEventResult _onKey(FocusNode _, KeyEvent event) {
    final direction = _directions[event.logicalKey];
    if (direction == null) return KeyEventResult.ignored;
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    if (_lost) {
      if (_scroll(direction)) return KeyEventResult.handled;
      _recover(chrome: true);
      return KeyEventResult.handled;
    }
    if (!TvTraversalPolicy.move(
      FocusManager.instance.primaryFocus!,
      direction,
    )) {
      _scroll(direction);
    }
    return KeyEventResult.handled;
  }

  /// Text below or above the last control, or a page with only text.
  bool _scroll(TraversalDirection direction) {
    final down = direction == TraversalDirection.down;
    if (!down && direction != TraversalDirection.up) return false;
    final context = FocusManager.instance.primaryFocus?.context;
    if (context == null) return false;
    var scrollable = Scrollable.maybeOf(context, axis: Axis.vertical);
    if (scrollable == null) {
      void visit(Element element) {
        if (scrollable != null) return;
        if (element is StatefulElement && element.state is ScrollableState) {
          final state = element.state as ScrollableState;
          if (axisDirectionToAxis(state.axisDirection) == Axis.vertical &&
              _onCurrentPage(element)) {
            scrollable = state;
            return;
          }
        }
        element.visitChildren(visit);
      }

      // A focused header button is beside the page's list, not around it.
      final page = _lost ? context : ModalRoute.of(context)?.subtreeContext;
      (page as Element?)?.visitChildren(visit);
    }
    final position = scrollable?.position;
    if (position == null || !position.hasContentDimensions) return false;
    final forward = down == (position.axisDirection == AxisDirection.down);
    final target =
        (position.pixels + position.viewportDimension * (forward ? .6 : -.6))
            .clamp(position.minScrollExtent, position.maxScrollExtent);
    if ((target - position.pixels).abs() < 1) return false;
    unawaited(
      position.animateTo(
        target,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      ),
    );
    return true;
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onKeyEvent: _onKey,
    child: FocusTraversalGroup(
      policy: TvTraversalPolicy.instance,
      child: TvTextInput(child: widget.child),
    ),
  );
}
