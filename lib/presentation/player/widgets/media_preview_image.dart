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
