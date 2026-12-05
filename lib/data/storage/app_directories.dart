import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../configuration/server_environment.dart';
import 'snapshot_profile.dart';

/// Apple TV only permits writes in Caches and tmp. tvOS may purge this data;
/// source configuration and library indexes must be recoverable from a server.
Future<Directory> appRootSupportDirectory() async {
  if (Platform.operatingSystem == 'tvos') {
    return Directory(
      '${(await getApplicationCacheDirectory()).path}/OpenPlayX',
    );
  }
  return SnapshotProfile.within(await getApplicationSupportDirectory());
}

Future<Directory> appSupportDirectory() async {
  final root = await appRootSupportDirectory();
  await ServerEnvironment.initialize(root);
  return ServerEnvironment.directoryFor(root);
}

/// Keep generated artwork caches separate without moving production files.
Future<Directory> appCacheDirectory() async {
  await ServerEnvironment.initialize(await appRootSupportDirectory());
  return ServerEnvironment.directoryFor(
    SnapshotProfile.within(await getApplicationCacheDirectory()),
  );
}
