import 'dart:convert';

import 'package:openplayx_media/openplayx_media.dart';

import 'player_engines.dart';

/// How the current video is really being decoded, plus its technical format.
/// Holds no title, file name, path or URL. Null while no video is playing yet
/// and for audio, including audio files with cover art.
Future<Map<String, Object>?> readVideoDecoding(PlayerBackend backend) async {
  final size = backend.value.videoSize;
  if (size == null || size.isEmpty) return null;
  PlayerStats? stats;
  try {
    stats = await backend.getStats();
  } catch (_) {
    // An engine without statistics still counts, as an unknown decoder.
  }
  final result = <String, Object>{
    'playback_engine': playbackEngineName(backend),
    'decode_mode': switch (stats?.hardwareDecoding) {
      true => 'hardware',
      false => 'software',
      null => 'unknown',
    },
    'hardware_decoder': ?stats?.hardwareDecoder,
    'software_reason': ?stats?.softwareDecodingReason,
    'dynamic_range': switch (backend.value.videoOutput.source) {
      'SDR' => 'sdr',
      'HDR10' => 'hdr10',
      'HDR10+' => 'hdr10_plus',
      'HLG' => 'hlg',
      'Dolby Vision' => 'dolby_vision',
      _ => 'unknown',
    },
    'video_width': size.width.round(),
    'video_height': size.height.round(),
  };
  final getProperty = mpvProperties(backend);
  if (getProperty == null) {
    try {
      final info = await backend.getMediaInfo();
      final track = info.tracks.where((t) => t.type == 'video').firstOrNull;
      result.addAll({
        'video_codec': ?track?.codec?.trim(),
        if ((track?.bitrate ?? 0) > 0)
          'video_bitrate_kbps': track!.bitrate! ~/ 1000,
      });
    } catch (_) {
      // Media details are optional.
    }
    return result;
  }
  Future<Object?> json(String name) async {
    try {
      return jsonDecode(await getProperty(name));
    } catch (_) {
      return null;
    }
  }

  final format = mpvVideoFormat(
    await json('track-list'),
    await json('video-params'),
  );
  if (format == null) return null;
  result.addAll(format);
  try {
    // FFmpeg lists aliases, e.g. `mov,mp4,m4a,3gp,3g2,mj2`.
    final container = (await getProperty('file-format')).split(',').first;
    if (container.isNotEmpty) result['container'] = container;
  } catch (_) {
    // The container is optional.
  }
  return result;
}

/// Reads a property of the libmpv that plays now; null for other engines.
Future<String> Function(String)? mpvProperties(PlayerBackend backend) =>
    switch (backend) {
      RoutedPlayerBackend(:final inner?) => mpvProperties(inner),
      MpvBackend() => backend.getProperty,
      MacOSMpvBackend() => backend.getProperty,
      _ => null,
    };

/// Format of the selected video track from mpv's `track-list` and
/// `video-params`; null when the selected track is only a cover image.
Map<String, Object>? mpvVideoFormat(Object? tracks, Object? params) {
  final track = tracks is List
      ? tracks
            .whereType<Map<String, dynamic>>()
            .where((t) => t['type'] == 'video' && t['selected'] == true)
            .firstOrNull
      : null;
  if (track?['albumart'] == true || track?['image'] == true) return null;
  // With hardware frames `pixelformat` only names the API.
  final pixelFormat = params is Map
      ? params['hw-pixelformat'] ?? params['pixelformat']
      : null;
  final fps = track?['demux-fps'];
  final bitrate = track?['demux-bitrate'];
  return {
    if (track?['codec'] case final String codec) 'video_codec': codec,
    if (track?['codec-profile'] case final String profile)
      'video_profile': profile,
    // Absent from libmpv builds without our codec-level patch.
    if (track?['codec-level'] case final int level when level > 0)
      'video_level': level,
    if (fps is num && fps > 0) 'video_fps': (fps * 1000).round() / 1000,
    if (bitrate is num && bitrate > 0)
      'video_bitrate_kbps': (bitrate / 1000).round(),
    if (track?['dolby-vision-profile'] case final num profile)
      'dolby_vision_profile': profile,
    if (pixelFormat is String && pixelFormat.isNotEmpty) ...{
      'pixel_format': pixelFormat,
      // p010, yuv420p10, yuv422p12le...; nv12 is an 8-bit format.
      'video_bit_depth': int.parse(
        RegExp(r'p[024]?(10|12)(le|be)?$').firstMatch(pixelFormat)?[1] ?? '8',
      ),
    },
  };
}
