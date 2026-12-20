import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/adapters/video_decoding.dart';
import 'package:openplayx_playback/playback.dart';

import 'features/player/player_page_test.dart' show FakeBackend;

class _Backend extends FakeBackend {
  PlayerStats? stats;
  @override
  Future<PlayerStats?> getStats() async => stats;
  @override
  Future<PlayerMediaInfo> getMediaInfo() async => const PlayerMediaInfo(
    title: 'Private Movie',
    tracks: [PlayerTrackInfo(type: 'video', codec: 'hevc', bitrate: 8000000)],
  );
}

void main() {
  test('reports the actual decoder and no title', () async {
    final backend = _Backend();
    addTearDown(backend.dispose);
    backend.value = const PlayerSnapshot(status: PlaybackStatus.playing);
    expect(await readVideoDecoding(backend), isNull);
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.playing,
      videoSize: Size(3840, 2160),
      videoOutput: PlayerVideoOutput(source: 'HDR10+'),
    );
    final unknown = (await readVideoDecoding(backend))!;
    expect(unknown['decode_mode'], 'unknown');
    expect(unknown['dynamic_range'], 'hdr10_plus');
    expect(unknown['video_codec'], 'hevc');
    expect(unknown['video_bitrate_kbps'], 8000);
    expect(unknown['video_width'], 3840);
    expect(unknown.values, isNot(contains('Private Movie')));
    backend.stats = const PlayerStats(
      hardwareDecoding: false,
      softwareDecodingReason: 'codec_not_allowed',
    );
    final software = (await readVideoDecoding(backend))!;
    expect(software['decode_mode'], 'software');
    expect(software['software_reason'], 'codec_not_allowed');
    backend.stats = const PlayerStats(
      hardwareDecoding: true,
      hardwareDecoder: 'videotoolbox',
    );
    final hardware = (await readVideoDecoding(backend))!;
    expect(hardware['decode_mode'], 'hardware');
    expect(hardware['hardware_decoder'], 'videotoolbox');
  });

  test('reads the selected mpv track and ignores cover art', () {
    final track = {
      'type': 'video',
      'selected': true,
      'title': 'Private Movie',
      'codec': 'hevc',
      'codec-profile': 'Main 10',
      'codec-level': 153,
      'demux-fps': 23.976024,
      'demux-bitrate': 25000400,
    };
    expect(
      mpvVideoFormat(
        [
          {'type': 'video', 'selected': false, 'codec': 'mjpeg'},
          track,
        ],
        {'pixelformat': 'videotoolbox', 'hw-pixelformat': 'p010'},
      ),
      {
        'video_codec': 'hevc',
        'video_profile': 'Main 10',
        'video_level': 153,
        'video_fps': 23.976,
        'video_bitrate_kbps': 25000,
        'pixel_format': 'p010',
        'video_bit_depth': 10,
      },
    );
    expect(
      mpvVideoFormat([
        {...track, 'albumart': true},
      ], null),
      isNull,
    );
    for (final (format, depth) in [
      ('nv12', 8),
      ('yuv420p', 8),
      ('yuv420p10', 10),
      ('yuv422p12le', 12),
    ]) {
      expect(
        mpvVideoFormat(null, {'pixelformat': format})!['video_bit_depth'],
        depth,
        reason: format,
      );
    }
  });
}
