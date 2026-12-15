import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/adapters/smart_tv_player_backend.dart';
import 'package:openplayx/capabilities/playback/adapters/tizen_subtitles.dart';
import 'package:openplayx_ffmpeg/openplayx_ffmpeg.dart';
import 'package:openplayx_media/openplayx_media.dart';
import 'package:video_player/video_player.dart' show VideoPlayerController;
// The video_player platform interface supplies the test replacement for native video.
// ignore: depend_on_referenced_packages
import 'package:video_player_platform_interface/video_player_platform_interface.dart';

class _VideoPlatform extends VideoPlayerPlatform {
  late StreamController<VideoEvent> events;
  final inputs = <DataSource>[];
  final disposed = <int>[];
  Duration position = Duration.zero;
  double volume = 1;
  String? audioTrack;
  bool fail = false;

  @override
  Future<void> init() async {}

  @override
  Future<int?> createWithOptions(VideoCreationOptions options) async {
    inputs.add(options.dataSource);
    events = StreamController<VideoEvent>();
    return inputs.length;
  }

  @override
  Stream<VideoEvent> videoEventsFor(int playerId) {
    if (fail) {
      events.addError(
        PlatformException(code: 'video', message: 'decoder unavailable'),
      );
    } else {
      events.add(
        VideoEvent(
          eventType: VideoEventType.initialized,
          duration: const Duration(minutes: 1),
          size: const Size(1280, 720),
        ),
      );
    }
    return events.stream;
  }

  @override
  Future<void> dispose(int playerId) async {
    disposed.add(playerId);
    await events.close();
  }

  @override
  Future<void> play(int playerId) async {}

  @override
  Future<void> pause(int playerId) async {}

  @override
  Future<void> seekTo(int playerId, Duration value) async => position = value;

  @override
  Future<Duration> getPosition(int playerId) async => position;

  @override
  Future<void> setLooping(int playerId, bool looping) async {}

  @override
  Future<void> setPlaybackSpeed(int playerId, double rate) async {}

  @override
  Future<void> setVolume(int playerId, double value) async => volume = value;

  @override
  bool isAudioTrackSupportAvailable() => true;

  @override
  Future<List<VideoAudioTrack>> getAudioTracks(int playerId) async => const [
    VideoAudioTrack(
      id: 'track-9',
      label: null,
      language: 'fr',
      isSelected: false,
    ),
  ];

  @override
  Future<void> selectAudioTrack(int playerId, String trackId) async =>
      audioTrack = trackId;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('TV backend maps plugin state and replaces the active player', () async {
    final original = VideoPlayerPlatform.instance;
    final platform = _VideoPlatform();
    VideoPlayerPlatform.instance = platform;
    final backend = SmartTvPlayerBackend();
    addTearDown(() async {
      await backend.close();
      VideoPlayerPlatform.instance = original;
    });

    final remote = Uri.parse('https://example.test/movie.mp4');
    await backend.open(remote);
    expect(platform.inputs.single.uri, remote.toString());
    expect(backend.value.status, PlaybackStatus.paused);
    expect(backend.value.duration, const Duration(minutes: 1));
    expect(backend.value.videoSize, const Size(1280, 720));

    await backend.play();
    expect(backend.value.status, PlaybackStatus.playing);
    await backend.setSpeed(1.5);
    expect(backend.value.speed, 1.5);
    await backend.setVolume(150);
    expect(platform.volume, 1);
    await backend.seek(const Duration(seconds: 12));
    expect(backend.value.position, const Duration(seconds: 12));
    await backend.pause();
    expect(backend.value.status, PlaybackStatus.paused);

    final tracks = await backend.getAudioTracks();
    expect(tracks.single.name, 'fr');
    await backend.setAudioTrack(tracks.single.id);
    expect(platform.audioTrack, 'track-9');
    await backend.setAudioTrack(9);
    expect(platform.audioTrack, 'track-9');

    final local = File('video.mp4').absolute.uri;
    await backend.open(local);
    expect(platform.inputs.last.sourceType, DataSourceType.file);
    expect(platform.disposed, [1]);
    platform.events.add(VideoEvent(eventType: VideoEventType.completed));
    await Future<void>.delayed(Duration.zero);
    expect(backend.value.status, PlaybackStatus.ended);
    await backend.stop();
    expect(platform.disposed, [1, 2]);
    expect(await backend.getAudioTracks(), isEmpty);
    expect(await backend.getSubtitleTracks(), isEmpty);
    await expectLater(backend.setSubtitleTrack(0), throwsUnsupportedError);
    await expectLater(
      backend.addExternalSubtitle(local),
      throwsUnsupportedError,
    );
    await backend.disableSubtitle();

    platform.fail = true;
    await expectLater(backend.open(remote), throwsA(isA<PlatformException>()));
    expect(backend.value.status, PlaybackStatus.error);
    expect(platform.disposed, [1, 2, 3]);
    await expectLater(
      backend.open(Uri.parse('ftp://example.test/clip')),
      throwsUnsupportedError,
    );
    await backend.close();
    await expectLater(backend.open(remote), throwsStateError);
  }, timeout: const Timeout(Duration(seconds: 30)));

  test(
    'TV external captions cache track identity and reject unsupported files',
    () async {
      final dir = await Directory.systemTemp.createTemp('opx-tv-captions-');
      addTearDown(() => dir.delete(recursive: true));
      final source = Uri.parse('https://example.test/movie.mp4');
      final subtitles = TizenSubtitles(source);
      final controller = VideoPlayerController.networkUrl(source);
      addTearDown(controller.dispose);
      addTearDown(subtitles.dispose);

      final subrip = await File('${dir.path}/main.srt')
          .writeAsString('1\n00:00:00,000 --> 00:00:02,000\nHello\n');
      final webvtt = await File(
        '${dir.path}/alternate.vtt',
      ).writeAsString('WEBVTT\n\n00:00:00.000 --> 00:00:02.000\nAlternate\n');
      expect(await subtitles.tracks(), isEmpty);
      await subtitles.add(subrip.uri, controller);
      final first = (await subtitles.tracks()).single;
      expect(first.name, 'main.srt');
      expect(first.isSelected, isTrue);
      expect(
        (await controller.closedCaptionFile)!.captions.single.text,
        'Hello',
      );
      await subrip.delete();
      await subtitles.add(subrip.uri, controller);
      expect((await subtitles.tracks()).single.id, first.id);

      await subtitles.add(webvtt.uri, controller);
      final tracks = await subtitles.tracks();
      expect(
        tracks.where((track) => track.isSelected == true).single.name,
        'alternate.vtt',
      );
      await subtitles.disable(controller);
      expect(controller.closedCaptionFile, isNull);
      expect(
        (await subtitles.tracks()).every((track) => track.isSelected == false),
        isTrue,
      );

      final unsupported = await File('${dir.path}/caption.txt')
          .writeAsString('text');
      final oversized = await File('${dir.path}/oversized.srt')
          .open(mode: FileMode.write);
      await oversized.truncate(8 * 1024 * 1024 + 1);
      await oversized.close();
      for (final uri in [
        unsupported.uri,
        File('${dir.path}/oversized.srt').uri,
      ]) {
        await expectLater(
          subtitles.add(uri, controller),
          throwsA(isA<MediaException>()),
        );
      }
      await expectLater(
        subtitles.select(0, controller),
        throwsA(isA<MediaException>()),
      );
      expect(await subtitles.tracks(), hasLength(2));
      subtitles.dispose();
      expect(await subtitles.tracks(), isEmpty);
    },
  );
}
