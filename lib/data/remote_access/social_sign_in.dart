import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:window_to_front/window_to_front.dart';

import '../../core/capabilities/source_capability.dart';
import '../sources/source_config.dart';
import '../sources/cloud_oauth.dart';
import '../sources/oauth_loopback.dart';

enum SocialProvider { google, apple }

/// An OpenID Connect ID token for the platform account API. The API verifies
/// it and requires a provider-verified email address.
class SocialCredential {
  const SocialCredential(
    this.provider,
    this.idToken, {
    this.nonce,
    this.displayName,
  });
  final SocialProvider provider;
  final String idToken;
  final String? nonce;
  final String? displayName;
}

/// Thrown when the provider sign-in itself fails (not when the user cancels).
class SocialSignInException implements Exception {
  const SocialSignInException(this.code, {this.reason});
  final String code;

  /// A fixed name for what the provider reported, for analytics.
  final String? reason;
  @override
  String toString() => 'SocialSignInException($code)';
}

SocialSignInException appleSignInFailure(AuthorizationErrorCode code) =>
    SocialSignInException(
      'oauth_failed',
      reason: switch (code) {
        AuthorizationErrorCode.failed => 'provider_failed',
        AuthorizationErrorCode.invalidResponse => 'invalid_response',
        AuthorizationErrorCode.notHandled => 'provider_not_handled',
        AuthorizationErrorCode.notInteractive => 'provider_not_interactive',
        _ => 'provider_unknown',
      },
    );

abstract final class SocialSignIn {
  /// Google uses the same public iOS-type client (and its reverse-client-ID
  /// callback scheme) as Google Drive unless a separate one is configured.
  static String get googleClientId {
    if (const bool.hasEnvironment('GOOGLE_SIGNIN_CLIENT_ID')) {
      return const String.fromEnvironment('GOOGLE_SIGNIN_CLIENT_ID');
    }
    if (const bool.hasEnvironment('GOOGLE_DRIVE_CLIENT_ID')) {
      return const String.fromEnvironment('GOOGLE_DRIVE_CLIENT_ID');
    }
    return CloudOAuthApp.defaultGoogleClientId;
  }

  /// Windows and Linux use a Google "Desktop app" OAuth client with a
  /// loopback redirect (the iOS-type client only accepts a custom scheme).
  /// Google documents the desktop client secret as non-confidential; both
  /// values are public build-time settings and must be set to enable Google
  /// sign-in there. The API must also list the client ID in
  /// GOOGLE_OAUTH_CLIENT_IDS.
  static const _googleDesktopBuild = (
    id: String.fromEnvironment('GOOGLE_DESKTOP_CLIENT_ID'),
    secret: String.fromEnvironment('GOOGLE_DESKTOP_CLIENT_SECRET'),
  );

  /// Makes this device behave like a Windows or Linux one.
  @visibleForTesting
  static bool debugDesktop = false;
  @visibleForTesting
  static ({String id, String secret})? debugGoogleDesktopClient;

  /// Stands in for the browser.
  @visibleForTesting
  static Future<String> Function(Uri login, String callback)? debugBrowser;

  static ({String id, String secret}) get _googleDesktopClient =>
      debugGoogleDesktopClient ?? _googleDesktopBuild;

  /// Stands in for opening the browser on Windows and Linux.
  @visibleForTesting
  static Future<bool> Function(Uri login)? debugLaunch;

  /// The provider whose page is open in the browser of a Windows or Linux
  /// computer. Nothing tells the App that the user closed that page: coming
  /// back to the App ends the wait, and where the desktop does not report
  /// that, [cancel] does.
  static ValueListenable<SocialProvider?> get waiting => _waiting;
  static final _waiting = ValueNotifier<SocialProvider?>(null);
  static Completer<void>? _cancelled;

  static void cancel() {
    final cancelled = _cancelled;
    if (cancelled != null && !cancelled.isCompleted) cancelled.complete();
  }

