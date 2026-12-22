import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/playback_launcher.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/diagnostics/playback_startup.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';
import 'package:openplayx/data/analytics/failure_category.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/sources/source_config.dart';

class Sources extends SourceManager {
  void Function()? resolving;
  bool fail = false;
  SourceRemote? remote;
  int releases = 0;
  PlaybackStartup? received;
  @override
  Future<void> load() async {}
  @override
  List<SourceConfig> get configs => [
    SourceConfig(
      id: 'source',
      kind: SourceKind.smb,
      name: 'Private NAS',
      address: 'smb://secret/private',
      remote: remote,
    ),
  ];
  @override
  Future<PlayableStream> resolve(ResourceRef resource) async {
    received = PlaybackStartup.current;
    resolving?.call();
    if (fail) throw const PluginException('remoteUnavailable', 'private source problem');
    return PlayableStream(
      Uri.parse('http://127.0.0.1/opaque'),
      release: () async {
        releases++;
      },
    );
  }
}

void main() {
  test('resolution shares the click attempt; releasing an unopened selection records cancellation', () async {
    var clock = Duration.zero;
    final events = <(String, Map<String, Object>)>[];
    final sources = Sources();
    final startup = PlaybackStartup(
      clock: () => clock,
      emit: (e, p) => events.add((e, p)),
    );
    sources.resolving = () => clock = const Duration(seconds: 4);
    final selection = await PlaybackLauncher(
      sources,
      startupFactory: () => startup,
    ).select(const ResourceRef('source', '/private.mp4'), 'Private title');
    expect(sources.received, same(startup));
    expect(selection!.stream.startup, same(startup));
    expect(startup.properties['resolve_ms'], 4000);
    expect(startup.properties['source_type'], 'smb');
    expect(startup.properties['connector_source'], false);
    expect(startup.properties['route'], 'direct');
    await selection.stream.release();
    await selection.stream.release();
    expect(sources.releases, 1);
    expect(events.last.$2['status'], 'cancelled');
    expect(
      events.map((e) => e.$2.toString()).join(),
      isNot(contains('private.mp4')),
    );
    await sources.dispose();
  });

  test('successful playback preserves the Connector source classification', () async {
    final events = <(String, Map<String, Object>)>[];
    final sources = Sources()
      ..remote = const SourceRemote(
        proxy: 'private-proxy',
        connectorId: 'private-connector',
      );
    final startup = PlaybackStartup(emit: (e, p) => events.add((e, p)));
    final selection = await PlaybackLauncher(
      sources,
      startupFactory: () => startup,
    ).select(const ResourceRef('source', '/private.mp4'), 'Private title');
    startup.presented('displayed_frame');
    final started = events.singleWhere((event) => event.$1 == 'playback_started');
    expect(started.$2['connector_source'], true);
    expect(started.$2.toString(), isNot(contains('private-')));
    await selection!.stream.release();
    await sources.dispose();
  });

  test(
    'source resolution failure produces a failed startup without a player',
    () async {
      final events = <(String, Map<String, Object>)>[];
      final sources = Sources()
        ..remote = const SourceRemote(proxy: 'private-proxy')
        ..fail = true;
      final startup = PlaybackStartup(emit: (e, p) => events.add((e, p)));
      await expectLater(
        PlaybackLauncher(
          sources,
          startupFactory: () => startup,
        ).select(const ResourceRef('source', '/private.mp4'), 'Private'),
        throwsA(isA<PluginException>()),
      );
      expect(events.last.$1, 'playback_startup_completed');
      expect(events.last.$2['status'], 'failed');
      expect(events.last.$2['remote_source'], true);
      expect(events.last.$2['startup_stage'], 'source_resolution');
      expect(events.last.$2['error_category'], 'configuration');
      expect(events.last.$2.toString(), isNot(contains('private')));
      expect(events.where((e) => e.$1 == 'playback_started'), isEmpty);
      await sources.dispose();
    },
  );

  test('media source plugin errors map to allowed analytics categories', () {
    const cases = {
      'notFound': 'not_found',
      'unsupported': 'unsupported',
      'invalidInput': 'invalid_input',
      'cancelled': 'cancelled',
      'quotaExceeded': 'budget',
      'conflict': 'storage',
      'resumeConflict': 'storage',
      'writeFailed': 'storage',
      'invalidArtwork': 'protocol',
      'invalidMetadata': 'protocol',
      'lengthMismatch': 'protocol',
    };
    for (final entry in cases.entries) {
      final category = analyticsFailureCategory(entry.key);
      expect(category, entry.value);
      expect(AnalyticsService.sanitize({'error_category': category}), {
        'error_category': entry.value,
      });
    }
  });
}
