import 'package:sqlite3/sqlite3.dart';

import '../../data/configuration/configuration_database.dart';
import '../../data/configuration/server_environment.dart';
import '../conversation/assistant_store.dart';

class VoiceConfig {
  const VoiceConfig({
    this.usePlatform = false,
    this.endpoint = 'https://api.openai.com/v1',
    this.model = 'whisper-1',
  });
  static String get platformEndpoint => '${ServerEnvironment.origin}/v1';
  static const platformModel = 'whisper-1';
  final bool usePlatform;
  final String endpoint, model;
  String get effectiveEndpoint => usePlatform ? platformEndpoint : endpoint;
  String get effectiveModel => usePlatform ? platformModel : model;

  static String normalizeEndpoint(String value) => value
      .trim()
      .replaceFirst(RegExp(r'/+$'), '')
      .replaceFirst(RegExp(r'/audio/transcriptions$'), '');

  void validate() => AssistantConfig(
    endpoint: effectiveEndpoint,
    model: effectiveModel,
  ).validate();
}

/// Voice credentials live in a separate local SQLite entry, outside the voice
/// configuration document and chat configuration; no Keychain lookup occurs.
class VoiceSettings {
  VoiceSettings(this.db);
  final Database db;
  static const _credentialsNamespace = 'assistant_voice_credentials';

  VoiceConfig load() {
    final data = ConfigurationDatabase.readSetting(db, 'assistant', 'voice');
    return data is Map
        ? VoiceConfig(
            usePlatform: data['usePlatform'] == true,
            endpoint: data['endpoint'] as String,
            model: data['model'] as String,
          )
        : const VoiceConfig(usePlatform: true);
  }

  Future<String> key() async =>
      ConfigurationDatabase.readSetting(db, _credentialsNamespace, 'apiKey')
          as String? ??
      '';

  Future<void> selectPlatform() {
    final saved = load();
    return save(
      VoiceConfig(
        usePlatform: true,
        endpoint: saved.endpoint,
        model: saved.model,
      ),
      '',
    );
  }

  Future<void> save(VoiceConfig config, String key) async {
    config.validate();
    final savedKey = key.trim().isNotEmpty ? key.trim() : await this.key();
    if (!config.usePlatform && savedKey.isEmpty) {
      throw const FormatException('missingKey');
    }
    db.execute('BEGIN IMMEDIATE');
    try {
      ConfigurationDatabase.writeSetting(
        db,
        _credentialsNamespace,
        'apiKey',
        savedKey,
      );
      ConfigurationDatabase.writeSetting(db, 'assistant', 'voice', {
        'usePlatform': config.usePlatform,
        'endpoint': config.endpoint,
        'model': config.model,
      });
      db.execute('COMMIT');
    } catch (_) {
      db.execute('ROLLBACK');
      rethrow;
    }
  }
}
