import 'dart:io';

import 'package:flutter/foundation.dart';

import '../storage/snapshot_profile.dart';

enum ServerTarget { production, test }

/// The running process keeps its origin and storage fixed. A saved selection
/// is read only by the next process, so in-flight work cannot cross servers.
abstract final class ServerEnvironment {
  static ServerTarget _active = ServerTarget.production;
  static ServerTarget _selected = ServerTarget.production;
  static Future<void>? _initialization;
  static const _fileName = 'server-environment.txt';

  static ServerTarget get active => _active;
  static ServerTarget get selected => _selected;
  static bool get restartRequired => selected != active;
  static Uri get origin => Uri.parse(
    active == ServerTarget.test
        ? 'https://api-local.openplayx.com'
        : 'https://api.openplayx.com',
  );

  static Future<void> initialize(
    Directory root, {
    ServerTarget? activeOverride,
  }) => _initialization ??= () async {
    final file = File('${root.path}/$_fileName');
    if (await file.exists()) {
      final value = (await file.readAsString()).trim();
      _active = ServerTarget.values.firstWhere(
        (target) => target.name == value,
      );
    }
    _selected = _active;
    if (activeOverride != null) _active = activeOverride;
  }();

  static Directory directoryFor(Directory root) => active == ServerTarget.test
      ? Directory('${root.path}/environments/test')
      : root;

  // Preserve existing production keychain entries and isolate all test keys.
  static String secureKey(String key) => SnapshotProfile.secureKey(
    active == ServerTarget.test ? 'environment.test.$key' : key,
  );

  static Future<void> select(ServerTarget target, Directory root) async {
    await initialize(root);
    await root.create(recursive: true);
    final file = File('${root.path}/$_fileName');
    final temporary = File('${file.path}.tmp');
    await temporary.writeAsString(target.name, flush: true);
    await temporary.rename(file.path);
    _selected = target;
  }

  @visibleForTesting
  static void resetForTesting({ServerTarget active = ServerTarget.production}) {
    _active = active;
    _selected = active;
    _initialization = null;
  }
}
