import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/app_platform.dart';
import '../../core/capabilities/source_capability.dart';
import '../../l10n/l10n.dart';
import 'oauth_loopback.dart';
import 'source_config.dart';

/// Public application IDs are supplied by the publisher, never by end users.
class CloudOAuthApp {
  /// Public Microsoft Entra native app client ID (PKCE, personal accounts).
  static const defaultOneDriveClientId = '8ebd85e4-47bb-4a37-b905-ec371f2ed558';

  /// Public iOS-type OAuth client ID (shared across iOS, macOS, and Android).
  static const defaultGoogleClientId =
      '1036011608594-05fgrt9mdu9jolhve40rv7a55gub9v10.apps.googleusercontent.com';

  /// Public Dropbox Scoped App key (PKCE, no client secret).
  static const defaultDropboxClientId = 'ru75cnr96xg9igz';

  CloudOAuthApp(this.kind, {String? clientId, Uri? redirect})
    : clientId = clientId ?? _clientId(kind),
      redirect = redirect ?? _redirect(kind, clientId ?? _clientId(kind)),
      clientSecret = '',
      loopbackRedirects = const [];

  /// Windows and Linux: the redirect leads to this computer. What the
  /// provider has registered for it is a build setting, see
  /// `docs/cloud_drive_sources.md`; without it sign-in is not offered.
  CloudOAuthApp.desktop(
    this.kind, {
    String? clientId,
    String? clientSecret,
    List<Uri>? redirects,
  }) : clientId =
           clientId ??
           (kind == SourceKind.googledrive
               ? const String.fromEnvironment('GOOGLE_DRIVE_DESKTOP_CLIENT_ID')
               : _clientId(kind)),
       clientSecret =
           clientSecret ??
           (kind == SourceKind.googledrive
               ? const String.fromEnvironment(
                   'GOOGLE_DRIVE_DESKTOP_CLIENT_SECRET',
                 )
               : ''),
       loopbackRedirects = redirects ?? _desktopRedirects(kind),
       redirect = Uri();

  CloudOAuthApp._at(CloudOAuthApp app, this.redirect)
    : kind = app.kind,
      clientId = app.clientId,
      clientSecret = app.clientSecret,
      loopbackRedirects = app.loopbackRedirects;

  /// The app as this device signs in to it and refreshes its tokens.
  factory CloudOAuthApp.forDevice(SourceKind kind) => CloudOAuth.usesLoopback
      ? CloudOAuth._desktopApp(kind)
      : CloudOAuthApp(kind);

  static List<Uri> _desktopRedirects(SourceKind kind) => switch (kind) {
    // Google accepts any port of a desktop client without registration.
    SourceKind.googledrive => [Uri.parse('http://127.0.0.1/oauth/googledrive')],
    SourceKind.onedrive => parseRedirects(
      const String.fromEnvironment('ONEDRIVE_DESKTOP_REDIRECT_URI'),
    ),
    _ => parseRedirects(
      const String.fromEnvironment('DROPBOX_DESKTOP_REDIRECT_URI'),
    ),
  };

  /// Addresses separated by commas; what does not lead to this computer is
  /// left out.
  static List<Uri> parseRedirects(String value) => [
    for (final part in value.split(','))
      if (Uri.tryParse(part.trim()) case final uri?
          when OAuthLoopback.accepts(uri))
        uri,
  ];

  static String _clientId(SourceKind kind) => switch (kind) {
    SourceKind.onedrive =>
      const bool.hasEnvironment('ONEDRIVE_CLIENT_ID')
          ? const String.fromEnvironment('ONEDRIVE_CLIENT_ID')
          : defaultOneDriveClientId,
    SourceKind.googledrive =>
      const bool.hasEnvironment('GOOGLE_DRIVE_CLIENT_ID')
          ? const String.fromEnvironment('GOOGLE_DRIVE_CLIENT_ID')
          : defaultGoogleClientId,
    _ =>
      const bool.hasEnvironment('DROPBOX_CLIENT_ID')
          ? const String.fromEnvironment('DROPBOX_CLIENT_ID')
          : defaultDropboxClientId,
  };