  /// Windows and Linux receive the browser's answer on a loopback address.
  static bool get _desktop =>
      debugDesktop || Platform.isWindows || Platform.isLinux;

  static bool get googleAvailable => _desktop
      ? _googleDesktopClient.id.isNotEmpty &&
            _googleDesktopClient.secret.isNotEmpty
      : googleClientId.isNotEmpty &&
            (Platform.isIOS || Platform.isMacOS || Platform.isAndroid);

  /// Apple Web Services ID used for Sign in with Apple on macOS (Developer ID
  /// direct distribution), Android, Windows and Linux, where the native
  /// applesignin entitlement is unavailable.
  static const defaultAppleWebClientId = 'com.openplayx.web';
  static const defaultAppleWebRedirectUri =
      'https://openplayx.com/account/oauth/app-callback';
  static const appleCallbackScheme = 'com.openplayx.client';

  static String get appleWebClientId => const String.fromEnvironment(
    'APPLE_WEB_CLIENT_ID',
    defaultValue: defaultAppleWebClientId,
  );

  static String get appleWebRedirectUri => const String.fromEnvironment(
    'APPLE_WEB_REDIRECT_URI',
    defaultValue: defaultAppleWebRedirectUri,
  );

  /// iOS uses native Sign in with Apple; the others use Apple's Web OAuth flow
  /// via the `com.openplayx.web` Services ID and the stateless
  /// `/account/oauth/app-callback` relay. Opt out with APPLE_SIGNIN=false.
  static bool get appleAvailable =>
      const bool.fromEnvironment('APPLE_SIGNIN', defaultValue: true) &&
      (_desktop || Platform.isIOS || Platform.isMacOS || Platform.isAndroid);

  static bool available(SocialProvider provider) => switch (provider) {
    SocialProvider.google => googleAvailable,
    SocialProvider.apple => appleAvailable,
  };

  static String _random() =>
      base64UrlEncode(List.generate(32, (_) => Random.secure().nextInt(256)))
          .replaceAll('=', '');

  /// Returns null when the user cancels.
  static Future<SocialCredential?> signIn(SocialProvider provider) =>
      switch (provider) {
        SocialProvider.google => _google(),
        SocialProvider.apple => _apple(),
      };

  static Future<SocialCredential?> _apple() =>
      Platform.isIOS ? _appleNative() : _appleWeb();

