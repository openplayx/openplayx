import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../foundations/tokens/app_motion.dart';

/// The artwork and title at the top of a scrolling page. Coming back up to its
/// buttons shows all of it, not just the focused button.
class TvPageTop extends StatelessWidget {
  const TvPageTop({super.key, required this.child});
  final Widget child;

  static void _show(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // After the button itself was scrolled into view.
      scheduleMicrotask(() {
        if (!context.mounted) return;
        final position = Scrollable.maybeOf(
          context,
          axis: Axis.vertical,
        )?.position;
        if (position == null || position.pixels <= position.minScrollExtent) {
          return;
        }
        final duration = AppMotion.duration(context, AppMotion.feedback);
        if (duration == Duration.zero) {
          position.jumpTo(position.minScrollExtent);
          return;
        }
        unawaited(
          position.animateTo(
            position.minScrollExtent,
            duration: duration,
            curve: Curves.easeOut,
          ),
        );
      });
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onFocusChange: (focused) {
      if (focused) _show(context);
    },
    child: child,
  );
}