  /// Google accepts only its reverse client ID as a native app scheme.
  static Uri _redirect(
    SourceKind kind,
    String clientId,
  ) => Uri.parse(switch (kind) {
    SourceKind.onedrive => const String.fromEnvironment(
      'ONEDRIVE_REDIRECT_URI',
      defaultValue: 'com.openplayx.client://oauth/onedrive',
    ),
    SourceKind.googledrive =>
      const String.fromEnvironment('GOOGLE_DRIVE_REDIRECT_URI').isNotEmpty
          ? const String.fromEnvironment('GOOGLE_DRIVE_REDIRECT_URI')
          : clientId.endsWith(_googleSuffix)
          ? 'com.googleusercontent.apps.'
                '${clientId.substring(0, clientId.length - _googleSuffix.length)}'
                ':/oauth2redirect'
          : 'com.openplayx.client://oauth/googledrive',
    _ => const String.fromEnvironment(
      'DROPBOX_REDIRECT_URI',
      defaultValue: 'com.openplayx.client://oauth/dropbox',
    ),
  });
  static const _googleSuffix = '.apps.googleusercontent.com';

  bool get configured => clientId.isNotEmpty;

  /// Whether a desktop can sign in with what the build provides.
  bool get loopbackConfigured =>
      configured &&
      loopbackRedirects.isNotEmpty &&
      switch (kind) {
        SourceKind.googledrive => clientSecret.isNotEmpty,
        // Microsoft ignores the port of localhost, but of no other host.
        SourceKind.onedrive => loopbackRedirects.every(
          (uri) => uri.hasPort || uri.host == 'localhost',
        ),
        // Dropbox compares the whole address, port included.
        _ => loopbackRedirects.every((uri) => uri.hasPort),
      };

  /// The app with the address one sign-in listens on.
  CloudOAuthApp listeningAt(Uri redirect) => CloudOAuthApp._at(this, redirect);

  final SourceKind kind;
  final String clientId;

  /// Google's desktop clients have one and document it as not confidential.
  /// Empty for every other app.
  final String clientSecret;
  final List<Uri> loopbackRedirects;
  final Uri redirect;
  Uri get authorize => Uri.parse(switch (kind) {
    SourceKind.onedrive =>
      'https://login.microsoftonline.com/consumers/oauth2/v2.0/authorize',
    SourceKind.googledrive => 'https://accounts.google.com/o/oauth2/v2/auth',
    _ => 'https://www.dropbox.com/oauth2/authorize',
  });
  Uri get token => Uri.parse(switch (kind) {
    SourceKind.onedrive =>
      'https://login.microsoftonline.com/consumers/oauth2/v2.0/token',
    SourceKind.googledrive => 'https://oauth2.googleapis.com/token',
    _ => 'https://api.dropboxapi.com/oauth2/token',
  });
  String get scope => switch (kind) {
    SourceKind.onedrive => 'Files.Read offline_access',
    SourceKind.googledrive => 'https://www.googleapis.com/auth/drive.readonly',
    _ => 'files.metadata.read files.content.read',
  };
}

class CloudTokens {
  const CloudTokens(this.accessToken, this.refreshToken, this.expiresAt);
  final String accessToken;
  final String refreshToken;
  final DateTime expiresAt;
  bool get needsRefresh =>
      expiresAt.isBefore(DateTime.now().add(const Duration(minutes: 2)));
  String encode() => jsonEncode({
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'expiresAt': expiresAt.toUtc().toIso8601String(),
  });
  factory CloudTokens.decode(String value) {
    try {
      final j = jsonDecode(value) as Map<String, dynamic>;
      return CloudTokens(
        j['accessToken'] as String,
        j['refreshToken'] as String,
        DateTime.parse(j['expiresAt'] as String),
      );
    } catch (_) {
      throw PluginException('authRequired', appStrings.cloudReauthorize);
    }
  }
}

/// One attempt owns its state and verifier. Never logs tokens or callback URLs.
class CloudOAuthAttempt {
  CloudOAuthAttempt(this.app) : state = _random(), verifier = _random();
  final CloudOAuthApp app;
  final String state;
  final String verifier;
  static String _random() =>
      base64UrlEncode(List.generate(32, (_) => Random.secure().nextInt(256)))
          .replaceAll('=', '');
  Uri get loginUri => app.authorize.replace(
    queryParameters: {
      'client_id': app.clientId,
      'response_type': 'code',
      'redirect_uri': app.redirect.toString(),
      'state': state,
      'scope': app.scope,
      'code_challenge_method': 'S256',
      'code_challenge': base64UrlEncode(
        sha256.convert(ascii.encode(verifier)).bytes,
      ).replaceAll('=', ''),
      if (app.kind == SourceKind.dropbox) 'token_access_type': 'offline',
      if (app.kind == SourceKind.onedrive) 'prompt': 'select_account',
      // Google returns a refresh token only for offline access with consent.
      if (app.kind == SourceKind.googledrive) ...{
        'access_type': 'offline',
        'prompt': 'select_account consent',
      },
    },
  );
  String? code(Uri callback) {
    if (callback.scheme != app.redirect.scheme ||
        callback.host != app.redirect.host ||
        callback.port != app.redirect.port ||
        callback.path != app.redirect.path ||
        callback.hasFragment ||
        callback.queryParametersAll.values.any((v) => v.length != 1) ||
        callback.queryParameters['state'] != state) {
      throw PluginException('authRequired', appStrings.cloudCallbackInvalid);
    }
    if (callback.queryParameters['error'] == 'access_denied') return null;
    final value = callback.queryParameters['code'];
    if (callback.queryParameters.containsKey('error') ||
        value == null ||
        value.isEmpty) {
      throw PluginException('authRequired', appStrings.cloudSignInFailed);
    }
    return value;
  }
}

