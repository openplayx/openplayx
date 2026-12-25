import 'package:flutter/services.dart';

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:openai_dart/openai_dart.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../core/app_platform.dart';
import 'voice_settings.dart';

const maxVoiceRecordingDuration = Duration(seconds: 60);

class VoiceFailure implements Exception {
  const VoiceFailure(this.code);
  final String code;
}

/// A WAV file of 16 kHz mono 16-bit samples.
Uint8List pcmToWav(Uint8List pcm) {
  final audio = Uint8List(44 + pcm.length);
  final header = ByteData.sublistView(audio);
  void tag(int offset, String value) =>
      audio.setRange(offset, offset + value.length, value.codeUnits);
  tag(0, 'RIFF');
  header.setUint32(4, audio.length - 8, Endian.little);
  tag(8, 'WAVE');
  tag(12, 'fmt ');
  header.setUint32(16, 16, Endian.little);
  header.setUint16(20, 1, Endian.little); // PCM
  header.setUint16(22, 1, Endian.little); // mono
  header.setUint32(24, 16000, Endian.little);
  header.setUint32(28, 32000, Endian.little);
  header.setUint16(32, 2, Endian.little);
  header.setUint16(34, 16, Endian.little);
  tag(36, 'data');
  header.setUint32(40, pcm.length, Endian.little);
  audio.setRange(44, audio.length, pcm);
  return audio;
}

abstract interface class VoiceRecorder {
  bool get supported;

  /// Normalized input level (0 silent .. 1 loud), emitted while recording.
  Stream<double> get levels;
  Future<void> start();
  Future<Uint8List> stop();
  Future<void> cancel();
  Future<void> dispose();
}

class DeviceVoiceRecorder implements VoiceRecorder {
  AudioRecorder? _recorder;
  Directory? _directory;
  StreamSubscription<Amplitude>? _amplitude;
  final _levels = StreamController<double>.broadcast();
  @override
  Stream<double> get levels => _levels.stream;

  /// Maps dBFS (about -60 silence .. 0 clipping) onto 0..1.
  static double level(double dbfs) =>
      dbfs.isFinite ? ((dbfs + 50) / 45).clamp(0.0, 1.0) : 0;
  @override
  bool get supported =>
      !kIsWeb &&
      (Platform.isAndroid ||
          Platform.isIOS ||
          Platform.isMacOS ||
          Platform.isWindows ||
          usesParecord);

  /// The Linux recorder runs `parecord` of PulseAudio, which PipeWire serves
  /// as well. Recording to a file would also need `ffmpeg`, whose absence it
  /// does not report, so the samples are streamed and wrapped here.
  @visibleForTesting
  bool get usesParecord => Platform.isLinux && !AppPlatform.isSmartTv;

  @visibleForTesting
  Future<bool> hasParecord() async {
    try {
      final result = await Process.run('parecord', ['--version']);
      return result.exitCode == 0;
    } on ProcessException {
      return false;
    }
  }

  /// Longest wait for the first samples; without a sound server or an input
  /// `parecord` only exits, which the recorder does not report either.
  @visibleForTesting
  Duration get firstSamples => const Duration(seconds: 3);

  BytesBuilder? _pcm;
  StreamSubscription<Uint8List>? _samples;

  Future<void> _startParecord() async {
    if (!await hasParecord()) throw const VoiceFailure('recorderMissing');
    final recorder = _recorder ??= AudioRecorder();
    final pcm = _pcm = BytesBuilder();
    final first = Completer<void>();
    final limit = maxVoiceRecordingDuration.inSeconds * 32000;
    final stream = await recorder.startStream(
      const RecordConfig(
        encoder: AudioEncoder.pcm16bits,
        sampleRate: 16000,
        numChannels: 1,
      ),
    );
    _samples = stream.listen((data) {
      if (!first.isCompleted) first.complete();
      final room = limit - pcm.length;
      if (room > 0) {
        pcm.add(data.length > room ? data.sublist(0, room) : data);
      }
    });
    await first.future.timeout(
      firstSamples,
      onTimeout: () => throw const VoiceFailure('recording'),
    );
    await _followLevels(recorder);
  }

  Future<Uint8List> _stopParecord() async {
    await _recorder?.stop();
    await _samples?.cancel();
    _samples = null;
    final pcm = _pcm!.takeBytes();
    _pcm = null;
    // A sample has two bytes; the end may cut one in half.
    final size = pcm.length - pcm.length % 2;
    if (size == 0) throw const VoiceFailure('empty');
    return pcmToWav(Uint8List.sublistView(pcm, 0, size));
  }

