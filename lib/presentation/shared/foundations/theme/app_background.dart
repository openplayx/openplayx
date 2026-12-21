import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shares the app backdrop while letting each route paint its own opaque copy.
///
/// Every copy shows its part of the outermost one, so a gradient runs on
/// unbroken from a window title bar or side bar into the page.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, this.decoration, required this.child});

  final BoxDecoration? decoration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final backdrop =
        decoration ??
        context
            .dependOnInheritedWidgetOfExactType<_BackgroundScope>()
            ?.decoration ??
        BoxDecoration(color: ShadTheme.of(context).colorScheme.background);
    return _BackgroundScope(
      decoration: backdrop,
      child: _Backdrop(decoration: backdrop, child: child),
    );
  }
}

class _BackgroundScope extends InheritedWidget {
  const _BackgroundScope({required this.decoration, required super.child});

  final BoxDecoration decoration;

  @override
  bool updateShouldNotify(_BackgroundScope oldWidget) =>
      decoration != oldWidget.decoration;
}

class _Backdrop extends SingleChildRenderObjectWidget {
  const _Backdrop({required this.decoration, super.child});

  final BoxDecoration decoration;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderBackdrop(decoration);

  @override
  void updateRenderObject(BuildContext context, _RenderBackdrop renderObject) =>
      renderObject.decoration = decoration;
}

class _RenderBackdrop extends RenderProxyBox {
  _RenderBackdrop(this._decoration);

  BoxDecoration _decoration;
  set decoration(BoxDecoration value) {
    if (value == _decoration) return;
    _decoration = value;
    markNeedsPaint();
  }

  // Opaque, like any filled box.
  @override
  bool hitTestSelf(Offset position) => true;

  /// The outermost backdrop, in this box's coordinates. Only layout offsets
  /// count: a page keeps its final picture while a transition slides it.
  Rect get _whole {
    var rect = Offset.zero & size;
    var offset = Offset.zero;
    for (RenderObject node = this; node.parent != null; node = node.parent!) {
      if (node.parentData case final BoxParentData data) offset += data.offset;
      if (node.parent case final _RenderBackdrop outer) {
        rect = -offset & outer.size;
      }
    }
    return rect;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (!size.isEmpty) {
      final paint = Paint();
      if (_decoration.gradient case final gradient?) {
        paint.shader = gradient.createShader(_whole.shift(offset));
      } else {
        paint.color = _decoration.color!;
      }
      context.canvas.drawRect(offset & size, paint);
    }
    super.paint(context, offset);
  }
}
