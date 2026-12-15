import 'dart:io';

/// Independent of AppPlatform: discover Flutter's declared targets plus custom
/// native runners such as tvOS, which Flutter's .metadata does not list.
Set<String> discoverPlatformRunners(Directory root) {
  final result = <String>{};
  final metadata = File('${root.path}/.metadata');
  if (metadata.existsSync()) {
    result.addAll(
      RegExp(r'^\s*- platform:\s*([a-zA-Z0-9_]+)\s*$', multiLine: true)
          .allMatches(metadata.readAsStringSync())
          .map((match) => match.group(1)!)
          .where((name) => name != 'root'),
    );
  }
  for (final directory in root.listSync().whereType<Directory>()) {
    final path = directory.path;
    final name = directory.uri.pathSegments
        .where((part) => part.isNotEmpty)
        .last;
    if (name.startsWith('.')) continue;
    final apple =
        Directory('$path/Runner').existsSync() &&
        directory.listSync().any((entry) => entry.path.endsWith('.xcodeproj'));
    final cmake =
        Directory('$path/runner').existsSync() &&
        File('$path/CMakeLists.txt').existsSync();
    final android =
        Directory('$path/app').existsSync() &&
        (File('$path/build.gradle').existsSync() ||
            File('$path/build.gradle.kts').existsSync());
    final harmony =
        Directory('$path/entry').existsSync() &&
        File('$path/build-profile.json5').existsSync();
    final gn = File('$path/BUILD.gn').existsSync();
    final tizen = File('$path/tizen-manifest.xml').existsSync();
    if (apple || cmake || android || harmony || gn || tizen) {
      result.add(name);
    }
  }
  return result;
}

void requirePlatformCoverage(Set<String> platforms, Set<String> configured) {
  final missing = platforms.difference(configured);
  if (missing.isNotEmpty) {
    throw StateError(
      'Platforms missing device identity coverage: ${missing.join(', ')}. '
      'Add AppPlatform, its identity source, and a platform test fixture.',
    );
  }
}
