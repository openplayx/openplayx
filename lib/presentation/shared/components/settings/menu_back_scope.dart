import 'package:flutter/widgets.dart';

/// Closes an open menu on Back (Menu on the Apple TV remote). Menus are
/// overlays, not routes, so Back would leave the page underneath instead.
class MenuBackScope extends StatelessWidget {
  const MenuBackScope({
    super.key,
    required this.open,
    required this.onClose,
    required this.child,
  });
  final bool open;
  final VoidCallback onClose;
  final Widget child;

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !open,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop && open) onClose();
    },
    child: child,
  );
}
