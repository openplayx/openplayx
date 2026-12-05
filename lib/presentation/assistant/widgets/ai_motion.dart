import 'package:flutter/widgets.dart';

import '../../shared/foundations/tokens/app_motion.dart';

/// Shared timing for chat interactions. Curves are monotonic to keep text and
/// controls steady, without overshoot or a bounce at the end.
abstract final class AiMotion {
  static const enter = Duration(milliseconds: 180);
  static const resize = Duration(milliseconds: 220);
  static const feedback = Duration(milliseconds: 120);
  static const settle = Cubic(0.22, 1, 0.36, 1);
  static const change = Cubic(0.4, 0, 0.2, 1);
}

/// Paint-only entrance: reserves the final height immediately so streaming
/// text and scroll following never compete with an animated message height.
class AiMessageEntrance extends StatelessWidget {
  const AiMessageEntrance({
    super.key,
    required this.animate,
    required this.child,
  });
  final bool animate;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: animate ? 0 : 1, end: 1),
      duration: AppMotion.duration(context, AiMotion.enter),
      curve: AiMotion.settle,
      child: child,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 6 * (1 - value)),
          child: child,
        ),
      ),
    );
  }
}
