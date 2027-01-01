import 'dart:io';

import 'package:flutter/foundation.dart';

/// Desktop snapshot tours (openplayx/test-snapshot) cannot uninstall the App
/// first, so they keep files and keychain entries in a throwaway profile
/// beside the real data. The host script deletes [folder] before a run.
abstract final class SnapshotProfile {
  static const folder = 'snapshot-tour-profile';
  static const _tour = String.fromEnvironment('OPENPLAYX_SNAPSHOT_TOUR');
  static const _runId = String.fromEnvironment('OPENPLAYX_SNAPSHOT_PROFILE');
  static const _vega =
      String.fromEnvironment('OPENPLAYX_TV_PLATFORM') == 'vega' &&
      bool.fromEnvironment('OPENPLAYX_VEGA_SNAPSHOT');

  static bool get active =>
      _tour.isNotEmpty &&
      (_vega ||
          (!kReleaseMode &&
              (Platform.isMacOS || Platform.isWindows || Platform.isLinux)));

  static Directory within(Directory root) {
    if (!active) return root;
    final suffix = RegExp(r'^\d{8}-\d{6}$').hasMatch(_runId) ? '-$_runId' : '';
    return Directory('${root.path}/$folder$suffix');
  }

  static String secureKey(String key) => active ? 'snapshot-tour.$key' : key;
}