  static Future<SocialCredential?> _appleNative() async {
    final nonce = _random();
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        // Email is mandatory for the account; Apple only shares it when
        // requested (the user may choose a private relay address).
        scopes: const [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: sha256.convert(utf8.encode(nonce)).toString(),
      );
      final token = credential.identityToken;
      if (token == null || token.isEmpty) {
        throw const SocialSignInException('oauth_failed');
      }
      final name = [
        credential.givenName,
        credential.familyName,
      ].whereType<String>().where((s) => s.trim().isNotEmpty).join(' ');
      return SocialCredential(
        SocialProvider.apple,
        token,
        nonce: nonce,
        displayName: name.isEmpty ? null : name,
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) return null;
      throw appleSignInFailure(e.code);
    }
  }

  static Future<SocialCredential?> _appleWeb() async {
    final clientId = appleWebClientId;
    if (clientId.isEmpty) {
      throw const SocialSignInException('oauth_not_configured');
    }
    // Apple only accepts registered https addresses, so the relay learns the
    // loopback port from the state and redirects to that port on 127.0.0.1.
    final listener = _desktop ? await _listen() : null;
    final loopback = listener?.redirect;
    final state = loopback == null
        ? _random()
        : 'loopback-${loopback.port}-${_random()}';
    final nonce = _random();
    final login = Uri.https('appleid.apple.com', '/auth/authorize', {
      'client_id': clientId,
      'response_type': 'code id_token',
      'response_mode': 'form_post',
      'scope': 'name email',
      'redirect_uri': appleWebRedirectUri,
      'state': state,
      // The loopback address, which browsers keep in their history, carries
      // the ID token. With a hash in it, the token alone cannot sign in.
      'nonce': loopback == null
          ? nonce
          : sha256.convert(utf8.encode(nonce)).toString(),
    });
    final callback = listener == null
        ? await _browse(login, appleCallbackScheme)
        : await _browseDesktop(SocialProvider.apple, login, listener);
    if (callback == null) return null;
    return parseAppleWebCallback(
      callback,
      expectedState: state,
      nonce: nonce,
      loopback: loopback,
    );
  }

  /// Opens [login] in the system browser and returns the address it was sent
  /// back to, or null when the user cancels.
  static Future<String?> _browse(Uri login, String answerTo) async {
    try {
      return await (debugBrowser?.call(login, answerTo) ??
          FlutterWebAuth2.authenticate(
            url: login.toString(),
            callbackUrlScheme: answerTo,
            options: const FlutterWebAuth2Options(
              preferEphemeral: true,
              useWebview: false,
            ),
          ));
    } on PlatformException catch (e) {
      if (e.code == 'CANCELED' || e.code == 'cancelled') return null;
      throw const SocialSignInException('oauth_failed');
    }
  }

  static SocialCredential? parseAppleWebCallback(
    String callback, {
    required String expectedState,
    required String nonce,
    Uri? loopback,
  }) {
    final uri = Uri.parse(callback);
    if (loopback != null
        ? uri.scheme != loopback.scheme ||
              uri.host != loopback.host ||
              uri.port != loopback.port ||
              uri.path != loopback.path
        : uri.scheme != appleCallbackScheme ||
              uri.host != 'oauth' ||
              uri.path != '/apple') {
      throw const SocialSignInException('oauth_failed');
    }
    final params = uri.fragment.isNotEmpty
        ? Uri.splitQueryString(uri.fragment)
        : uri.queryParameters;
    if (params['state'] != expectedState) {
      throw const SocialSignInException('oauth_failed');
    }
    final err = params['error'];
    if (err != null && err.isNotEmpty) {
      if (err == 'user_cancelled_authorize' || err == 'access_denied') {
        return null;
      }
      throw const SocialSignInException('oauth_failed');
    }
    final idToken = params['id_token'];
    if (idToken == null || idToken.isEmpty) {
      throw const SocialSignInException('oauth_failed');
    }
    final displayName = params['display_name']?.trim();
    return SocialCredential(
      SocialProvider.apple,
      idToken,
      nonce: nonce,
      displayName: (displayName == null || displayName.isEmpty)
          ? null
          : displayName,
    );
  }

  static Future<OAuthLoopback> _listen() async {
    try {
      return await OAuthLoopback.bind([Uri.http('127.0.0.1', '/')]);
    } on PluginException {
      throw const SocialSignInException('oauth_failed');
    }
  }

  /// Like [_browse], with the answer arriving at [listener], which is closed
  /// afterwards.
  static Future<String?> _browseDesktop(
    SocialProvider provider,
    Uri login,
    OAuthLoopback listener,
  ) async {
    final cancelled = _cancelled = Completer<void>();
    // The button offers the next sign-in at once but stays disabled for a
    // moment: a click meant for cancelling must not open the browser again.
    Timer? back;
    final lifecycle = AppLifecycleListener(
      onResume: () {
        if (_waiting.value == null) return;
        _waiting.value = null;
        back = Timer(const Duration(seconds: 1), () {
          if (!cancelled.isCompleted) cancelled.complete();
        });
      },
    );
    try {
      if (debugBrowser != null) {
        return await _browse(login, listener.redirect.origin);
      }
      var opened = false;
      try {
        opened =
            await (debugLaunch?.call(login) ??
                launchUrl(login, mode: LaunchMode.externalApplication));
      } on PlatformException {
        // Reported like a refused launch.
      }
      if (!opened) throw const SocialSignInException('oauth_failed');
      _waiting.value = provider;
      final callback = await listener.callback(
        timeout: const Duration(minutes: 5),
        cancelled: cancelled.future,
      );
      if (callback == null) return null;
      try {
        await WindowToFront.activate();
      } catch (_) {
        // The answer counts, also when the window stays behind the browser.
      }
      return callback.toString();
    } on PluginException {
      return null; // Nobody answered in time.
    } finally {
      back?.cancel();
      lifecycle.dispose();
      if (identical(_cancelled, cancelled)) {
        _cancelled = null;
        _waiting.value = null;
      }
      await listener.close();
    }
  }

  static Future<SocialCredential?> _google() async {
    final desktop = _desktop;
    final clientId = desktop ? _googleDesktopClient.id : googleClientId;
    if (clientId.isEmpty || (desktop && _googleDesktopClient.secret.isEmpty)) {
      throw const SocialSignInException('oauth_not_configured');
    }
    final listener = desktop ? await _listen() : null;
    final redirect = listener != null
        ? listener.redirect
        : CloudOAuthApp(SourceKind.googledrive, clientId: clientId).redirect;
    final state = _random(), verifier = _random(), nonce = _random();
    final login = Uri.https('accounts.google.com', '/o/oauth2/v2/auth', {
      'client_id': clientId,
      'response_type': 'code',
      'redirect_uri': redirect.toString(),
      'scope': 'openid email profile',
      'state': state,
      'nonce': nonce,
      'prompt': 'select_account',
      'code_challenge_method': 'S256',
      'code_challenge': base64UrlEncode(
        sha256.convert(ascii.encode(verifier)).bytes,
      ).replaceAll('=', ''),
    });
    final callback = listener == null
        ? await _browse(login, redirect.scheme)
        : await _browseDesktop(SocialProvider.google, login, listener);
    if (callback == null) return null;
    final uri = Uri.parse(callback);
    if (uri.scheme != redirect.scheme ||
        uri.path != redirect.path ||
        (desktop && uri.port != redirect.port) ||
        uri.queryParameters['state'] != state) {
      throw const SocialSignInException('oauth_failed');
    }
    if (uri.queryParameters['error'] == 'access_denied') return null;
    final code = uri.queryParameters['code'];
    if (code == null || code.isEmpty) {
      throw const SocialSignInException('oauth_failed');
    }
    final idToken = await _exchange(clientId, {
      'grant_type': 'authorization_code',
      'code': code,
      'code_verifier': verifier,
      'redirect_uri': redirect.toString(),
      if (desktop) 'client_secret': _googleDesktopClient.secret,
    });
    return SocialCredential(SocialProvider.google, idToken, nonce: nonce);
  }

  static Future<String> _exchange(
    String clientId,
    Map<String, String> fields,
  ) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 30);
    try {
      final request = await client
          .postUrl(Uri.https('oauth2.googleapis.com', '/token'))
          .timeout(const Duration(seconds: 30));
      request.followRedirects = false;
      request.headers.contentType = ContentType(
        'application',
        'x-www-form-urlencoded',
      );
      request.write(
        Uri(queryParameters: {'client_id': clientId, ...fields}).query,
      );
      final response = await request.close().timeout(
        const Duration(seconds: 30),
      );
      final body = await utf8.decoder
          .bind(response)
          .join()
          .timeout(const Duration(seconds: 30));
      if (response.statusCode != 200) {
        throw const SocialSignInException('oauth_failed');
      }
      final token = (jsonDecode(body) as Map<String, dynamic>)['id_token'];
      if (token is! String || token.isEmpty) {
        throw const SocialSignInException('oauth_failed');
      }
      return token;
    } on SocketException {
      throw const SocialSignInException('network');
    } on TimeoutException {
      throw const SocialSignInException('network');
    } on FormatException {
      throw const SocialSignInException('oauth_failed');
    } finally {
      client.close(force: true);
    }
  }
}
