import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/app_platform.dart';

import 'support/platform_catalog.dart';

/// Layers of `lib/`, lowest first. A layer may import itself and the layers
/// listed for it; `app/` (composition) and `main.dart` may import anything.
///
///   core          interfaces and plain models
///   data          storage, repositories, source connectors, diagnostics
///   capabilities  shared abilities of the App and the AI (sources, library,
///                 metadata, media processing, speech, artwork…); they know
///                 nothing about the AI or its plugins
///   assistant     the AI: model access, conversations, plugins (AI wrappers
///                 around capabilities, their tools and AI permissions)
///   platform      system window, orientation and picture-in-picture adapters
///   presentation  screens, presentation state and shared design system
const _allowed = <String, Set<String>>{
  'l10n': {},
  'core': {'l10n'},
  'data': {'core', 'l10n'},
  'platform': {'core', 'l10n'},
  'capabilities': {'core', 'data', 'platform', 'l10n'},
  'assistant': {'core', 'data', 'capabilities', 'l10n'},
  'presentation': {
    'core',
    'data',
    'capabilities',
    'assistant',
    'platform',
    'l10n',
  },
};

/// Extra rules inside a layer: (importer prefix, forbidden target prefix,
/// reason).
const _forbidden = [
  (
    'presentation/',
    'data/sync/',
    'screens and controllers use SpaceModel; sync infrastructure is private',
  ),
  (
    'assistant/',
    'data/sync/',
    'AI features use the same Space business boundary as screens',
  ),
  (
    'capabilities/sources/',
    'capabilities/library/',
    'sources do not know the library; the library refers to sources',
  ),
];

/// Known violations being removed; delete an entry once it is fixed. A
/// listed import that no longer exists fails the test, so the list only
/// shrinks.
const _pending = <String>{
  // Existing composition and snapshot hooks, preserved by the directory move.
  // Follow-up UI work will inject these dependencies from app/.
  'presentation/shell/app_shell.dart -> app/snapshot_tour.dart',
  'presentation/shell/app_shell.dart -> app/player_window.dart',
  'presentation/player/player_page.dart -> app/snapshot_tour.dart',
};

final _directive = RegExp(
  r'''^\s*(?:import|export)\s+['"]([^'"]+)['"]''',
  multiLine: true,
);

String? _adaptation(String path) =>
    RegExp(r'/adaptations/(mobile|desktop|tv)/').firstMatch('/$path')?.group(1);

/// `importer -> target` for every in-package import under lib/.
Iterable<(String, String)> _imports() sync* {
  final lib = Directory('lib');
  for (final file in lib.listSync(recursive: true).whereType<File>()) {
    if (!file.path.endsWith('.dart')) continue;
    final from = file.path.substring('lib/'.length).replaceAll(r'\', '/');
    for (final match in _directive.allMatches(file.readAsStringSync())) {
      final uri = match.group(1)!;
      String target;
      if (uri.startsWith('package:openplayx/')) {
        target = uri.substring('package:openplayx/'.length);
      } else if (uri.startsWith('dart:') || uri.startsWith('package:')) {
        continue;
      } else {
        target = Uri.parse(from).resolve(uri).path;
      }
      yield (from, target);
    }
  }
}

void main() {
  test(
    'every declared or custom platform runner has a device identity policy',
    () {
      final runners = discoverPlatformRunners(Directory.current);
      expect(runners, isNotEmpty);
      final configured = AppPlatform.values
          .map((platform) => platform.name)
          .toSet();
      requirePlatformCoverage(runners, configured);
      expect(
        configured.difference(runners),
        isEmpty,
        reason: 'Platform catalog entries must correspond to a declared or custom runner.',
      );
    },
  );
  test('connection labels use the shared displayName rule', () {
    // Only the configuration form controller may read the raw name in UI code.
    // SourceConfig no longer has name/titleName getters, so the analyzer also
    // rejects the old access paths regardless of the local variable name.
    const editor =
        'lib/presentation/sources/controllers/source_form_controller.dart';
    for (final directory in [
      'lib/presentation',
      'lib/assistant',
      'lib/capabilities/web_playback',
    ]) {
      for (final file in Directory(
        directory,
      ).listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart') || file.path == editor) continue;
        expect(
          RegExp(r'\bconfiguredName\b').hasMatch(file.readAsStringSync()),
          isFalse,
          reason:
              '${file.path}: connection labels must use displayName; '
              'raw configuredName belongs to configuration editing only.',
        );
      }
    }
  });

  test('shared presentation does not make native platform calls', () {
    for (final file in Directory(
      'lib/presentation/shared',
    ).listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('.dart')) continue;
      final source = file.readAsStringSync();
      expect(source.contains("'dart:io'"), isFalse, reason: file.path);
      expect(
        RegExp(r'\b(?:MethodChannel|EventChannel)\s*\(').hasMatch(source),
        isFalse,
        reason: '${file.path}: native calls belong to platform/',
      );
    }
  });

  test('foreground Space commands cannot call data transports or upload APIs', () {
    final local = File('lib/data/sync/sync_local_data.dart').readAsStringSync();
    expect(
      RegExp(
        r'\b(?:request|mutation|patchConfig|retryConfig|ensureSeries|catalog|synchronize)\s*\(',
      ).hasMatch(local),
      isFalse,
      reason:
          'Local commands may only persist data and schedule background work.',
    );
    final model = File('lib/capabilities/space/space_model.dart')
        .readAsStringSync();
    expect(
      RegExp(
        r'_service\.(?:patchConfig|retryConfig|begin|sample|restore|setStateFor|replaceResource|importLocalProgress|acceptCandidate|saveSubtitleRule|readConfig)\s*\(',
      ).hasMatch(model),
      isFalse,
      reason: 'Use the local command APIs; only registration may await a write request.',
    );
  });

  test('every lib/ file belongs to a known layer', () {
    final unknown = {
      for (final (from, _) in _imports())
        if (!_allowed.containsKey(from.split('/').first) &&
            from.split('/').first != 'app' &&
            from != 'main.dart')
          from,
    };
    expect(unknown, isEmpty);
  });

  test('imports only point down the layers', () {
    final violations = <String>{};
    for (final (from, target) in _imports()) {
      final layer = from.split('/').first;
      final allowed = _allowed[layer];
      if (allowed == null) continue; // app/ and main.dart
      final targetLayer = target.split('/').first;
      final fromAdaptation = _adaptation(from);
      final targetAdaptation = _adaptation(target);
      final reasons = [
        if (fromAdaptation != null &&
            targetAdaptation != null &&
            fromAdaptation != targetAdaptation)
          'device adaptations share common code, not another device adaptation',
        if (targetLayer != layer && !allowed.contains(targetLayer))
          '$layer may not import $targetLayer',
        if (from.startsWith('presentation/shared/') &&
            !target.startsWith('presentation/shared/') &&
            !{'core', 'l10n'}.contains(targetLayer))
          'shared UI must not depend on screens, services or app composition',
        for (final (prefix, forbidden, reason) in _forbidden)
          if (from.startsWith(prefix) && target.startsWith(forbidden)) reason,
      ];
      if (reasons.isNotEmpty) violations.add('$from -> $target');
    }
    expect(
      violations.difference(_pending),
      isEmpty,
      reason: 'new imports against the layering',
    );
    expect(
      _pending.difference(violations),
      isEmpty,
      reason: 'fixed: remove these from _pending',
    );
  });
}
