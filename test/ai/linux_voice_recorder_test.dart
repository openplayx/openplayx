import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/voice/voice_service.dart';

class _LinuxRecorder extends DeviceVoiceRecorder {
  bool installed = true;

  @override
  bool get usesParecord => true;

  @override
  Future<bool> hasParecord() async => installed;

  @override
  Duration get firstSamples => const Duration(milliseconds: 50);
}

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('com.llfbandit.record/messages');
  late List<Uint8List> samples;
  late List<String> calls;
  Map<Object?, Object?>? config;

  setUp(() {
    samples = [];
    calls = [];
    config = null;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      final arguments = call.arguments as Map;
      if (call.method == 'startStream') {
        config = arguments;
        messenger.setMockStreamHandler(
          EventChannel(
            'com.llfbandit.record/eventsRecord/${arguments['recorderId']}',
          ),
          MockStreamHandler.inline(
            onListen: (_, sink) => samples.forEach(sink.success),
          ),
        );
      }
      return switch (call.method) {
        'getAmplitude' => {'current': -20.0, 'max': -10.0},
        'isRecording' || 'isPaused' => false,
        _ => null,
      };
    });
  });
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  Matcher failure(String code) =>
      throwsA(isA<VoiceFailure>().having((e) => e.code, 'code', code));

  test('streams samples into a WAV file without a file encoder', () async {
    final recorder = _LinuxRecorder();
    addTearDown(recorder.dispose);
    expect(recorder.supported, isTrue);
    samples = [
      Uint8List.fromList([1, 2, 3]),
      Uint8List.fromList([4, 5]),
    ];
    await recorder.start();
    await pumpEventQueue();
    final audio = await recorder.stop();
    expect(config, containsPair('encoder', 'pcm16bits'));
    expect(config, containsPair('sampleRate', 16000));
    expect(config, containsPair('numChannels', 1));
    expect(calls, isNot(contains('start')));
    // Half a sample at the end is dropped.
    expect(audio.sublist(44), [1, 2, 3, 4]);
    final header = ByteData.sublistView(audio);
    expect(String.fromCharCodes(audio, 0, 4), 'RIFF');
    expect(header.getUint32(4, Endian.little), audio.length - 8);
    expect(header.getUint32(24, Endian.little), 16000);
    expect(header.getUint32(40, Endian.little), 4);
  });

  test('keeps at most the recording limit', () async {
    final recorder = _LinuxRecorder();
    addTearDown(recorder.dispose);
    samples = [for (var i = 0; i < 61; i++) Uint8List(32000)];
    await recorder.start();
    await pumpEventQueue();
    expect(await recorder.stop(), hasLength(44 + 60 * 32000));
  });

  test('reports a missing parecord and an input that stays silent', () async {
    final recorder = _LinuxRecorder()..installed = false;
    addTearDown(recorder.dispose);
    await expectLater(recorder.start(), failure('recorderMissing'));
    expect(calls, isEmpty);
    recorder.installed = true;
    await expectLater(recorder.start(), failure('recording'));
    await recorder.cancel();
    // The next attempt starts afresh.
    samples = [Uint8List(4)];
    await recorder.start();
    await pumpEventQueue();
    expect(await recorder.stop(), hasLength(48));
  });
}
