import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/voice/voice_service.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../support/temp_paths.dart';

class _Recorder extends DeviceVoiceRecorder {
  @override
  bool get supported => true;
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
            File(file!).writeAsBytesSync(List.filled(size, 0));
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
