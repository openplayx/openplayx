import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/app_platform.dart';
import '../configuration/server_environment.dart';
import '../storage/app_directories.dart';
import 'app_update_policy.dart';

enum UpdateCheckResult { available, current, failed, skipped }

class AppRelease {
  const AppRelease(this.tag, this.url, {this.build});
  final String tag;
  final Uri url;
  final int? build;
  String get key => build == null ? tag : '$tag+$build';
}

/// Device-local update preferences; never part of account synchronization.
class AppUpdateService extends ChangeNotifier {
  AppUpdateService({
    Future<http.Response> Function(Uri)? fetch,
    Future<String> Function()? currentVersion,
    Future<File> Function()? stateFile,
    String? platform,
    DateTime Function()? now,
    this.policy,
  }) : _fetch = fetch ?? _get,
       _currentVersion = currentVersion ?? _installedVersion,
       _stateFile = stateFile ?? _defaultStateFile,
       _platform = platform ?? AppPlatform.operatingSystem,
       _now = now ?? DateTime.now;

  static final instance = AppUpdateService(
    policy: kReleaseMode ? AppUpdatePolicyService() : null,
  );
  final AppUpdatePolicyService? policy;
  static Uri get manifestUrl =>
      ServerEnvironment.origin.resolve('/v1/app/releases/latest');
  static final _legacyManifestUrl = Uri.https('openplayx.com', '/release.json');
  static final downloadPageUrl = Uri.https('openplayx.com', '/download/');
  final Future<http.Response> Function(Uri) _fetch;
  final Future<String> Function() _currentVersion;
  final Future<File> Function() _stateFile;
  final String _platform;
  final DateTime Function() _now;
  Future<void>? _loading;
  Future<UpdateCheckResult>? _pending;
  DateTime? _checkedAt;
  String? _ignored;
  DateTime? _firstSeenAt;
  DateTime? _remindedAt;
  String? _presentedTag;
  AppRelease? _release;
  bool get checking => _pending != null;
  AppRelease? get available => _release;
  AppRelease? get reminder {
    final release = _release;
    if (release == null || release.key == _ignored) return null;
    if (_presentedTag == release.key) return release;
    final baseline = _remindedAt ?? _firstSeenAt;
    if (baseline == null) return null;
    final interval = Duration(days: _remindedAt == null ? 3 : 7);
    return _now().difference(baseline) >= interval ? release : null;
  }

  static Future<String> _installedVersion() async =>
      (await PackageInfo.fromPlatform()).version;
  static Future<File> _defaultStateFile() async =>
      File('${(await appSupportDirectory()).path}/update-state.json');
  static Future<http.Response> _get(Uri uri) async {
    final client = http.Client();
    try {
      return await client.get(uri).timeout(const Duration(seconds: 10));
    } finally {
      client.close();
    }
  }

  Future<void> _load() async {
    try {
      final data = jsonDecode(await (await _stateFile()).readAsString()) as Map;
      _ignored = data['ignored'] as String?;
      _checkedAt = DateTime.tryParse(data['checkedAt'] as String? ?? '');
      final tag = data['releaseTag'] as String?;
      if (data['platform'] == _platform &&
          tag != null &&
          RegExp(r'^v\d+\.\d+\.\d+$').hasMatch(tag)) {
        _firstSeenAt =
            DateTime.tryParse(data['firstSeenAt'] as String? ?? '') ?? _now();
        _remindedAt = DateTime.tryParse(data['remindedAt'] as String? ?? '');
        final build = data['releaseBuild'] as int?;
        final cachedPolicy = policy?.current;
        if (build == null && isNewerRelease(tag, await _currentVersion())) {
          _release = AppRelease(tag, downloadPageUrl);
        } else if (build != null &&
            cachedPolicy?.latestBuild == build &&
            cachedPolicy!.latestVersion == tag.substring(1) &&
            policy!.installed!.build < build) {
          _release = AppRelease(tag, cachedPolicy.updateUrl, build: build);
        }
      }
    } catch (_) {
      // Missing or unreadable preferences must not prevent a version check.
    }
  }

  Future<void> _save() async {
    try {
      final file = await _stateFile();
      await file.parent.create(recursive: true);
      await file.writeAsString(
        jsonEncode({
          'ignored': _ignored,
          'firstSeenAt': _firstSeenAt?.toUtc().toIso8601String(),
          'remindedAt': _remindedAt?.toUtc().toIso8601String(),
          'releaseTag': _release?.tag,
          'releaseBuild': _release?.build,
          'platform': _platform,
          'checkedAt': _checkedAt?.toUtc().toIso8601String(),
        }),
        flush: true,
      );
    } catch (_) {
      // Reminders still work when device-local preferences cannot be saved.
    }
  }

