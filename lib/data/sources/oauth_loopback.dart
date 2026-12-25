import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../core/capabilities/source_capability.dart';
import '../../l10n/l10n.dart';

/// Receives one OAuth redirect on this computer (RFC 8252 §7.3), for systems
/// that cannot hand a custom URL scheme back to the app. It listens on the
/// IPv4 loopback address only. The caller verifies the result, and must call
/// [close] in any case.
class OAuthLoopback {
  OAuthLoopback._(this._server, this.redirect) {
    _requests = _server.listen(_handle, onError: (_) {});
  }

  /// Listens for the first of [redirects] whose port is free. One without a
  /// port gets any free port.
  static Future<OAuthLoopback> bind(List<Uri> redirects) async {
    for (final redirect in redirects) {
      if (!accepts(redirect)) continue;
      try {
        final server = await HttpServer.bind(
          InternetAddress.loopbackIPv4,
          redirect.hasPort ? redirect.port : 0,
        );
        return OAuthLoopback._(server, redirect.replace(port: server.port));
      } on SocketException {
        // Taken by another program: try the next one.
      }
    }
    throw PluginException(
      'unavailable',
      appStrings.cloudPortInUse,
      retryable: true,
    );
  }

  /// Whether [redirect] leads to this computer and nowhere else.
  static bool accepts(Uri redirect) =>
      redirect.scheme == 'http' &&
      (redirect.host == '127.0.0.1' || redirect.host == 'localhost') &&
      redirect.userInfo.isEmpty &&
      !redirect.hasQuery &&
      !redirect.hasFragment;

  final HttpServer _server;
  late final StreamSubscription<HttpRequest> _requests;
  final _callback = Completer<Uri?>();

  /// The redirect with the port that is listened on.
  final Uri redirect;

  /// The address the browser was sent to, unverified; null once [cancelled]
  /// completes.
  Future<Uri?> callback({required Duration timeout, Future<void>? cancelled}) =>
      Future.any([
        _callback.future,
        if (cancelled != null) cancelled.then((_) => null),
      ]).timeout(
        timeout,
        onTimeout: () => throw PluginException(
          'timeout',
          appStrings.cloudSignInTimedOut,
          retryable: true,
        ),
      );

  Future<void> _handle(HttpRequest request) async {
    final response = request.response;
    // Browsers also ask for an icon, and other pages may try anything.
    final ours =
        !_callback.isCompleted &&
        request.method == 'GET' &&
        request.uri.path == (redirect.path.isEmpty ? '/' : redirect.path) &&
        request.headers.host == redirect.host &&
        (request.headers.port ?? 80) == redirect.port;
    try {
      response.persistentConnection = false;
      if (ours) {
        response.headers
          ..contentType = ContentType.html
          ..set(HttpHeaders.cacheControlHeader, 'no-store')
          ..set('Referrer-Policy', 'no-referrer')
          ..set('Content-Security-Policy', "default-src 'none'");
        final message = const HtmlEscape().convert(appStrings.cloudBrowserDone);
        response.write(
          '<!DOCTYPE html><html><head><meta charset="utf-8">'
          '<title>OpenPlayX</title></head><body><p>$message</p></body></html>',
        );
      } else {
        response.statusCode = HttpStatus.notFound;
      }
      await response.close();
    } catch (_) {
      // The browser went away; what it sent still counts.
    }
    if (ours && !_callback.isCompleted) {
      _callback.complete(
        Uri.parse('${redirect.origin}${redirect.path}?${request.uri.query}'),
      );
    }
  }

  Future<void> close() async {
    await _requests.cancel();
    await _server.close(force: true);
  }
}
