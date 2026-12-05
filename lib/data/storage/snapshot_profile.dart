import 'dart:io';

import 'package:flutter/foundation.dart';

/// Desktop snapshot tours (openplayx/test-snapshot) cannot uninstall the App
/// first, so they keep files and keychain entries in a throwaway profile
/// beside the real data. The host script deletes [folder] before a run.
abstract final class SnapshotProfile {
  static const folder = 'snapshot-tour-profile';
  static const _tour = String.fromEnvironment('OPENPLAYX_SNAPSHOT_TOUR');

  static bool get active =>
      !kReleaseMode &&
      _tour.isNotEmpty &&
      (Platform.isMacOS || Platform.isWindows || Platform.isLinux);

  static Directory within(Directory root) =>
      active ? Directory('${root.path}/$folder') : root;

  static String secureKey(String key) => active ? 'snapshot-tour.$key' : key;
}
