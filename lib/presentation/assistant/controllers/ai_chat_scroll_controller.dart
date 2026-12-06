import 'package:flutter/widgets.dart';

/// Follows streaming layout changes before paint, so a frame never shows the
/// new message height at the previous frame's scroll offset.
class AiChatScrollController extends ScrollController {
  AiChatScrollController({required this.shouldFollow});

  final bool Function() shouldFollow;

  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) => _AiChatScrollPosition(
    physics: physics,
    context: context,
    oldPosition: oldPosition,
    shouldFollow: shouldFollow,
  );
}

class _AiChatScrollPosition extends ScrollPositionWithSingleContext {
  _AiChatScrollPosition({
    required super.physics,
    required super.context,
    super.oldPosition,
    required this.shouldFollow,
  });

  final bool Function() shouldFollow;

  @override
  bool correctForNewDimensions(
    ScrollMetrics oldPosition,
    ScrollMetrics newPosition,
  ) {
    // Drags, flings and explicit scroll animations retain normal physics.
    if (shouldFollow() && !isScrollingNotifier.value) {
      if (pixels != newPosition.maxScrollExtent) {
        correctPixels(newPosition.maxScrollExtent);
        return false;
      }
      return true;
    }
    return super.correctForNewDimensions(oldPosition, newPosition);
  }
}
