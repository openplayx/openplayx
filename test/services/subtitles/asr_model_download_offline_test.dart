import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/speech/asr_model_store.dart';
import 'package:openplayx_whisper/openplayx_whisper.dart';

// Real weights are served locally so this verifies the complete download and
// checksum path without depending on the production CDN.
void main() {
  final source = File(
    Platform.environment['OPX_WHISPER_TINY_MODEL'] ??
        '${Platform.environment['HOME']}/.cache/openplayx-asr-models/ggml-tiny.bin',
  );
  final extension = Platform.isMacOS ? 'dylib' : 'so';
  final library = File(
    '../package-whisper/build/host/libopenplayx_whisper.$extension',
  );

  test(
    'downloaded model survives store restart and transcribes offline',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'opx_download_offline_',
      );
      addTearDown(() => root.delete(recursive: true));
      var requests = 0;
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        requests++;
        request.response.contentLength = await source.length();
        await request.response.addStream(source.openRead());
        await request.response.close();
      });
      addTearDown(() => server.close(force: true));
      final store = AsrModelStore(
        Future.value(root),
        client: () => _ModelClient(server.port),
      );
      const id = 'whisper-tiny-multilingual';
      expect(await store.installed(), isEmpty);
      expect(await store.path(id), isNull);
      expect(requests, 0);
      await store.download(id).done;
      expect(requests, 1);
      await server.close(force: true);

      final offline = AsrModelStore(
        Future.value(root),
        client: () => throw StateError('Network must not be used offline'),
      );
      final modelPath = await offline.path(id);
      expect(modelPath, isNotNull);
      expect(
        await Directory('${root.path}/ggml-tiny-encoder.mlmodelc').exists(),
        isFalse,
      );
      final engine = WhisperEngine(libraryPath: library.absolute.path);
      addTearDown(engine.dispose);
      final model = await engine.openModel(modelPath!);
      addTearDown(model.close);
      final result = await engine
          .transcribe(
            model,
            AsrRequest(
              input: File('test/fixtures/asr_en.wav').absolute.path,
              language: 'en',
            ),
          )
          .done;
      expect(result.succeeded, isTrue, reason: '${result.error}');
      final text = result.transcript!.windows
          .expand((window) => window.segments)
          .map((segment) => segment.text)
          .join(' ')
          .toLowerCase();
      expect(text, contains('quick brown fox'));
      model.close();
      await offline.remove(id);
      expect(await offline.path(id), isNull);
      expect(await offline.installed(), isEmpty);
    },
    skip: !source.existsSync() || !library.existsSync()
        ? 'Requires cached tiny weights and the host whisper bridge'
        : false,
    timeout: const Timeout(Duration(minutes: 3)),
  );
}

class _RealHttp extends HttpOverrides {}

class _ModelClient implements HttpClient {
  _ModelClient(this.port)
    : _inner = HttpOverrides.runWithHttpOverrides(HttpClient.new, _RealHttp());
  final int port;
  final HttpClient _inner;

  @override
  Future<HttpClientRequest> getUrl(Uri url) =>
      _inner.getUrl(Uri.parse('http://127.0.0.1:$port${url.path}'));

  @override
  void close({bool force = false}) => _inner.close(force: force);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
