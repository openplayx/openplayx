import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/oauth_loopback.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/l10n/l10n.dart';

import 'cloud_sources_test.dart' show Client, Response;

class _PostClient extends Client {
  _PostClient(super.handler);
  @override
  Future<HttpClientRequest> postUrl(Uri url) => openUrl('POST', url);
}

Future<(int, String)> _send(
  Uri uri, {
  String method = 'GET',
  String? host,
}) async {
  final client = HttpClient();
  try {
    // Always the address that is listened on, whatever localhost means here.
    final request = await client.openUrl(
      method,
      uri.replace(host: '127.0.0.1'),
    );
    request.headers.set(HttpHeaders.hostHeader, host ?? uri.authority);
    final response = await request.close();
    return (response.statusCode, await utf8.decodeStream(response));
  } finally {
    client.close(force: true);
  }
}

Future<bool> _listening(int port) async {
  try {
    (await Socket.connect('127.0.0.1', port)).destroy();
    return true;
  } on SocketException {
    return false;
  }
}

Matcher _failure(String code, String message) => throwsA(
  isA<PluginException>()
      .having((e) => e.code, 'code', code)
      .having((e) => e.message, 'message', message),
);

void main() {
  final app = CloudOAuthApp.desktop(
    SourceKind.googledrive,
    clientId: 'desktop-client',
    clientSecret: 'desktop-secret',
  );
  final tokens = CloudTokens('access', 'refresh', DateTime.utc(2030));
  Uri redirectOf(Uri login) =>
      Uri.parse(login.queryParameters['redirect_uri']!);
  Uri answer(Uri login, Map<String, String> query) =>
      redirectOf(login).replace(queryParameters: query);

  test(
    'a sign-in ignores other requests, exchanges the code and stops listening',
    () async {
      late Uri login;
      late CloudOAuthApp exchanged;
      late Map<String, String> sent;
      late Future<void> browser;
      final result = await CloudOAuth.signInWithLoopback(
        app,
        openBrowser: (uri) async {
          login = uri;
          browser = () async {
            final good = answer(uri, {
              'code': 'the-code',
              'state': uri.queryParameters['state']!,
            });
            expect((await _send(good.replace(path: '/favicon.ico'))).$1, 404);
            expect((await _send(good, method: 'POST')).$1, 404);
            expect((await _send(good, host: 'evil.example')).$1, 404);
            final (status, page) = await _send(good);
            expect(status, 200);
            expect(
              page,
              contains(const HtmlEscape().convert(appStrings.cloudBrowserDone)),
            );
            expect(page, isNot(contains('the-code')));
          }();
          return true;
        },
        exchangeCode: (app, fields) async {
          exchanged = app;
          sent = fields;
          return tokens;
        },
      );
      await browser;
      expect(result, same(tokens));
      final redirect = redirectOf(login);
      expect(redirect.host, '127.0.0.1');
      expect(redirect.port, isNot(0));
      expect(login.queryParameters['client_id'], 'desktop-client');
      expect(login.queryParameters['code_challenge_method'], 'S256');
      expect(login.toString(), isNot(contains('desktop-secret')));
      expect(exchanged.clientSecret, 'desktop-secret');
      expect(sent['code'], 'the-code');
      expect(sent['redirect_uri'], redirect.toString());
      expect(sent['code_verifier'], isNotEmpty);
      expect(await _listening(redirect.port), isFalse);
    },
  );

  test(
    'a wrong state fails and a refusal at the provider counts as cancelled',
    () async {
      late int port;
      Future<CloudTokens?> signIn(
        Map<String, String> Function(String state) query,
      ) => CloudOAuth.signInWithLoopback(
        app,
        openBrowser: (uri) async {
          port = redirectOf(uri).port;
          unawaited(_send(answer(uri, query(uri.queryParameters['state']!))));
          return true;
        },
        exchangeCode: (_, _) async => fail('must not exchange'),
      );
      await expectLater(
        signIn((_) => {'code': 'x', 'state': 'other'}),
        throwsA(
          isA<PluginException>().having(
            (e) => e.message,
            'message',
            appStrings.cloudCallbackInvalid,
          ),
        ),
      );
      expect(await _listening(port), isFalse);
      expect(
        await signIn((state) => {'error': 'access_denied', 'state': state}),
        isNull,
      );
      expect(await _listening(port), isFalse);
    },
  );

  test(
    'cancelling, waiting too long and a missing browser all stop listening',
    () async {
      late int port;
      final cancel = Completer<void>();
      expect(
        await CloudOAuth.signInWithLoopback(
          app,
          cancelled: cancel.future,
          openBrowser: (uri) async {
            port = redirectOf(uri).port;
            expect(await _listening(port), isTrue);
            cancel.complete();
            return true;
          },
        ),
        isNull,
      );
      expect(await _listening(port), isFalse);

      await expectLater(
        CloudOAuth.signInWithLoopback(
          app,
          timeout: const Duration(milliseconds: 20),
          openBrowser: (uri) async {
            port = redirectOf(uri).port;
            return true;
          },
        ),
        _failure('timeout', appStrings.cloudSignInTimedOut),
      );
      expect(await _listening(port), isFalse);

      await expectLater(
        CloudOAuth.signInWithLoopback(
          app,
          openBrowser: (uri) async {
            port = redirectOf(uri).port;
            return false;
          },
        ),
        _failure('unsupported', appStrings.openBrowserFailed),
      );
      expect(await _listening(port), isFalse);
    },
  );

  test('a taken port falls back to the next address, or is reported', () async {
    final other = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(other.close);
    final taken = Uri.parse('http://localhost:${other.port}/oauth/dropbox');
    await expectLater(
      OAuthLoopback.bind([taken]),
      _failure('unavailable', appStrings.cloudPortInUse),
    );
    final spare = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final free = taken.replace(port: spare.port);
    await spare.close();
    final loopback = await OAuthLoopback.bind([taken, free]);
    expect(loopback.redirect, free);
    await loopback.close();
  });

  test('only addresses of this computer are listened on', () {
    expect(
      CloudOAuthApp.parseRedirects(
        'http://127.0.0.1:47823/a, http://localhost/b,https://127.0.0.1:1/,'
        'http://192.168.1.2:80/,http://0.0.0.0:1/,http://localhost:1/?a=b,,',
      ).map((uri) => '$uri'),
      ['http://127.0.0.1:47823/a', 'http://localhost/b'],
    );
  });

  test('a desktop offers only what the build is configured for', () async {
    addTearDown(() => CloudOAuth.debugDesktopApp = null);
    // What a build without extra settings has.
    CloudOAuth.debugDesktopApp = CloudOAuthApp.desktop;
    for (final kind in SourceKind.values) {
      expect(CloudOAuth.available(kind), !kind.oauth, reason: kind.name);
    }
    await expectLater(
      CloudOAuth.signIn(SourceKind.dropbox),
      _failure('unsupported', appStrings.cloudNotConfigured),
    );

    bool configured(
      SourceKind kind, {
      String secret = '',
      String redirect = '',
    }) => CloudOAuthApp.desktop(
      kind,
      clientId: 'id',
      clientSecret: secret,
      redirects: kind == SourceKind.googledrive
          ? null
          : CloudOAuthApp.parseRedirects(redirect),
    ).loopbackConfigured;
    expect(configured(SourceKind.googledrive), isFalse);
    expect(configured(SourceKind.googledrive, secret: 's'), isTrue);
    expect(configured(SourceKind.onedrive), isFalse);
    expect(
      configured(SourceKind.onedrive, redirect: 'http://localhost/a'),
      isTrue,
    );
    expect(
      configured(SourceKind.onedrive, redirect: 'http://127.0.0.1/a'),
      isFalse,
    );
    expect(
      configured(SourceKind.onedrive, redirect: 'http://127.0.0.1:9/a'),
      isTrue,
    );
    expect(
      configured(SourceKind.dropbox, redirect: 'http://localhost/a'),
      isFalse,
    );
    expect(
      configured(SourceKind.dropbox, redirect: 'http://localhost:9/a'),
      isTrue,
    );
  });

  test('refreshing on a desktop uses the client it signed in with', () async {
    addTearDown(() => CloudOAuth.debugDesktopApp = null);
    CloudOAuth.debugDesktopApp = (_) => app;
    final client = _PostClient(
      (_) => Response(200, {'access_token': 'next', 'expires_in': 3600}),
    );
    await HttpOverrides.runZoned(() async {
      final next = await CloudOAuth.refresh(SourceKind.googledrive, tokens);
      expect(next.accessToken, 'next');
      expect(next.refreshToken, 'refresh');
    }, createHttpClient: (_) => client);
    final sent = Uri.splitQueryString('${client.requests.single.body}');
    expect(sent['client_id'], 'desktop-client');
    expect(sent['client_secret'], 'desktop-secret');
    expect(sent['refresh_token'], 'refresh');
    // The apps of the other systems have none.
    expect(CloudOAuthApp(SourceKind.googledrive).clientSecret, isEmpty);
  });
}
