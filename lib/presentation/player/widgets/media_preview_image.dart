import 'package:flutter/widgets.dart';

import '../../../capabilities/playback/controllers/media_preview_controller.dart';

/// One thumbnail, cut out of its sheet and scaled to [size].
class MediaPreviewImage extends StatelessWidget {
  const MediaPreviewImage({super.key, required this.frame, required this.size});
  final MediaPreviewFrame frame;
  final Size size;

  @override
  Widget build(BuildContext context) {
    final MediaPreviewFrame(:image, :source) = frame;
    final x = size.width / source.width, y = size.height / source.height;
    return ExcludeSemantics(
      child: SizedBox.fromSize(
        size: size,
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          child: Stack(
            alignment: Alignment.topLeft,
            children: [
              Positioned(
                left: -source.left * x,
                top: -source.top * y,
                width: image.width * x,
                height: image.height * y,
                // Keeps its own handle of the image, so the sheet may leave
                // the cache while it is on screen.
                child: RawImage(
                  image: image,
                  fit: BoxFit.fill,
                  filterQuality: FilterQuality.low,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A thumbnail between smaller ones of the times before and after it. The
/// places of missing ones stay empty, so nothing moves when they arrive.
class MediaPreviewStrip extends StatelessWidget {
  const MediaPreviewStrip({
    super.key,
    required this.size,
    this.before,
    this.frame,
    this.after,
  });

  /// Size of all three together.
  final Size size;
  final MediaPreviewFrame? before, frame, after;

  static const _beside = .6;

  /// Its width, in thumbnails.
  static const widths = 1 + 2 * _beside;

  @override
  Widget build(BuildContext context) {
    final width = size.width / widths;
    Widget place(String name, MediaPreviewFrame? frame, double scale) {
      final own = Size(width, size.height) * scale;
      return SizedBox.fromSize(
        size: own,
        child: frame == null
            ? null
            : MediaPreviewImage(
                key: Key('seek-preview-$name'),
                frame: frame,
                size: own,
              ),
      );
    }

    // A little space between them.
    const small = _beside - .04;
    return SizedBox.fromSize(
      size: size,
      child: Row(
        // Time runs to the right, as on the timeline.
        textDirection: TextDirection.ltr,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          place('before', before, small),
          place('image', frame, 1),
          place('after', after, small),
        ],
      ),
    );
  }
}
