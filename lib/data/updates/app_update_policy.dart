import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../configuration/server_environment.dart';
import '../storage/app_directories.dart';
import 'app_update_installation.dart';

enum AppUpdateScope { none, sync, app }

class AppUpdatePolicy {
  AppUpdatePolicy.fromJson(Map<String, dynamic> json, String channel)
    : latestBuild = json['latestBuild'] as int,
      minimumBuild = json['minSupportedBuild'] as int,
      latestVersion = json['latestVersion'] as String,
      scope = AppUpdateScope.values.byName(json['scope'] as String),
      updateUrl = Uri.parse(json['updateUrl'] as String) {
    final trustedStore = switch (channel) {
      'google-play' || 'google-play-tv' => 'play.google.com',
      'ios-app-store' || 'mac-app-store' || 'tvos' => 'apps.apple.com',
      _ => 'openplayx.com',
    };
    if (json['channel'] != channel ||
        latestBuild < 0 ||
        latestBuild > 2147483647 ||
        minimumBuild < 0 ||
        minimumBuild > latestBuild ||
        (minimumBuild == 0) != (scope == AppUpdateScope.none) ||
        (latestBuild > 0 &&
            !RegExp(r'^\d+\.\d+\.\d+$').hasMatch(latestVersion)) ||
        updateUrl.scheme != 'https' ||
        updateUrl.host != trustedStore ||
        updateUrl.hasPort ||
        updateUrl.userInfo.isNotEmpty) {
      throw const FormatException('Invalid app update policy');
    }
  }

  final int latestBuild;
  final int minimumBuild;
  final String latestVersion;
  final AppUpdateScope scope;
  final Uri updateUrl;
}

class AppUpdatePolicyService extends ChangeNotifier {
  AppUpdatePolicyService({
    Future<AppUpdateInstallation?> Function()? installation,
    Future<http.Response> Function(Uri)? fetch,
    Future<File> Function()? cache,
    DateTime Function()? now,
  }) : _installation = installation ?? AppUpdateInstallation.installed,
       _fetch = fetch ?? _get,
       _cache = cache ?? _defaultCache,
       _now = now ?? DateTime.now;

  static const pollInterval = Duration(minutes: 2);
  static const cacheLifetime = Duration(minutes: 15);

  final Future<AppUpdateInstallation?> Function() _installation;
  final Future<http.Response> Function(Uri) _fetch;
  final Future<File> Function() _cache;
  final DateTime Function() _now;
  AppUpdateInstallation? _installed;
  AppUpdatePolicy? _policy;
  Future<void>? _initializing;
  Future<bool>? _pending;
  DateTime? _attemptedAt;
  DateTime? _receivedAt;
  Timer? _expiry;
  bool _disposed = false;

  AppUpdateInstallation? get installed => _installed;
  bool get checking => _pending != null;
  AppUpdatePolicy? get current {
    final received = _receivedAt;
    if (received == null) return null;
    final age = _now().difference(received);
    return age.isNegative || age >= cacheLifetime ? null : _policy;
  }

  AppUpdateScope get requiredScope {
    final policy = current;
    return policy != null && _installed!.build < policy.minimumBuild
        ? policy.scope
        : AppUpdateScope.none;
  }

  static Future<File> _defaultCache() async =>
      File('${(await appSupportDirectory()).path}/app-update-policy.json');

  static Future<http.Response> _get(Uri url) async {
    final client = http.Client();
    try {
      final response = await client
          .send(http.Request('GET', url)..followRedirects = false)
          .timeout(const Duration(seconds: 5));
      if (response.contentLength case final int size when size > 4096) {
        throw const FormatException('App update response too large');
      }
      final bytes = <int>[];
      await for (final chunk in response.stream.timeout(
        const Duration(seconds: 5),
      )) {
        if (bytes.length + chunk.length > 4096) {
          throw const FormatException('App update response too large');
        }
        bytes.addAll(chunk);
      }
      return http.Response.bytes(bytes, response.statusCode);
    } finally {
      client.close();
    }
  }

  Future<bool> refresh({bool manual = false}) {
    if (_pending case final pending?) return pending;
    final attempted = _attemptedAt;
    final elapsed = attempted == null ? null : _now().difference(attempted);
    if (!manual &&
        elapsed != null &&
        !elapsed.isNegative &&
        elapsed < pollInterval) {
      return Future.value(current != null);
    }
    _attemptedAt = _now();
    final pending = _refresh().whenComplete(() {
      _pending = null;
      _notify();
    });
    _pending = pending;
    _notify();
    return pending;
  }

  Uri _endpoint(String channel) => ServerEnvironment.origin
      .resolve('/v1/app/update-policy')
      .replace(queryParameters: {'channel': channel});

  Future<void> _load() async {
    _installed = await _installation();
    final installed = _installed;
    if (installed == null) return;
    try {
      final saved = jsonDecode(await (await _cache()).readAsString()) as Map;
      if (saved['endpoint'] != _endpoint(installed.channel).toString()) return;
      _accept(
        saved['policy'] as Map<String, dynamic>,
        DateTime.parse(saved['receivedAt'] as String),
        installed.channel,
      );
    } catch (_) {
      // An unreadable cache is equivalent to an offline first launch.
    }
  }

  Future<bool> _refresh() async {
    try {
      await (_initializing ??= _load());
      final installed = _installed;
      if (installed == null || _disposed) return false;
      final endpoint = _endpoint(installed.channel);
      final response = await _fetch(endpoint)
          .timeout(const Duration(seconds: 8));
      if (response.statusCode != 200) return false;
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final received = _now();
      _accept(data, received, installed.channel);
      try {
        final file = await _cache();
        await file.parent.create(recursive: true);
        final staging = await file.parent.createTemp('.app-update-');
        try {
          final temp = File('${staging.path}/policy.json');
          await temp.writeAsString(
            jsonEncode({
              'endpoint': endpoint.toString(),
              'receivedAt': received.toUtc().toIso8601String(),
              'policy': data,
            }),
            flush: true,
          );
          await temp.rename(file.path);
        } finally {
          await staging.delete(recursive: true);
        }
      } on FileSystemException {
        // The freshly received policy is still usable for this session.
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  void _accept(Map<String, dynamic> data, DateTime received, String channel) {
    final age = _now().difference(received);
    if (_disposed || age.isNegative || age >= cacheLifetime) return;
    final policy = AppUpdatePolicy.fromJson(data, channel);
    _expiry?.cancel();
    _policy = policy;
    _receivedAt = received;
    _expiry = Timer(cacheLifetime - age, _notify);
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _expiry?.cancel();
    super.dispose();
  }
}