class CloudOAuth {
  /// Windows and Linux receive the browser's answer over a loopback address.
  /// Smart TV engines can report Linux, but have no browser to sign in with.
  static bool get usesLoopback =>
      debugDesktopApp != null ||
      (Platform.isWindows || Platform.isLinux) && !AppPlatform.isSmartTv;

  /// Makes this device behave like a Windows or Linux one with these apps.
  @visibleForTesting
  static CloudOAuthApp Function(SourceKind kind)? debugDesktopApp;

  static CloudOAuthApp _desktopApp(SourceKind kind) =>
      debugDesktopApp?.call(kind) ?? CloudOAuthApp.desktop(kind);

  /// Whether this build can sign in to [kind] on this device. Drives that are
  /// already set up do not depend on it.
  static bool available(SourceKind kind) {
    if (!kind.oauth) return true;
    if (usesLoopback) return _desktopApp(kind).loopbackConfigured;
    return (Platform.isMacOS || Platform.isIOS || Platform.isAndroid) &&
        CloudOAuthApp(kind).configured;
  }

  /// Returns null when the user cancels. [cancelled] ends the wait for the
  /// browser where the system does not report a closed sign-in page.
  static Future<CloudTokens?> signIn(
    SourceKind kind, {
    Future<void>? cancelled,
  }) async {
    if (!available(kind)) {
      throw PluginException('unsupported', appStrings.cloudNotConfigured);
    }
    if (usesLoopback) {
      return signInWithLoopback(_desktopApp(kind), cancelled: cancelled);
    }
    final app = CloudOAuthApp(kind);
    final attempt = CloudOAuthAttempt(app);
    try {
      final callback = await FlutterWebAuth2.authenticate(
        url: attempt.loginUri.toString(),
        callbackUrlScheme: app.redirect.scheme,
        options: const FlutterWebAuth2Options(
          preferEphemeral: true,
          useWebview: false,
        ),
      );
      final code = attempt.code(Uri.parse(callback));
      if (code == null) return null;
      return await exchange(app, {
        'grant_type': 'authorization_code',
        'code': code,
        'code_verifier': attempt.verifier,
        'redirect_uri': app.redirect.toString(),
      });
    } on PlatformException catch (e) {
      if (e.code == 'CANCELED' || e.code == 'cancelled') return null;
      throw PluginException('authRequired', appStrings.cloudSignInFailed);
    }
  }

  /// Signs in with the system browser and a redirect to this computer.
  static Future<CloudTokens?> signInWithLoopback(
    CloudOAuthApp app, {
    Future<void>? cancelled,
    Duration timeout = const Duration(minutes: 5),
    Future<bool> Function(Uri uri)? openBrowser,
    Future<CloudTokens> Function(CloudOAuthApp app, Map<String, String> fields)?
    exchangeCode,
  }) async {
    final loopback = await OAuthLoopback.bind(app.loopbackRedirects);
    final Uri? callback;
    final CloudOAuthAttempt attempt;
    try {
      attempt = CloudOAuthAttempt(app.listeningAt(loopback.redirect));
      var opened = false;
      try {
        opened =
            await (openBrowser?.call(attempt.loginUri) ??
                launchUrl(
                  attempt.loginUri,
                  mode: LaunchMode.externalApplication,
                ));
      } on PlatformException {
        // Reported like a refused launch.
      }
      if (!opened) {
        throw PluginException('unsupported', appStrings.openBrowserFailed);
      }
      callback = await loopback.callback(
        timeout: timeout,
        cancelled: cancelled,
      );
    } finally {
      await loopback.close();
    }
    if (callback == null) return null;
    final code = attempt.code(callback);
    if (code == null) return null;
    return (exchangeCode ?? exchange)(attempt.app, {
      'grant_type': 'authorization_code',
      'code': code,
      'code_verifier': attempt.verifier,
      'redirect_uri': attempt.app.redirect.toString(),
    });
  }

