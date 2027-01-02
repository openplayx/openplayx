import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/remote_access/social_sign_in.dart';

import '../sources/cloud_sources_test.dart' show Client, Response;

class _PostClient extends Client {
  _PostClient(super.handler);
  @override
  Future<HttpClientRequest> postUrl(Uri url) => openUrl('POST', url);
}

void _desktopGoogleTests() {
  setUp(() {
    SocialSignIn.debugDesktop = true;
    SocialSignIn.debugGoogleDesktopClient = (
      id: 'desktop-client',
      secret: 'desktop-secret',
    );
  });
  tearDown(() {
    SocialSignIn.debugDesktop = false;
    SocialSignIn.debugGoogleDesktopClient = null;
    SocialSignIn.debugBrowser = null;
  });

  Future<SocialCredential?> signIn(
    String Function(Uri login, String callback) browser, {
    Map<String, String>? exchanged,
  }) {
    SocialSignIn.debugBrowser = (login, callback) async =>
        browser(login, callback);
    return HttpOverrides.runZoned(
      () => SocialSignIn.signIn(SocialProvider.google),
      createHttpClient: (_) => _PostClient((request) {
        if (exchanged == null) fail('must not exchange');
        expect(request.uri, Uri.https('oauth2.googleapis.com', '/token'));
        exchanged.addAll(Uri.splitQueryString(request.body.toString()));
        return Response(200, {'id_token': 'id.token.value'});
      }),
    );
  }

  test(
    'Windows and Linux offer Google only with a complete desktop client',
    () {
      expect(SocialSignIn.available(SocialProvider.google), isTrue);
      for (final client in [
        (id: '', secret: 'desktop-secret'),
        (id: 'desktop-client', secret: ''),
      ]) {
        SocialSignIn.debugGoogleDesktopClient = client;
        expect(SocialSignIn.available(SocialProvider.google), isFalse);
      }
    },
  );

  test('desktop Google sign-in returns to a loopback address', () async {
    late Uri login;
    final sent = <String, String>{};
    final credential = await signIn((uri, callback) {
      login = uri;
      return '$callback/?state=${uri.queryParameters['state']}&code=the-code';
    }, exchanged: sent);

    final query = login.queryParameters;
    final redirect = Uri.parse(query['redirect_uri']!);
    expect(login.host, 'accounts.google.com');
    expect(query['client_id'], 'desktop-client');
    expect(query['scope'], 'openid email profile');
    expect(login.toString(), isNot(contains('desktop-secret')));
    expect((redirect.scheme, redirect.host), ('http', '127.0.0.1'));
    expect(redirect.port, greaterThan(1023));
    expect(sent['client_id'], 'desktop-client');
    expect(sent['client_secret'], 'desktop-secret');
    expect(sent['code'], 'the-code');
    expect(sent['redirect_uri'], redirect.toString());
    expect(
      query['code_challenge'],
      base64UrlEncode(
        sha256.convert(ascii.encode(sent['code_verifier']!)).bytes,
      ).replaceAll('=', ''),
    );
    expect(credential!.provider, SocialProvider.google);
    expect(credential.idToken, 'id.token.value');
    expect(credential.nonce, query['nonce']);
  });

  test('cancelling desktop Google sign-in is not an error', () async {
    expect(
      await signIn((_, _) => throw PlatformException(code: 'CANCELED')),
      isNull,
      reason: 'back in the app without an answer',
    );
    expect(
      await signIn(
        (uri, callback) =>
            '$callback/?error=access_denied'
            '&state=${uri.queryParameters['state']}',
      ),
      isNull,
      reason: 'refused at Google',
    );
  });

  test('desktop Google sign-in rejects answers to another request', () async {
    for (final answer in <String Function(Uri, String)>[
      (_, callback) => '$callback/?state=other&code=the-code',
      (uri, _) =>
          'http://127.0.0.1:1/?code=the-code'
          '&state=${uri.queryParameters['state']}',
    ]) {
      await expectLater(signIn(answer), throwsA(isA<SocialSignInException>()));
    }
  });
}

