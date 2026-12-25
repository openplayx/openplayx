import 'package:flutter/widgets.dart';
// The platform interface lets the app adjust LG's video plugin.
// ignore: depend_on_referenced_packages
import 'package:video_player_platform_interface/video_player_platform_interface.dart';
import 'package:video_player_webos/video_player_webos.dart';

/// LG's video plugin with two corrections for this app.
class WebosVideoPlatform extends VideoPlayerWebOs {
  static double _scale = 1;

  /// Replaces the registered plugin before the first player is created.
  static void install() {
    final registered = VideoPlayerPlatform.instance;
    if (registered is VideoPlayerWebOs && registered is! WebosVideoPlatform) {
      VideoPlayerPlatform.instance = WebosVideoPlatform();
    }
  }

  /// How much the television canvas is enlarged at [context]. The canvas
  /// raises the pixel ratio of its MediaQuery by the same factor.
  static void updateScale(BuildContext context) => _scale =
      MediaQuery.devicePixelRatioOf(context) /
      View.of(context).devicePixelRatio;

  // The plugin rejects every volume, including the default one that
  // VideoPlayerController applies unawaited after opening a video.
  @override
  Future<void> setVolume(int textureId, double volume) async {}

  // The plugin reads the position in screen coordinates but the size in the
  // scaled canvas, so the video would not fill its area.
  @override
  Future<void> viewRect(int texId, double x, double y, double w, double h) =>
      super.viewRect(texId, x, y, w * _scale, h * _scale);
}
