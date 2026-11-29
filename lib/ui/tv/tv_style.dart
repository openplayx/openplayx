import 'package:flutter/material.dart';

/// Television layout metrics. Colors come from the shared application theme.
abstract final class TvStyle {
  static const gutter = 48.0;
  static const radius = 16.0;
  static const canvasWidth = 1280.0;
}

/// A TV's reported pixel density must not change the size of its interface.
/// Keep the real aspect ratio, scale insets, and let Flutter map pointer input.
class TvViewport extends StatelessWidget {
  const TvViewport({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final scale = constraints.maxWidth / TvStyle.canvasWidth;
      final size = Size(TvStyle.canvasWidth, constraints.maxHeight / scale);
      final media = MediaQuery.of(context);
      return SizedBox(
        width: constraints.maxWidth,
        height: constraints.maxHeight,
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: MediaQuery(
              data: media.copyWith(
                size: size,
                devicePixelRatio: media.devicePixelRatio * scale,
                padding: media.padding / scale,
                viewPadding: media.viewPadding / scale,
                viewInsets: media.viewInsets / scale,
              ),
              child: child,
            ),
          ),
        ),
      );
    },
  );
}