void _desktopAppleTests() {
  setUp(() => SocialSignIn.debugDesktop = true);
  tearDown(() {
    SocialSignIn.debugDesktop = false;
    SocialSignIn.debugBrowser = null;
  });

  Future<SocialCredential?> signIn(
    String Function(Uri login, String callback) browser,
  ) {
    SocialSignIn.debugBrowser = (login, callback) async =>
        browser(login, callback);
    return SocialSignIn.signIn(SocialProvider.apple);
  }

  test('desktop Apple sign-in returns through the relay to loopback', () async {
    expect(SocialSignIn.available(SocialProvider.apple), isTrue);
    late Map<String, String> query;
    late Uri back;
    final credential = await signIn((login, callback) {
      query = login.queryParameters;
      back = Uri.parse(callback);
      return '$callback/?state=${query['state']}'
          '&id_token=tok.abc.def&display_name=Ada+L';
    });
    expect((back.scheme, back.host), ('http', '127.0.0.1'));
    expect(query['client_id'], 'com.openplayx.web');
    expect(
      query['redirect_uri'],
      'https://openplayx.com/account/oauth/app-callback',
    );
    // What the relay in web/src/account-session.mjs accepts.
    expect(
      query['state'],
      matches('^loopback-${back.port}-[A-Za-z0-9_-]{32,}\$'),
    );
    expect(query['state']!.length, lessThanOrEqualTo(128));
    expect(credential!.provider, SocialProvider.apple);
    expect(credential.idToken, 'tok.abc.def');
    expect(credential.displayName, 'Ada L');
    expect(
      query['nonce'],
      sha256.convert(utf8.encode(credential.nonce!)).toString(),
      reason: 'the token in the address must not reveal the nonce',
    );
  });

  test('cancelling desktop Apple sign-in is not an error', () async {
    expect(
      await signIn((_, _) => throw PlatformException(code: 'CANCELED')),
      isNull,
    );
    expect(
      await signIn(
        (login, callback) =>
            '$callback/?error=user_cancelled_authorize'
            '&state=${login.queryParameters['state']}',
      ),
      isNull,
    );
  });

  test('desktop Apple sign-in rejects answers to another request', () async {
    for (final answer in <String Function(Uri, String)>[
      (_, callback) => '$callback/?state=other&id_token=tok',
      (login, _) =>
          'http://127.0.0.1:1/?id_token=tok'
          '&state=${login.queryParameters['state']}',
      (login, _) =>
          'com.openplayx.client://oauth/apple#id_token=tok'
          '&state=${login.queryParameters['state']}',
    ]) {
      await expectLater(signIn(answer), throwsA(isA<SocialSignInException>()));
    }
  });
}