  static Future<CloudTokens> refresh(SourceKind kind, CloudTokens old) =>
      exchange(CloudOAuthApp.forDevice(kind), {
        'grant_type': 'refresh_token',
        'refresh_token': old.refreshToken,
      }, previous: old);

  static Future<CloudTokens> exchange(
    CloudOAuthApp app,
    Map<String, String> fields, {
    CloudTokens? previous,
  }) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 30);
    try {
      if (!app.configured) {
        throw PluginException('unsupported', appStrings.cloudNotConfigured);
      }
      final request = await client
          .postUrl(app.token)
          .timeout(const Duration(seconds: 30));
      request.followRedirects = false;
      request.headers.contentType = ContentType(
        'application',
        'x-www-form-urlencoded',
      );
      request.write(
        Uri(
          queryParameters: {
            'client_id': app.clientId,
            if (app.clientSecret.isNotEmpty) 'client_secret': app.clientSecret,
            ...fields,
            if (app.kind == SourceKind.onedrive) 'scope': app.scope,
          },
        ).query,
      );
      final response = await request.close().timeout(
        const Duration(seconds: 30),
      );
      if (response.statusCode != 200) {
        await response.drain<void>();
        if (response.statusCode == 429 || response.statusCode >= 500) {
          throw PluginException(
            'networkUnavailable',
            appStrings.errSourceUnreachable,
            retryable: true,
          );
        }
        throw PluginException('authRequired', appStrings.cloudReauthorize);
      }
      final body = await utf8.decoder
          .bind(response)
          .join()
          .timeout(const Duration(seconds: 30));
      final j = jsonDecode(body) as Map<String, dynamic>;
      final access = j['access_token'] as String? ?? '';
      final refresh =
          j['refresh_token'] as String? ?? previous?.refreshToken ?? '';
      if (access.isEmpty ||
          refresh.isEmpty ||
          j['expires_in'] is! num ||
          (j['expires_in'] as num) <= 0) {
        throw PluginException('authRequired', appStrings.cloudReauthorize);
      }
      return CloudTokens(
        access,
        refresh,
        DateTime.now().add(Duration(seconds: (j['expires_in'] as num).toInt())),
      );
    } on SocketException {
      throw PluginException(
        'networkUnavailable',
        appStrings.errSourceUnreachable,
        retryable: true,
      );
    } on TimeoutException {
      throw PluginException(
        'networkUnavailable',
        appStrings.errConnectTimeout,
        retryable: true,
      );
    } on FormatException {
      throw PluginException(
        'networkUnavailable',
        appStrings.errSourceUnreachable,
        retryable: true,
      );
    } finally {
      client.close(force: true);
    }
  }
}

/// Shared by the host for one account instance; merges concurrent refreshes.
class CloudTokenSession {
  CloudTokenSession(
    this.kind,
    this.tokens, {
    required this.persist,
    this.refresh,
  });
  final SourceKind kind;
  CloudTokens tokens;
  final Future<void> Function(CloudTokens) persist;
  final Future<CloudTokens> Function(CloudTokens)? refresh;
  Future<String>? _refreshing;
  bool _closed = false;
  bool get isClosed => _closed;
  final closeListeners = <void Function()>{};
  void close() {
    if (_closed) return;
    _closed = true;
    for (final listener in closeListeners.toList()) {
      listener();
    }
    closeListeners.clear();
  }

  Future<String> access({bool force = false, String? rejectedToken}) async {
    if (_closed) {
      throw PluginException('cancelled', appStrings.errInstanceChanged);
    }
    if (_refreshing != null) return _refreshing!;
    if (force && rejectedToken != null && tokens.accessToken != rejectedToken) {
      return tokens.accessToken;
    }
    if (!force && !tokens.needsRefresh) return tokens.accessToken;
    return _refreshing = (() async {
      try {
        final next =
            await (refresh?.call(tokens) ?? CloudOAuth.refresh(kind, tokens));
        if (_closed) {
          throw PluginException('cancelled', appStrings.errInstanceChanged);
        }
        await persist(next);
        tokens = next;
        return next.accessToken;
      } finally {
        _refreshing = null;
      }
    })();
  }
}
