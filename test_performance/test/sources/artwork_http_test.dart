import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';

void main() {
  for (final oversized in [false, true]) {
    test(
      'rejected artwork ${oversized ? 'size' : 'type'} does not hold the only connection',
      () async {
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        final release = Completer<void>();
        var count = 0;
        server.listen((request) async {
          try {
            if (++count == 1) {
              request.response.headers.contentType = oversized
                  ? ContentType('image', 'png')
                  : ContentType.text;
              if (oversized) request.response.contentLength = 1000;
              request.response.add([0]);
              await request.response.flush();
              await release.future;
            } else {
              request.response.headers.contentType = ContentType(
                'image',
                'png',
              );
              request.response.add([1, 2, 3]);
            }
            await request.response.close();
          } catch (_) {}
        });
        final config = SourceConfig(
          id: 'fixture',
          kind: SourceKind.jellyfin,
          name: '',
          address: 'http://127.0.0.1:${server.port}',
          requestTimeoutSeconds: 1,
          maxConcurrentRequests: 1,
        );
        final http = SourceHttp(config, 'token');
        try {
          await expectLater(
            http.attachment('image', maxBytes: 100),
            throwsA(isA<Exception>()),
          );
          expect(await http.attachment('image', maxBytes: 100), [1, 2, 3]);
        } finally {
          release.complete();
          http.close();
          await server.close(force: true);
        }
      },
    );
  }

  for (final body in [false, true]) {
    test(
      'stalled artwork ${body ? 'body' : 'headers'} times out and frees transport',
      () async {
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        final release = Completer<void>();
        var requests = 0;
        server.listen((request) async {
          try {
            request.response.headers.contentType = ContentType('image', 'png');
            if (++requests == 1) {
              if (body) {
                request.response.add([137]);
                await request.response.flush();
              }
              await release.future;
            } else {
              request.response.add([1, 2, 3]);
            }
            await request.response.close();
          } catch (_) {
            // The stalled request is intentionally aborted by the client.
          }
        });
        final config = SourceConfig(
          id: 'fixture',
          kind: SourceKind.jellyfin,
          name: '',
          address: 'http://127.0.0.1:${server.port}',
          requestTimeoutSeconds: 1,
        );
        final http = SourceHttp(config, 'token');
        try {
          await expectLater(
            http.attachment('image', maxBytes: 100),
            throwsA(isA<TimeoutException>()),
          );
          expect(await http.attachment('image', maxBytes: 100), [1, 2, 3]);
        } finally {
          release.complete();
          http.close();
          await server.close(force: true);
        }
      },
    );
  }
}
