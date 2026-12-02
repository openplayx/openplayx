import 'dart:convert';
import 'dart:io';

import 'package:openplayx/capabilities/speech/asr_backend_config.dart';
import 'package:openplayx/capabilities/speech/asr_model_store.dart';
import 'package:openplayx/core/capabilities/speech_recognition_capability.dart';

import '../../support/fake_media_processor.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/models/text_model.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_credential_broker.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/assistant/plugins/library/media_tools.dart';
import 'package:openplayx/assistant/plugins/tools/plugin_tools.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/capability_switches.dart';
import 'package:openplayx/assistant/plugins/plugin_catalog.dart';
import 'package:openplayx/assistant/plugins/plugin_manager.dart';
import 'package:sqlite3/sqlite3.dart';

class FakeSources extends SourceManager {
  final list = <SourceConfig>[
    const SourceConfig(
      id: 'home',
      name: '家里 NAS',
      kind: SourceKind.smb,
      address: 'smb://nas.home/media',
    ),
    const SourceConfig(
      id: 'office',
      name: '办公室 NAS',
      kind: SourceKind.smb,
      address: 'smb://nas.office/media',
    ),
  ];
  var playing = 0;
  @override
  List<SourceConfig> get configs => List.unmodifiable(list);
  @override
  Future<void> load() async {}
  @override
  SourceInstanceImpact impact(String id) =>
      SourceInstanceImpact(playing: id == 'home' ? playing : 0);
  @override
  Map<String, Object?>? application(String id) => null;
  @override
  SourceCredentialStatus credentialStatus(String id) =>
      const SourceCredentialStatus(SourceAuthorization.configured);
  @override
  SourceApplicationStatus applicationStatus(String id) =>
      SourceApplicationStatus.saved;
  @override
  String applicationLabel(String id) => '已保存';
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async =>
      BrowseResult([
        SourceEntry(ResourceRef(id, '/film.mp4'), 'Film', isFolder: false),
      ]);
}

PluginCatalog _catalog() => PluginCatalog.builtIn();

Future<PluginManager> _manager({
  FakeSources? sources,
  CapabilitySwitchStore? store,
}) async {
  final switchStore = store ?? MemorySwitchStore();
  final manager = PluginManager(
    catalog: _catalog(),
    sources: sources ?? FakeSources(),
    switches: CapabilitySwitches(() => switchStore),
  );
  addTearDown(manager.dispose);
  await manager.refresh();
  return manager;
}

ModelToolCall _call(String name, [Map<String, dynamic> args = const {}]) =>
    ModelToolCall('c-$name', name, jsonEncode(args));

class _StatusBackend extends FakeAsrBackend {
  bool fail = false;
  @override
  Future<AsrBackendStatus> status() async {
    if (fail) throw StateError('backend gone');
    return AsrBackendStatus(
      available: available,
      reason: available ? null : 'modelMissing',
    );
  }
}

