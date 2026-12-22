import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show EdgeInsets;

/// How the video is placed in the player area (design §5.4).
enum VideoFitMode {
  /// Whole picture visible, letterboxed (VLC "best fit").
  fit,

  /// Fills the area; edges outside it are cropped.
  fill,

  /// One video pixel per logical pixel, centred.
  original,
}

/// Forced display aspect ratios, VLC's list. Null means the source ratio.
const videoAspectRatios = <double?>[
  null,
  16 / 9,
  4 / 3,
  1,
  16 / 10,
  2.21,
  2.35,
  2.39,
  5 / 4,
];

const videoAspectLabels = [
  null,
  '16:9',
  '4:3',
  '1:1',
  '16:10',
  '2.21:1',
  '2.35:1',
  '2.39:1',
  '5:4',
];

/// VLC zoom steps relative to the fitted size.
const videoZoomSteps = [0.25, 0.5, 1.0, 2.0];

@immutable
class VideoFrameSettings {
  const VideoFrameSettings({
    this.mode = VideoFitMode.fit,
    this.aspectIndex = 0,
    this.zoom = 1,
  });
  final VideoFitMode mode;

  /// Index into [videoAspectRatios].
  final int aspectIndex;

  /// Extra scale on top of [mode]: VLC zoom steps or a pinch value.
  final double zoom;

  double? get aspect => videoAspectRatios[aspectIndex];
  bool get isDefault =>
      mode == VideoFitMode.fit && aspectIndex == 0 && zoom == 1;

  VideoFrameSettings copyWith({
    VideoFitMode? mode,
    int? aspectIndex,
    double? zoom,
  }) => VideoFrameSettings(
    mode: mode ?? this.mode,
    aspectIndex: aspectIndex ?? this.aspectIndex,
    zoom: zoom ?? this.zoom,
  );

  @override
  bool operator ==(Object other) =>
      other is VideoFrameSettings &&
      other.mode == mode &&
      other.aspectIndex == aspectIndex &&
      other.zoom == zoom;

  @override
  int get hashCode => Object.hash(mode, aspectIndex, zoom);
}

/// Where the video surface goes: [size] is the box the native view fills
/// with the source aspect ratio (it letterboxes inside its box), and
/// [scaleX]/[scaleY] stretch that box to a forced display ratio.
@immutable
class VideoLayout {
  const VideoLayout(this.size, {this.scaleX = 1, this.scaleY = 1});
  final Size size;
  final double scaleX, scaleY;

  @override
  bool operator ==(Object other) =>
      other is VideoLayout &&
      other.size == size &&
      other.scaleX == scaleX &&
      other.scaleY == scaleY;

  @override
  int get hashCode => Object.hash(size, scaleX, scaleY);

  @override
  String toString() => 'VideoLayout($size, ×$scaleX, ×$scaleY)';
}

/// Center the portrait picture in the screen, leaving symmetric room for
/// the top and bottom controls. Unknown video dimensions use 16:9.
/// Transient empty or unbounded layout constraints remain safe.
Rect portraitVideoRect(Size screen, double top, Size? video) {
  final ratio = video == null || video.isEmpty || !video.isFinite
      ? 16 / 9
      : video.width / video.height;
  final width = screen.width.isFinite ? math.max(0.0, screen.width) : 0.0;
  final maxHeight = screen.height.isFinite
      ? math.max(0.0, screen.height - 2 * top)
      : double.infinity;
  final height = (width / ratio).clamp(0.0, maxHeight);
  final y = screen.height.isFinite
      ? math.max(0.0, (screen.height - height) / 2)
      : top;
  return Rect.fromLTWH(0, y, width, height);
}

/// Computes the video box for [area]. Without a known video size the view
/// simply fills the area and letterboxes itself.
VideoLayout layoutVideo(Size area, Size? video, VideoFrameSettings settings) {
  if (video == null ||
      video.isEmpty ||
      area.isEmpty ||
      (settings.isDefault && settings.mode == VideoFitMode.fit)) {
    return VideoLayout(area);
  }
  final source = video.width / video.height;
  final display = settings.aspect ?? source;
  // Size the box at the display ratio first, then express it as a box with
  // the source ratio plus a horizontal stretch.
  Size shown;
  switch (settings.mode) {
    case VideoFitMode.fit:
      shown = _fitted(area, display, cover: false);
    case VideoFitMode.fill:
      shown = _fitted(area, display, cover: true);
    case VideoFitMode.original:
      shown = Size(video.height * display, video.height);
  }
  shown = shown * settings.zoom;
  final box = Size(shown.height * source, shown.height);
  return VideoLayout(box, scaleX: shown.width / box.width);
}

Size _fitted(Size area, double ratio, {required bool cover}) {
  final areaRatio = area.width / area.height;
  final widthBound = cover ? areaRatio < ratio : areaRatio > ratio;
  return widthBound
      ? Size(area.height * ratio, area.height)
      : Size(area.width, area.width / ratio);
}

/// Next VLC zoom step after [zoom] (wrapping), backwards with [reverse].
double nextZoomStep(double zoom, {bool reverse = false}) {
  var index = videoZoomSteps.indexWhere((step) => (step - zoom).abs() < 1e-6);
  if (index < 0) index = videoZoomSteps.indexOf(1);
  final length = videoZoomSteps.length;
  return videoZoomSteps[(index + (reverse ? length - 1 : 1)) % length];
}

/// Clamps a pinch zoom to a useful range.
double clampPinchZoom(double zoom) => math.min(4, math.max(0.25, zoom));

/// Share of the picture kept free for subtitles, at their normal size and
/// at most. The players draw them and report no position, so this allows for
/// two lines and their margin at the bottom of the picture.
const _subtitleShare = 0.2, _maxSubtitleShare = 0.4;

/// Where short messages may be drawn over a [screen] that shows the video in
/// [frame]: inside the system [insets], below the top controls and clear of
/// the subtitles, which turn and shrink with the picture.
Rect osdArea({
  required Size screen,
  required Rect frame,
  required Size? video,
  required VideoFrameSettings settings,
  required int quarterTurns,
  required double subtitleScale,
  required EdgeInsets insets,
}) {
  final area = quarterTurns.isOdd ? frame.size.flipped : frame.size;
  final layout = layoutVideo(area, video, settings);
  var picture = layout.size.height * layout.scaleY;
  if (settings.isDefault && video != null && !video.isEmpty && !area.isEmpty) {
    picture = _fitted(area, video.width / video.height, cover: false).height;
  }
  picture = math.min(picture, area.height);
  final share = (_subtitleShare * subtitleScale).clamp(
    _subtitleShare,
    _maxSubtitleShare,
  );
  // From the subtitles to the edge of the frame they sit at.
  final strip = (area.height - picture) / 2 + picture * share;

  var left = insets.left + 16, right = screen.width - insets.right - 16;
  var top = insets.top + 64, bottom = screen.height - insets.bottom - 16;
  switch (quarterTurns % 4) {
    case 0:
      bottom = math.min(bottom, frame.bottom - strip);
    case 1:
      left = math.max(left, frame.left + strip);
    case 2:
      top = math.max(top, frame.top + strip);
    case 3:
      right = math.min(right, frame.right - strip);
  }
  // Short windows give up the distance to the top controls first.
  const height = 56.0;
  if (quarterTurns % 4 != 2 && bottom - top < height) {
    top = math.max(insets.top + 8, bottom - height);
  }
  return Rect.fromLTRB(left, top, math.max(left, right), math.max(top, bottom));
}
