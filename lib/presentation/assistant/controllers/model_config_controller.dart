import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../assistant/conversation/assistant_store.dart';
import '../../../assistant/model/langchain_model.dart';
import '../../../assistant/model/model_probe.dart';
import '../../../core/models/text_model.dart';
import '../../shared/components/forms/secret_input.dart';

/// What the model settings are doing right now.
enum ModelConfigTask { testing, saving }

/// Outcome of a test or save, shown in the action bar.
enum ModelConfigOutcome {
  connectionOk,
  connectionOkNoTools,
  saved,
  invalidSettings,
  keyRequired,

  /// The model failed with [ModelConfigResult.failureCode].
  modelFailure,
  timeout,
  saveFailed,
}

@immutable
class ModelConfigResult {
  const ModelConfigResult(this.outcome, [this.failureCode]);
  final ModelConfigOutcome outcome;
  final String? failureCode;
  bool get ok =>
      outcome == ModelConfigOutcome.connectionOk ||
      outcome == ModelConfigOutcome.connectionOkNoTools ||
      outcome == ModelConfigOutcome.saved;
}

/// Platform defaults or a custom API, with connection testing and save.
class ModelConfigController extends ChangeNotifier {
  ModelConfigController({
    required this.store,
    this.onSaved,
    this.probe,
    bool startOnCustom = false,
  }) {
    _saved = store.loadConfig();
    _usePlatform = !startOnCustom && _saved.usePlatform;
    // Keep the user's custom configuration when switching service modes.
    endpoint.text = _saved.hasKey ? _saved.endpoint : '';
    model.text = _saved.hasKey ? _saved.model : '';
    _tools = _saved.toolsSupported;
    if (_saved.hasKey) unawaited(key.loadStored(() => store.key(_saved)));
  }

  final AssistantStore store;

  /// Called after a successful save (e.g. to refresh plugin status).
  final Future<void> Function()? onSaved;

  /// Optional test hook overriding the network model probe.
  final Future<({bool replies, bool tools})> Function(
    AssistantConfig config,
    String secret,
  )?
  probe;

  final endpoint = TextEditingController();
  final model = TextEditingController();
  final key = SecretController();

  late AssistantConfig _saved;
  bool get configured => _saved.configured;
  bool get activeUsePlatform => _saved.usePlatform;
  late bool _usePlatform;
  bool get usePlatform => _usePlatform;
  void setUsePlatform(bool value) {
    if (busy || value == _usePlatform) return;
    _usePlatform = value;
    _result = null;
    _notify();
  }

  late bool _tools;
  ModelConfigTask? _task;
  ModelConfigTask? get task => _task;
  bool get busy => _task != null;
  ModelConfigResult? _result;
  ModelConfigResult? get result => _result;
  bool _disposed = false;

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  /// A changed provider or model must be tested again for tools.
  void edited() {
    _result = null;
    _tools = false;
    _notify();
  }

  /// Sets a preview result for snapshot tours and tests.
  void setSnapshotPreviewResult(ModelConfigResult? result) {
    _result = result;
    _notify();
  }

  // Accept a pasted full URL such as .../v1/chat/completions or a trailing /.
  static String normalizeEndpoint(String endpoint) {
    var value = endpoint.trim();
    if (value.endsWith('/chat/completions')) {
      value = value.substring(0, value.length - '/chat/completions'.length);
    }
    while (value.endsWith('/')) {
      value = value.substring(0, value.length - 1);
    }
    return value;
  }

  AssistantConfig get _draft => AssistantConfig(
    usePlatform: _usePlatform,
    endpoint: _usePlatform && endpoint.text.trim().isEmpty
        ? _saved.endpoint
        : normalizeEndpoint(endpoint.text),
    model: _usePlatform && model.text.trim().isEmpty
        ? _saved.model
        : model.text.trim(),
    maxTokens: _saved.maxTokens,
    cloudAllowed: true,
    textVerified: true,
    streamVerified: true,
    toolsSupported: _usePlatform || _tools,
  );

  /// Runs [action]; failures become the shown result. True when it
  /// completed.
  Future<bool> _run(
    ModelConfigTask task,
    Future<void> Function() action,
  ) async {
    if (busy) return false;
    _task = task;
    _result = null;
    _notify();
    try {
      await action();
      return true;
    } on FormatException {
      _result = const ModelConfigResult(ModelConfigOutcome.invalidSettings);
    } on ModelFailure catch (failure) {
      _result = failure.code == 'missingKey'
          ? const ModelConfigResult(ModelConfigOutcome.keyRequired)
          : ModelConfigResult(ModelConfigOutcome.modelFailure, failure.code);
    } on TimeoutException {
      _result = const ModelConfigResult(ModelConfigOutcome.timeout);
    } catch (_) {
      _result = const ModelConfigResult(ModelConfigOutcome.saveFailed);
    } finally {
      _task = null;
      _notify();
    }
    return false;
  }

  Future<String> _draftSecret() async {
    final candidate = key.text.trim();
    final secret = _usePlatform
        ? 'platform'
        : candidate.isNotEmpty
        ? candidate
        : await store.key(_saved);
    if (secret.isEmpty) throw const ModelFailure('missingKey');
    return secret;
  }

  /// A plain reply must work. Tool support is recorded separately.
  Future<void> _verify(AssistantConfig draft, String secret) async {
    if (probe != null) {
      final probed = await probe!(draft, secret);
      if (!probed.replies) throw const ModelFailure('protocolMismatch');
      _tools = probed.tools;
    } else {
      final candidate = LangChainModel(
        apiKey: secret,
        endpoint: draft.effectiveEndpoint,
        model: draft.effectiveModel,
        maxTokens: draft.effectiveMaxTokens,
      );
      if (!await ModelProbe.replies(candidate)) {
        throw const ModelFailure('protocolMismatch');
      }
      _tools = await ModelProbe.callsTools(candidate);
    }
  }

  Future<void> test() => _run(ModelConfigTask.testing, () async {
    final draft = _draft..validate();
    await _verify(draft, await _draftSecret());
    _result = ModelConfigResult(
      _tools
          ? ModelConfigOutcome.connectionOk
          : ModelConfigOutcome.connectionOkNoTools,
    );
  });

  Future<void> _persist(AssistantConfig config, String secret) async {
    await store.saveConfig(config, secret);
    if (!_disposed && secret.isNotEmpty) key.markSaved();
    _saved = store.loadConfig();
    _result = const ModelConfigResult(ModelConfigOutcome.saved);
    await onSaved?.call();
  }

  /// Validates a custom draft before replacing the active configuration.
  Future<bool> save({bool verify = false, bool Function()? active}) =>
      _run(verify ? ModelConfigTask.testing : ModelConfigTask.saving, () async {
        final draft = _draft..validate();
        final editedSecret = key.text.trim();
        if (verify || !draft.usePlatform) {
          final secret = await _draftSecret();
          if (verify) await _verify(draft, secret);
        }
        if (_disposed || active?.call() == false) {
          throw const ModelFailure('cancelled');
        }
        final checked = verify
            ? AssistantConfig.fromJson({
                ...draft.toJson(),
                'toolsSupported': draft.usePlatform || _tools,
              })
            : draft;
        await _persist(checked, editedSecret);
      });

  @override
  void dispose() {
    _disposed = true;
    endpoint.dispose();
    model.dispose();
    key.dispose();
    super.dispose();
  }
}