void main() {
  test('plugin snapshots track local ASR readiness and expose only safe diagnostics', () async {
    final db = sqlite3.openInMemory();
    final root = Directory.systemTemp.createTempSync('opx_plugin_status');
    addTearDown(db.close);
    addTearDown(() => root.deleteSync(recursive: true));
    final backend = _StatusBackend()..available = false;
    final registry = AsrBackendRegistry(
      db: db,
      models: AsrModelStore(Future.value(root)),
      backendFactory: (_) => backend,
    );
    var configured = false;
    final manager = PluginManager(
      sources: FakeSources(),
      asr: () => registry,
      tmdbConfigured: () async => configured,
      model: () => ('Test model', configured),
    );
    addTearDown(manager.dispose);
    manager.externalSummary = () => [
      {'name': 'External fixture'},
    ];
    await manager.refresh();
    final blocked = manager
        .snapshot('asr.whisper')!
        .instances
        .firstWhere((i) => i.id == 'embedded');
    expect(blocked.state, PluginRuntimeState.blocked);
    backend.available = true;
    configured = true;
    await manager.refresh();
    expect(
      manager
          .snapshot('asr.whisper')!
          .instances
          .firstWhere((i) => i.id == 'embedded')
          .state,
      PluginRuntimeState.ready,
    );
    expect(manager.diagnostics('asr.whisper')['instances'], isNotEmpty);
    expect(manager.describeForAi()['external_capabilities'], [
      {'name': 'External fixture'},
    ]);
    backend.fail = true;
    await manager.refresh();
    expect(
      manager
          .snapshot('asr.whisper')!
          .instances
          .firstWhere((i) => i.id == 'embedded')
          .state,
      PluginRuntimeState.blocked,
    );
    expect(manager.diagnostics('missing'), isEmpty);
    expect(manager.impact('missing').playing, 0);
    await expectLater(
      Future.sync(() => manager.setSourceWrite('missing', true)),
      throwsA(isA<PluginException>()),
    );
  });

  group('catalog', () {
    test('built-in definitions validate and match source manifests', () {
      final catalog = _catalog();
      expect(catalog['source.smb']!.capability('source.browse'), isNotNull);
      // DLNA does not implement attachments; no empty implementation listed.
      expect(catalog['source.dlna']!.capability('source.attachments'), isNull);
      expect(catalog['asr.whisper']!.dependsOn, ['media.ffmpeg']);
      expect(catalog.exclusiveTools['media_probe'], [
        ('media.ffmpeg', 'media.probe'),
      ]);
    });

    test('rejects dependency cycles and host tools bound to plugins', () {
      PluginDefinition def(String id, List<String> deps, {List<String>? t}) =>
          PluginDefinition(
            id: id,
            name: id,
            summary: id,
            category: PluginCategory.model,
            location: ExecutionLocation.device,
            dependsOn: deps,
            capabilities: [
              PluginCapabilityInfo('x.cap', 'cap', 'd', tools: t ?? const []),
            ],
          );
      expect(
        () => PluginCatalog([
          def('a.one', ['b.two']),
          def('b.two', ['a.one']),
        ]),
        throwsStateError,
      );
      expect(
        () => PluginCatalog([
          def('a.one', [], t: ['context_get']),
        ]),
        throwsStateError,
      );
    });
  });

  group('policy', () {
    test(
      'enabled capabilities stay available while source writes require opt-in',
      () async {
        final sources = FakeSources();
        final store = MemorySwitchStore();
        var manager = await _manager(sources: sources, store: store);
        expect(manager.aiAllows('source.smb', instanceId: 'home'), isTrue);
        expect(manager.aiAllows('source.smb', instanceId: 'office'), isTrue);
        // Source writes are explicitly opted in per instance.
        expect(
          manager.aiAllows(
            'source.smb',
            instanceId: 'home',
            capability: 'source.write',
          ),
          isFalse,
        );
        manager.setSourceWrite('home', true);
        expect(
          manager.aiAllows(
            'source.smb',
            instanceId: 'home',
            capability: 'source.write',
          ),
          isTrue,
        );
        expect(
          manager.aiAllows(
            'source.smb',
            instanceId: 'office',
            capability: 'source.write',
          ),
          isFalse,
        );
        // New instances are usable at once.
        sources.list.add(
          const SourceConfig(
            id: 'new',
            name: '新 NAS',
            kind: SourceKind.smb,
            address: 'smb://new/media',
          ),
        );
        manager = await _manager(sources: sources, store: store);
        expect(manager.aiAllows('source.smb', instanceId: 'new'), isTrue);
        expect(
          manager.aiAllows(
            'source.smb',
            instanceId: 'home',
            capability: 'source.write',
          ),
          isTrue,
        );
        expect(
          manager.aiAllows(
            'source.smb',
            instanceId: 'new',
            capability: 'source.write',
          ),
          isFalse,
        );
        // Only the capability and instance switches narrow it; the switch
        // is App-wide, not just for the AI.
        manager.setPluginEnabled('source.smb', false);
        expect(manager.switches.enabled('source.smb'), isFalse);
        expect(manager.aiAllows('source.smb', instanceId: 'home'), isFalse);
        manager.setPluginEnabled('source.smb', true);
        expect(manager.aiAllows('source.smb', instanceId: 'home'), isTrue);
      },
    );

    test('a disabled instance is hidden from the AI', () async {
      final sources = FakeSources();
      sources.list[1] = const SourceConfig(
        id: 'office',
        name: '办公室 NAS',
        kind: SourceKind.smb,
        address: 'smb://nas.office/media',
        enabled: false,
      );
      final manager = await _manager(sources: sources);
      expect(manager.aiAllows('source.smb', instanceId: 'home'), isTrue);
      expect(manager.aiAllows('source.smb', instanceId: 'office'), isFalse);
    });

    test('status has two dimensions: configured and available', () async {
      final manager = await _manager();
      final smb = manager.snapshot('source.smb')!;
      expect(smb.configured, isTrue);
      expect(smb.available, isTrue);
      final ftp = manager.snapshot('source.ftp')!;
      expect(ftp.configured, isFalse);
      expect(ftp.available, isFalse);
      manager.setPluginEnabled('source.smb', false);
      final off = manager.snapshot('source.smb')!;
      expect(off.configured, isTrue);
      expect(off.available, isFalse);
    });

    test('a disabled dependency blocks dependants without enabling or '
        'disabling them', () async {
      final manager = PluginManager(
        catalog: _catalog(),
        switches: CapabilitySwitches.memory(),
      );
      addTearDown(manager.dispose);
      await manager.refresh();
      // No media service in this build → FFmpeg unsupported → ASR blocked.
      expect(manager.pluginEnabled('media.ffmpeg'), isFalse);
      expect(manager.pluginEnabled('asr.whisper'), isFalse);
      expect(manager.snapshot('media.ffmpeg')!.platformSupported, isFalse);
      expect(manager.switches.isOn('asr.whisper'), isTrue);
      expect(manager.decide('media_probe'), ToolDecision.capabilityUnavailable);
      // Task query/cancel channel stays; host tools are never gated.
      expect(manager.decide('subtitle_task_get'), ToolDecision.allowed);
      expect(manager.decide('library_query'), ToolDecision.allowed);
      // Unknown ids never activate.
      expect(manager.pluginEnabled('source.unknown'), isFalse);
    });

    test('disabling a plugin with active playback reports impact and '
        'drains', () async {
      final sources = FakeSources()..playing = 1;
      final manager = await _manager(sources: sources);
      final impact = manager.impact('source.smb');
      expect(impact.playing, 1);
      expect(impact.instances, ['家里 NAS']);
      manager.setPluginEnabled('source.smb', false);
      await manager.refresh();
      expect(
        manager.snapshot('source.smb')!.state,
        PluginRuntimeState.draining,
      );
    });

    test('stale writes conflict instead of overwriting', () async {
      final store = MemorySwitchStore();
      final manager = await _manager(store: store);
      store.value = store.value!.copyWith(revision: store.value!.revision + 1);
      expect(
        () => manager.setPluginEnabled('source.smb', false),
        throwsA(isA<PluginException>()),
      );
    });
  });

  group('AI tools', () {
    test('gateway rejects a tool whose policy changed after listing', () async {
      final manager = await _manager();
      final registry = ToolRegistry()..policy = manager;
      var runs = 0;
      registry.register(
        RegisteredTool('media_transcode', 'search', const {}, (_) async {
          runs++;
          return {};
        }),
      );
      // No media processing service in this build → not offered.
      expect(registry.available, isEmpty);
      final result = await ToolGateway(registry).invoke(
        turn: 't',
        call: _call('media_transcode'),
        allowed: {'media_transcode'},
        active: () => true,
        confirm: (_, _) async => true,
      );
      expect(result.status, 'failed');
      expect(result.error, 'capabilityUnavailable');
      expect(runs, 0);
    });

    test(
      'a confirmation is voided when the policy changes meanwhile',
      () async {
        final manager = await _manager();
        final registry = ToolRegistry()..policy = manager;
        var runs = 0;
        registry.register(
          RegisteredTool(
            'write_thing',
            'write',
            const {},
            (_) async {
              runs++;
              return {};
            },
            readOnly: false,
            confirmation: true,
          ),
        );
        final result = await ToolGateway(registry).invoke(
          turn: 't',
          call: _call('write_thing'),
          allowed: {'write_thing'},
          active: () => true,
          confirm: (_, _) async {
            manager.setPluginEnabled('source.smb', false);
            return true;
          },
        );
        expect(result.error, 'policyChanged');
        expect(runs, 0);
      },
    );

    test('media tools only expose and route to enabled instances', () async {
      final sources = FakeSources();
      sources.list[1] = const SourceConfig(
        id: 'office',
        name: '办公室 NAS',
        kind: SourceKind.smb,
        address: 'smb://nas.office/media',
        enabled: false,
      );
      final manager = await _manager(sources: sources);
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      final tools = MediaTools(
        library: library,
        sources: manager.sources!,
        context: () => {},
      );
      tools.registry.policy = manager;
      PluginTools(registry: tools.registry, plugins: manager);
      final gateway = ToolGateway(tools.registry);
      Future<ToolResult> call(String name, Map<String, dynamic> args) =>
          gateway.invoke(
            turn: 't',
            call: _call(name, args),
            allowed: tools.registry.available.map((t) => t.name).toSet(),
            active: () => true,
            confirm: (_, _) async => true,
          );

      final list = await call('source_list', {});
      expect((list.data['sources'] as List).map((s) => s['source_id']), [
        'home',
      ]);
      final denied = await call('source_browse', {'source_id': 'office'});
      expect(denied.error, 'unavailable');
      final allowed = await call('source_browse', {'source_id': 'home'});
      expect(allowed.status, 'success');

      final status = await call('plugin_status', {});
      final text = jsonEncode(status.data);
      // Hidden instances, addresses and accounts are never disclosed.
      expect(text, isNot(contains('办公室')));
      expect(text, isNot(contains('nas.home')));
      expect(text, contains('AI → '));
    });
  });

  test('stored policy keeps write grants and ignores retired switches and AI grants', () {
    final state = const CapabilitySwitchState(sourceWriteGrants: {'home'})
        .withSwitch('source.smb', false);
    final json = jsonDecode(jsonEncode(state.toJson())) as Map<String, dynamic>;
    expect(json.containsKey('ai'), isFalse);
    expect(json.containsKey('disabledPlugins'), isFalse);
    final back = CapabilitySwitchState.fromJson({
      ...json,
      'disabledPlugins': ['source.smb', 'media.ffmpeg', 'asr.whisper'],
      'ai': {
        'source.smb': {'allowed': false},
      },
    }, 3);
    expect(back.isOn('source.smb'), isTrue);
    expect(back.isOn('media.ffmpeg'), isTrue);
    expect(back.isOn('asr.whisper'), isTrue);
    expect(back.isOn('source.ftp'), isTrue);
    expect(back.revision, 3);
    expect(back.sourceWriteGrants, {'home'});
    expect(CapabilitySwitchState.fromJson({}, 0).sourceWriteGrants, isEmpty);
  });

  test('a provider whose dependency is off takes no work', () {
    final switches = CapabilitySwitches.memory()..set('media.ffmpeg', false);
    expect(switches.isOn('asr.whisper'), isTrue);
    expect(switches.enabled('asr.whisper'), isFalse);
    switches.set('media.ffmpeg', true);
    expect(switches.enabled('asr.whisper'), isTrue);
  });
}