  Future<UpdateCheckResult> check({bool manual = false}) {
    if (_pending != null) return _pending!;
    final task = _check(manual);
    _pending = task;
    notifyListeners();
    return task.whenComplete(() {
      _pending = null;
      notifyListeners();
    });
  }

  Future<UpdateCheckResult> _check(bool manual) async {
    final policyService = policy;
    final policyOk = await policyService?.refresh(manual: manual);
    await (_loading ??= _load());
    final updatePolicy = policyService?.current;
    if (updatePolicy != null && updatePolicy.latestBuild > 0) {
      final release = policyService!.installed!.build < updatePolicy.latestBuild
          ? AppRelease(
              'v${updatePolicy.latestVersion}',
              updatePolicy.updateUrl,
              build: updatePolicy.latestBuild,
            )
          : null;
      await _setRelease(release);
      return release == null
          ? UpdateCheckResult.current
          : UpdateCheckResult.available;
    }
    if (_release?.build != null) await _setRelease(null);
    final channel = policyService?.installed?.channel;
    if (channel == 'google-play' ||
        channel == 'google-play-tv' ||
        channel == 'ios-app-store' ||
        channel == 'mac-app-store' ||
        channel == 'tvos') {
      return policyOk == true
          ? UpdateCheckResult.current
          : UpdateCheckResult.failed;
    }
    final elapsed = _checkedAt == null ? null : _now().difference(_checkedAt!);
    if (!manual &&
        elapsed != null &&
        !elapsed.isNegative &&
        elapsed < const Duration(hours: 24)) {
      return UpdateCheckResult.skipped;
    }
    try {
      final response = await _publishedRelease();
      if (response.statusCode != 200) {
        throw const FormatException('HTTP failure');
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final tag = data['tag'] as String;
      if (!RegExp(r'^v\d+\.\d+\.\d+$').hasMatch(tag)) {
        throw const FormatException('Invalid release version');
      }
      final url = Uri.parse(data['url'] as String);
      if (url.toString() !=
          'https://github.com/openplayx/openplayx/releases/tag/$tag') {
        throw const FormatException('Invalid release URL');
      }
      final platforms = channel == 'android-tv'
          ? const ['android-tv']
          : [_platform];
      final supported = (data['assets'] as List).any(
        (asset) => asset is Map && platforms.contains(asset['platform']),
      );
      final newer = isNewerRelease(tag, await _currentVersion());
      final nextRelease = supported && newer
          ? AppRelease(tag, downloadPageUrl)
          : null;
      _checkedAt = _now();
      await _setRelease(nextRelease, saveCheckTime: true);
      return _release == null
          ? UpdateCheckResult.current
          : UpdateCheckResult.available;
    } catch (_) {
      return UpdateCheckResult.failed;
    }
  }

  Future<http.Response> _publishedRelease() async {
    try {
      final response = await _fetch(manifestUrl)
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200 || policy == null) return response;
    } on Exception {
      if (policy == null) rethrow;
    }
    return _fetch(_legacyManifestUrl).timeout(const Duration(seconds: 8));
  }

  Future<void> _setRelease(
    AppRelease? release, {
    bool saveCheckTime = false,
  }) async {
    final changed = release?.key != _release?.key;
    if (changed) {
      _firstSeenAt = release == null ? null : _now();
      _remindedAt = null;
      _presentedTag = null;
    }
    _release = release;
    if (changed || saveCheckTime) await _save();
  }

  /// Called only after the automatic banner is actually visible on the home page.
  Future<void> markReminded(String key) async {
    if (reminder?.key != key || _presentedTag == key) return;
    _remindedAt = _now();
    _presentedTag = key;
    notifyListeners();
    await _save();
  }

  void dismiss() {
    _presentedTag = null;
    notifyListeners();
  }

  Future<void> ignore() async {
    _ignored = _release?.key;
    notifyListeners();
    await _save();
  }

  /// Stable releases outrank a prerelease of the same numeric version.
  static bool isNewerRelease(String release, String installed) {
    final pattern = RegExp(
      r'^v?(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?(?:\+[0-9A-Za-z.-]+)?$',
    );
    final a = pattern.firstMatch(release);
    final b = pattern.firstMatch(installed);
    if (a == null || b == null) throw const FormatException('Invalid version');
    for (var i = 1; i <= 3; i++) {
      final comparison = int.parse(a[i]!).compareTo(int.parse(b[i]!));
      if (comparison != 0) return comparison > 0;
    }
    return a[4] == null && b[4] != null;
  }
}
