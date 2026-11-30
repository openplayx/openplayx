import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shares the app backdrop while letting each route paint its own opaque copy.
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
      child: DecoratedBox(decoration: backdrop, child: child),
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