  @override
  Future<void> start() async {
    if (!supported) throw const VoiceFailure('unsupported');
    if (Platform.operatingSystem == 'tvos') {
      final connected = await const MethodChannel('openplayx/tvos')
          .invokeMethod<bool>('connectMicrophone');
      if (connected != true) throw const VoiceFailure('permission');
    }
    if (usesParecord) return _startParecord();
    final recorder = _recorder ??= AudioRecorder();
    if (!await recorder.hasPermission()) throw const VoiceFailure('permission');
    if (!await recorder.isEncoderSupported(AudioEncoder.wav)) {
      throw const VoiceFailure('unsupported');
    }
    _directory = await (await getTemporaryDirectory()).createTemp('voice-');
    await recorder.start(
      const RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      ),
      path: '${_directory!.path}/voice.wav',
    );
    await _followLevels(recorder);
  }

  Future<void> _followLevels(AudioRecorder recorder) async {
    await _amplitude?.cancel();
    _amplitude = recorder
        .onAmplitudeChanged(const Duration(milliseconds: 80))
        .listen((a) => _levels.add(level(a.current)), onError: (_) {});
  }

  @override
  Future<Uint8List> stop() async {
    final directory = _directory;
    _directory = null;
    await _amplitude?.cancel();
    _amplitude = null;
    if (_pcm != null) return _stopParecord();
    try {
      final path = await _recorder!.stop();
      if (path == null) throw const VoiceFailure('empty');
      final file = File(path);
      final size = await file.length();
      if (size <= 44) throw const VoiceFailure('empty');
      if (size > 24 * 1024 * 1024) throw const VoiceFailure('tooLarge');
      return _limitDuration(await file.readAsBytes());
    } finally {
      await _clean(directory);
    }
  }

  // Stopping a native recorder can finish a little after the UI timer fires.
  // Cap the PCM data too, so the uploaded WAV never exceeds the server limit.
  Uint8List _limitDuration(Uint8List audio) {
    if (audio.length < 44 ||
        String.fromCharCodes(audio.sublist(0, 4)) != 'RIFF' ||
        String.fromCharCodes(audio.sublist(8, 12)) != 'WAVE') {
      return audio;
    }
    final header = ByteData.sublistView(audio);
    var pcm = false;
    for (var offset = 12; offset + 8 <= audio.length;) {
      final chunk = String.fromCharCodes(audio.sublist(offset, offset + 4));
      final size = header.getUint32(offset + 4, Endian.little);
      final start = offset + 8;
      if (start + size > audio.length) return audio;
      if (chunk == 'fmt ' && size >= 16) {
        pcm =
            header.getUint16(start, Endian.little) == 1 &&
            header.getUint16(start + 2, Endian.little) == 1 &&
            header.getUint32(start + 4, Endian.little) == 16000 &&
            header.getUint32(start + 8, Endian.little) == 32000 &&
            header.getUint16(start + 12, Endian.little) == 2 &&
            header.getUint16(start + 14, Endian.little) == 16;
      }
      if (chunk == 'data' && pcm) {
        final maxBytes = maxVoiceRecordingDuration.inSeconds * 32000;
        if (size <= maxBytes) return audio;
        final limited = Uint8List.fromList(audio.sublist(0, start + maxBytes));
        final limitedHeader = ByteData.sublistView(limited);
        limitedHeader.setUint32(4, limited.length - 8, Endian.little);
        limitedHeader.setUint32(offset + 4, maxBytes, Endian.little);
        return limited;
      }
      offset = start + size + size % 2;
    }
    return audio;
  }

  Future<void> _clean(Directory? directory) async {
    if (directory != null && await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }

  @override
  Future<void> cancel() async {
    final directory = _directory;
    _directory = null;
    await _amplitude?.cancel();
    _amplitude = null;
    try {
      await _recorder?.cancel();
    } finally {
      await _samples?.cancel();
      _samples = null;
      _pcm = null;
      await _clean(directory);
    }
  }

  @override
  Future<void> dispose() async {
    try {
      await cancel();
    } finally {
      await _recorder?.dispose();
      await _levels.close();
    }
  }
}

abstract interface class VoiceTranscriber {
  Future<String> transcribe(VoiceConfig config, String key, Uint8List audio);
  void cancel();
}

/// Uses the same OpenAI SDK as the assistant, with separate credentials.
class OpenAiVoiceTranscriber implements VoiceTranscriber {
  OpenAIClient? _client;

  /// Tests the transcription endpoint with one second of generated silence.
  /// No microphone, user recording or persisted settings are involved.
  Future<void> testConnection(VoiceConfig config, String key) async {
    config.validate();
    if (!config.usePlatform && key.trim().isEmpty) {
      throw const VoiceFailure('missingKey');
    }
    final audio = pcmToWav(Uint8List(32000));
    // Silence can return an empty transcript; a successful response is enough.
    await _request(config, key, audio, timeout: const Duration(seconds: 20));
  }

  @override
  Future<String> transcribe(
    VoiceConfig config,
    String key,
    Uint8List audio,
  ) async {
    final text = await _request(config, key, audio);
    if (text.isEmpty) throw const VoiceFailure('empty');
    return text;
  }

  Future<String> _request(
    VoiceConfig config,
    String key,
    Uint8List audio, {
    Duration timeout = const Duration(seconds: 90),
  }) async {
    final client = OpenAIClient.withApiKey(
      config.usePlatform ? 'platform' : key,
      baseUrl: config.effectiveEndpoint,
    );
    _client = client;
    try {
      final result = await client.audio.transcriptions
          .create(
            TranscriptionRequest(
              file: audio,
              filename: 'voice.wav',
              model: config.effectiveModel,
            ),
          )
          .timeout(timeout);
      return result.text.trim();
    } on AuthenticationException {
      throw const VoiceFailure('authentication');
    } on PermissionDeniedException {
      throw const VoiceFailure('authentication');
    } on RateLimitException {
      throw const VoiceFailure('rateLimited');
    } on TimeoutException {
      throw const VoiceFailure('timeout');
    } on RequestTimeoutException {
      throw const VoiceFailure('timeout');
    } finally {
      if (identical(_client, client)) _client = null;
      client.close();
    }
  }

  @override
  void cancel() {
    _client?.close();
    _client = null;
  }
}
