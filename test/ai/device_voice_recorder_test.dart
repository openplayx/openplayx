import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/voice/voice_service.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../support/temp_paths.dart';

class _Recorder extends DeviceVoiceRecorder {
  @override
  bool get supported => true;

  // The tests also run on Linux, which records in another way.
  @override
  bool get usesParecord => false;
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  test('native recorder validates permissions, audio size and cleans every temporary recording', () async {
    final temp = Directory.systemTemp.createTempSync('opx_voice_recorder');
    final paths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = TempPaths(temp.path);
    var permission = true, encoder = true;
    String? file;
    var size = 100;
    Uint8List? recordedAudio;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.llfbandit.record/messages'),
      (call) async {
        switch (call.method) {
          case 'hasPermission':
            return permission;
          case 'isEncoderSupported':
            return encoder;
          case 'isRecording':
            return false;
          case 'start':
            file = (call.arguments as Map)['path'] as String;
            File(file!).writeAsBytesSync(recordedAudio ?? Uint8List(size));
            return null;
          case 'stop':
            return file;
          case 'getAmplitude':
            return {'current': -20.0, 'max': -10.0};
          default:
            return null;
        }
      },
    );
    final recorder = _Recorder();
    try {
      permission = false;
      await expectLater(
        recorder.start(),
        throwsA(
          isA<VoiceFailure>().having((e) => e.code, 'code', 'permission'),
        ),
      );
      permission = true;
      encoder = false;
      await expectLater(
        recorder.start(),
        throwsA(
          isA<VoiceFailure>().having((e) => e.code, 'code', 'unsupported'),
        ),
      );
      encoder = true;
      for (final bytes in [100, 44, 24 * 1024 * 1024 + 1]) {
        size = bytes;
        await recorder.start();
        if (bytes == 100) {
          expect(await recorder.stop(), hasLength(100));
        } else {
          await expectLater(
            recorder.stop(),
            throwsA(
              isA<VoiceFailure>().having(
                (e) => e.code,
                'code',
                bytes == 44 ? 'empty' : 'tooLarge',
              ),
            ),
          );
        }
        expect(File(file!).existsSync(), isFalse);
      }
      // Native stop can run late: preserve shorter WAVs and trim an overrun
      // to exactly 60 seconds, updating both RIFF and PCM data sizes.
      for (final seconds in [59, 60, 61]) {
        final audio = Uint8List(44 + seconds * 32000);
        final header = ByteData.sublistView(audio);
        void tag(int offset, String text) =>
            audio.setRange(offset, offset + text.length, text.codeUnits);
        tag(0, 'RIFF');
        header.setUint32(4, audio.length - 8, Endian.little);
        tag(8, 'WAVEfmt ');
        header.setUint32(16, 16, Endian.little);
        header.setUint16(20, 1, Endian.little);
        header.setUint16(22, 1, Endian.little);
        header.setUint32(24, 16000, Endian.little);
        header.setUint32(28, 32000, Endian.little);
        header.setUint16(32, 2, Endian.little);
        header.setUint16(34, 16, Endian.little);
        tag(36, 'data');
        header.setUint32(40, seconds * 32000, Endian.little);
        audio[44] = 123;
        recordedAudio = audio;
        await recorder.start();
        final result = await recorder.stop();
        final keptSeconds = seconds.clamp(0, 60);
        expect(result.length, 44 + keptSeconds * 32000);
        final resultHeader = ByteData.sublistView(result);
        expect(resultHeader.getUint32(4, Endian.little), result.length - 8);
        expect(resultHeader.getUint32(40, Endian.little), keptSeconds * 32000);
        expect(result[44], 123);
        expect(File(file!).existsSync(), false);
      }
      recordedAudio = null;
      size = 100;
      await recorder.start();
      await recorder.cancel();
      expect(File(file!).existsSync(), isFalse);
    } finally {
      await recorder.dispose();
      PathProviderPlatform.instance = paths;
      binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('com.llfbandit.record/messages'),
        null,
      );
      temp.deleteSync(recursive: true);
    }
  });
}
