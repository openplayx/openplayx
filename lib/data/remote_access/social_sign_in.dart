import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../sources/source_config.dart';
import '../sources/cloud_oauth.dart';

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
  const SocialSignInException(this.code);
  final String code;
  @override
  String toString() => 'SocialSignInException($code)';
}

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

  static bool get googleAvailable =>
      googleClientId.isNotEmpty &&
      (Platform.isIOS || Platform.isMacOS || Platform.isAndroid);

  /// Apple Web Services ID used for Sign in with Apple on macOS (Developer ID
  /// direct distribution) and Android, where the native applesignin
  /// entitlement is unavailable.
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

  /// iOS uses native Sign in with Apple; macOS and Android use Apple's Web
  /// OAuth flow via the `com.openplayx.web` Services ID and the stateless
  /// `/account/oauth/app-callback` relay. Opt out with APPLE_SIGNIN=false.
  static bool get appleAvailable =>
      const bool.fromEnvironment('APPLE_SIGNIN', defaultValue: true) &&
      (Platform.isIOS || Platform.isMacOS || Platform.isAndroid);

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
      throw const SocialSignInException('oauth_failed');
    }
  }

  static Future<SocialCredential?> _appleWeb() async {
    final clientId = appleWebClientId;
    if (clientId.isEmpty) {
      throw const SocialSignInException('oauth_not_configured');
    }
    final state = _random(), nonce = _random();
    final login = Uri.https('appleid.apple.com', '/auth/authorize', {
      'client_id': clientId,
      'response_type': 'code id_token',
      'response_mode': 'form_post',
      'scope': 'name email',
      'redirect_uri': appleWebRedirectUri,
      'state': state,
      'nonce': nonce,
    });
    final String callback;
    try {
      callback = await FlutterWebAuth2.authenticate(
        url: login.toString(),
        callbackUrlScheme: appleCallbackScheme,
        options: const FlutterWebAuth2Options(
          preferEphemeral: true,
          useWebview: false,
        ),
      );
    } on PlatformException catch (e) {
      if (e.code == 'CANCELED' || e.code == 'cancelled') return null;
      throw const SocialSignInException('oauth_failed');
    }
    return parseAppleWebCallback(callback, expectedState: state, nonce: nonce);
  }

  static SocialCredential? parseAppleWebCallback(
    String callback, {
    required String expectedState,
    required String nonce,
  }) {
    final uri = Uri.parse(callback);
    if (uri.scheme != appleCallbackScheme ||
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

  static Future<SocialCredential?> _google() async {
    final clientId = googleClientId;
    if (clientId.isEmpty) {
      throw const SocialSignInException('oauth_not_configured');
    }
    final redirect = CloudOAuthApp(
      SourceKind.googledrive,
      clientId: clientId,
    ).redirect;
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
    final String callback;
    try {
      callback = await FlutterWebAuth2.authenticate(
        url: login.toString(),
        callbackUrlScheme: redirect.scheme,
        options: const FlutterWebAuth2Options(
          preferEphemeral: true,
          useWebview: false,
        ),
      );
    } on PlatformException catch (e) {
      if (e.code == 'CANCELED' || e.code == 'cancelled') return null;
      throw const SocialSignInException('oauth_failed');
    }
    final uri = Uri.parse(callback);
    if (uri.scheme != redirect.scheme ||
        uri.path != redirect.path ||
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
