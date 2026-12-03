import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/remote_access/remote_transport.dart';

void main() {
  test(
    'LAN identity probes use HEAD, verify the pin and never follow redirects',
    () async {
      const root = 'test/fixtures/remote_access/test-only';
      final context = SecurityContext()
        ..useCertificateChain('$root.crt')
        ..usePrivateKey('$root.key');
      final trust = SecurityContext(withTrustedRoots: false)
        ..setTrustedCertificates('test/fixtures/remote_access/test-ca.crt');
      final der = base64Decode(
        File('$root.crt')
            .readAsStringSync()
            .replaceAll(RegExp(r'-----[^-]+-----|\s'), ''),
      );
      final pin = sha256.convert(der).toString();
      final server = await HttpServer.bindSecure(
        InternetAddress.loopbackIPv4,
        0,
        context,
      );
      addTearDown(() => server.close(force: true));
      var requests = 0;
      server.listen((request) async {
        requests++;
        expect(request.method, 'HEAD');
        expect(request.headers.value('authorization'), isNull);
        request.response.statusCode = HttpStatus.temporaryRedirect;
        request.response.headers.set(
          'location',
          'https://other.invalid/private',
        );
        await request.response.close();
      });
      Future<bool> probe(String expected) {
        final client = HttpClient(context: trust);
        RemotePathLease(
          Uri.parse('https://media.test:${server.port}/health'),
          loopbackPort: server.port,
        ).configure(client, securityContext: trust);
        return HttpOverrides.runZoned(
          () => RemotePathSelector.verifyLocalTls(
            Uri.parse('https://media.test:${server.port}/health'),
            expected,
          ),
          createHttpClient: (_) => client,
        );
      }

      expect(await probe(pin.toUpperCase()), isTrue);
      expect(await probe('0' * 64), isFalse);
      expect(requests, 2);
    },
  );

  test('an unavailable LAN endpoint returns false rather than escaping an exception', () async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final port = server.port;
    await server.close();
    expect(
      await RemotePathSelector.verifyLocalTls(
        Uri.parse('https://127.0.0.1:$port'),
        '0' * 64,
      ),
      isFalse,
    );
  });

  test('a path retries transient failures and does not connect after its lease closes', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      request.response.write('media');
      await request.response.close();
    });
    var attempts = 0;
    final address = Uri.parse('http://127.0.0.1:${server.port}/video');
    final lease = RemotePathLease(
      address,
      retryAttempts: 2,
      retryDelayMs: 1,
      beforeConnect: () async {
        if (++attempts < 3) throw const SocketException('transient');
      },
    );
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    lease.configure(client);
    final response = await (await client.getUrl(address)).close();
    expect(await utf8.decoder.bind(response).join(), 'media');
    expect(attempts, 3);
    client.close(force: true);
    lease.close();
    await expectLater(
      lease.runWithTcp(
        () => Socket.connect('media.test', 445),
        logicalHost: 'media.test',
        logicalPort: 445,
      ),
      throwsException,
    );
    expect(attempts, 3);
  });
}