/// With the real listener; only the browser is missing.
void _desktopBrowserTests() {
  setUp(() {
    SocialSignIn.debugDesktop = true;
    SocialSignIn.debugGoogleDesktopClient = (id: 'client', secret: 'secret');
  });
  tearDown(() {
    SocialSignIn.debugDesktop = false;
    SocialSignIn.debugGoogleDesktopClient = null;
    SocialSignIn.debugLaunch = null;
  });

  /// Where the browser goes in the end.
  Uri back(Uri login) {
    final query = login.queryParameters;
    if (login.host == 'accounts.google.com') {
      return Uri.parse(query['redirect_uri']!);
    }
    final port = query['state']!.split('-')[1];
    return Uri.parse('http://127.0.0.1:$port/');
  }

  for (final provider in SocialProvider.values) {
    test('${provider.name}: closing the page can be cancelled', () async {
      final opened = Completer<Uri>();
      SocialSignIn.debugLaunch = (login) async {
        opened.complete(login);
        return true;
      };
      final result = SocialSignIn.signIn(provider);
      final address = back(await opened.future);
      await pumpEventQueue();
      expect(SocialSignIn.waiting.value, provider);

      SocialSignIn.cancel();
      expect(await result, isNull);
      expect(SocialSignIn.waiting.value, isNull);
      await expectLater(
        Socket.connect(address.host, address.port),
        throwsA(isA<SocketException>()),
        reason: 'a late answer finds nobody',
      );

      SocialSignIn.cancel(); // Nothing to cancel any more.
    });

    test('${provider.name}: coming back to the App ends the wait', () async {
      final binding = TestWidgetsFlutterBinding.instance;
      final opened = Completer<Uri>();
      SocialSignIn.debugLaunch = (login) async {
        opened.complete(login);
        return true;
      };
      final result = SocialSignIn.signIn(provider);
      await opened.future;
      await pumpEventQueue();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await pumpEventQueue();
      expect(SocialSignIn.waiting.value, provider);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      var ended = false;
      unawaited(result.then((_) => ended = true));
      await pumpEventQueue();
      expect(SocialSignIn.waiting.value, isNull);
      expect(ended, isFalse, reason: 'a late click on cancel does nothing');
      expect(await result, isNull);
      expect(SocialSignIn.waiting.value, isNull);
    });

    test('${provider.name}: no browser is an error, not a wait', () async {
      SocialSignIn.debugLaunch = (_) async => false;
      await expectLater(
        SocialSignIn.signIn(provider),
        throwsA(isA<SocialSignInException>()),
      );
      expect(SocialSignIn.waiting.value, isNull);
    });
  }

  for (final (answer, signedIn) in [
    ('id_token=tok.abc.def', true),
    ('error=user_cancelled_authorize', false),
  ]) {
    test('Apple answers the listening App with $answer', () async {
      final client = HttpClient();
      addTearDown(client.close);
      Future<int>? page;
      SocialSignIn.debugLaunch = (login) async {
        final state = login.queryParameters['state'];
        page = client
            .getUrl(back(login).replace(query: 'state=$state&$answer'))
            .then((request) => request.close())
            .then((response) async {
              await response.drain<void>();
              return response.statusCode;
            });
        return true;
      };
      final credential = await SocialSignIn.signIn(SocialProvider.apple);
      expect(credential?.idToken, signedIn ? 'tok.abc.def' : null);
      expect(await page, 200);
      expect(SocialSignIn.waiting.value, isNull);
    });
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(
    () => HttpOverrides.global = null,
  ); // Real connections to this computer.
  group('desktop Google', _desktopGoogleTests);
  group('desktop Apple', _desktopAppleTests);
  group('desktop browser', _desktopBrowserTests);

  test('parseAppleWebCallback extracts id_token and optional display_name', () {
    final cred = SocialSignIn.parseAppleWebCallback(
      'com.openplayx.client://oauth/apple#state=state123456789012&id_token=tok.abc.def&display_name=Ada+L',
      expectedState: 'state123456789012',
      nonce: 'nonce-1',
    );
    expect(cred, isNotNull);
    expect(cred!.provider, SocialProvider.apple);
    expect(cred.idToken, 'tok.abc.def');
    expect(cred.nonce, 'nonce-1');
    expect(cred.displayName, 'Ada L');
  });

  test('parseAppleWebCallback returns null on user cancellation', () {
    final cred = SocialSignIn.parseAppleWebCallback(
      'com.openplayx.client://oauth/apple#state=state123456789012&error=user_cancelled_authorize',
      expectedState: 'state123456789012',
      nonce: 'nonce-1',
    );
    expect(cred, isNull);
  });

  test(
    'parseAppleWebCallback rejects wrong state, scheme, or missing token',
    () {
      expect(
        () => SocialSignIn.parseAppleWebCallback(
          'com.openplayx.client://oauth/apple#state=wrong&id_token=tok',
          expectedState: 'state123456789012',
          nonce: 'nonce-1',
        ),
        throwsA(isA<SocialSignInException>()),
      );
      expect(
        () => SocialSignIn.parseAppleWebCallback(
          'https://evil.test/oauth/apple#state=state123456789012&id_token=tok',
          expectedState: 'state123456789012',
          nonce: 'nonce-1',
        ),
        throwsA(isA<SocialSignInException>()),
      );
      expect(
        () => SocialSignIn.parseAppleWebCallback(
          'com.openplayx.client://oauth/apple#state=state123456789012',
          expectedState: 'state123456789012',
          nonce: 'nonce-1',
        ),
        throwsA(isA<SocialSignInException>()),
      );
    },
  );
}
