import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';

import '../../core/models/text_model.dart';
import '../../data/configuration/configuration_database.dart';
import '../../data/configuration/server_environment.dart';
import '../../data/library/library_task_tables.dart';
import '../../data/library/library_work_executor.dart';
import '../plugins/tools/tool_registry.dart';
import '../../l10n/l10n.dart';

class AssistantConfig {
  const AssistantConfig({
    this.usePlatform = false,
    this.endpoint = exampleEndpoint,
    this.model = exampleModel,
    this.hasKey = false,
    this.cloudAllowed = false,
    this.toolsSupported = false,
    this.textVerified = false,
    this.streamVerified = false,
    this.maxTokens = 2048,
  });

  /// Shown as hints in the settings form; the user enters their own.
  static const exampleEndpoint = 'https://api.example.com/v1';
  static const exampleModel = 'your-model';

  static String get platformEndpoint => '${ServerEnvironment.origin}/v1/llm';
  static const platformModel = 'llm';

  final bool usePlatform;
  String get effectiveEndpoint => usePlatform ? platformEndpoint : endpoint;
  String get effectiveModel => usePlatform ? platformModel : model;
  int get effectiveMaxTokens => usePlatform ? 2048 : maxTokens;

  final String endpoint;
  final String model;

  /// An API key is saved (with the settings document; never in [toJson]).
  final bool hasKey;
  final bool cloudAllowed;
  final bool toolsSupported;
  final bool textVerified;
  final bool streamVerified;
  final int maxTokens;

  /// Platform service is ready by default; custom providers require a key.
  bool get configured => usePlatform || hasKey;
  Map<String, dynamic> toJson() => {
    'usePlatform': usePlatform,
    'endpoint': endpoint,
    'model': model,
    'cloudAllowed': cloudAllowed,
    'toolsSupported': toolsSupported,
    'textVerified': textVerified,
    'streamVerified': streamVerified,
    'maxTokens': maxTokens,
  };
  factory AssistantConfig.fromJson(Map<String, dynamic> json) =>
      AssistantConfig(
        usePlatform: json['usePlatform'] == true,
        endpoint: json['endpoint'] as String? ?? exampleEndpoint,
        model: json['model'] as String? ?? exampleModel,
        hasKey: (json['apiKey'] as String?)?.isNotEmpty == true,
        cloudAllowed: json['cloudAllowed'] == true,
        toolsSupported: json['toolsSupported'] == true,
        textVerified: json['textVerified'] == true,
        streamVerified: json['streamVerified'] == true,
        maxTokens: json['maxTokens'] as int? ?? 2048,
      );
  void validate() {
    final uri = Uri.tryParse(effectiveEndpoint);
    if (uri == null ||
        !(uri.scheme == 'https' || uri.scheme == 'http' && isLoopback(uri)) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        effectiveModel.trim().isEmpty ||
        effectiveModel.length > 200 ||
        maxTokens < 128 ||
        maxTokens > 16384) {
      throw FormatException(appStrings.errAssistantConfig);
    }
  }

  /// Plain http is accepted only for a model server on this device (Ollama,
  /// LM Studio): the key and conversation never leave the machine.
  static bool isLoopback(Uri uri) {
    final host = uri.host.toLowerCase();
    if (host == 'localhost') return true;
    final address = InternetAddress.tryParse(host);
    return address != null && address.isLoopback;
  }
}

class AssistantStore implements ToolJournal {
  /// [db] holds conversations and tool records (library database);
  /// [configuration] holds the model settings (`configuration.sqlite3`).
  ///
  /// Writes go to [writer], the library's single writer, in order; what
  /// this store reads back right after writing (the active conversation,
  /// drafts, conversations created this session) is also kept here.
  AssistantStore(this.db, {required this.configuration, LibraryWriter? writer})
    : writer = writer ?? InlineLibraryWriter.of(db) {
    ConfigurationDatabase.initialize(configuration);
    // The library schema has the tables; a bare connection writes its own.
    if (writer == null) LibraryTaskTables.ensure(db);
    for (final row in db.select('SELECT key,value FROM assistant_chat_state')) {
      _state[row['key'] as String] = row['value'] as String;
    }
    _ensureConversations();
    _write(
      "UPDATE assistant_turns SET status='interrupted' WHERE status IN ('running','waiting')",
      const [],
    );
  }
  final Database db;
  final Database configuration;
  final LibraryWriter writer;
  final _state = <String, String>{};
  final _created = <Map<String, Object?>>[];

  void _write(String sql, List<Object?> parameters) => unawaited(
    writer.write(LibraryStatements.execute, (sql, parameters)).catchError((
      Object _,
    ) {
      // Conversation history is best effort; the session goes on.
    }),
  );
  bool _closed = false;
  void close() {
    _closed = true;
  }

  @override
  ToolResult? previous(String operation, String callId) {
    final rows = db.select(
      'SELECT result FROM assistant_operations WHERE id=?',
      [operation],
    );
    if (rows.isEmpty) return null;
    final json =
        jsonDecode(rows.first['result'] as String) as Map<String, dynamic>;
    if (json['status'] == 'pending') {
      return ToolResult(callId, 'failed', error: 'executionUnknown');
    }
    return ToolResult(
      callId,
      json['status'] as String,
      data: json['data'] as Map<String, dynamic>,
      error: json['error_code'] as String?,
      retryable: json['retryable'] == true,
    );
  }

  @override
  void record(String operation, ToolResult result) {
    if (_closed) return;
    _write('INSERT OR REPLACE INTO assistant_operations VALUES (?,?)', [
      operation,
      jsonEncode(result.toJson()),
    ]);
  }

  static String newId() =>
      '${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 32)}';
  static const _settingsNamespace = 'assistant';
  static const _settingsKey = 'config';

  /// The `assistant / config` settings document: [AssistantConfig.toJson]
  /// plus the API key under `apiKey`.
  static Map<String, dynamic>? _document(Database configuration) {
    final value = ConfigurationDatabase.readSetting(
      configuration,
      _settingsNamespace,
      _settingsKey,
    );
    return value is Map ? Map<String, dynamic>.from(value) : null;
  }

  AssistantConfig loadConfig() => readConfig(configuration);

  static AssistantConfig readConfig(Database configuration) =>
      _configFromDocument(_document(configuration));

  static AssistantConfig _configFromDocument(Map<String, dynamic>? document) {
    return document == null
        ? const AssistantConfig(
            usePlatform: true,
            cloudAllowed: true,
            toolsSupported: true,
          )
        : AssistantConfig.fromJson(document);
  }

  /// The saved API key; empty when none is saved.
  Future<String> key([AssistantConfig? _]) async =>
      _document(configuration)?['apiKey'] as String? ?? '';

  static void selectPlatform(Database configuration) {
    final document = _document(configuration);
    writeConfig(
      configuration,
      AssistantConfig.fromJson({
        ..._configFromDocument(document).toJson(),
        'usePlatform': true,
        'cloudAllowed': true,
        'toolsSupported': true,
        'textVerified': true,
        'streamVerified': true,
      }),
      document?['apiKey'] as String? ?? '',
    );
  }

  /// Saves [config]; a non-empty [secret] replaces the API key, an empty
  /// one keeps the saved key.
  Future<void> saveConfig(AssistantConfig config, String secret) async =>
      writeConfig(
        configuration,
        config,
        secret.isNotEmpty ? secret : await key(),
      );

  /// Validates [config] and stores it with [apiKey] (empty: none) as the
  /// assistant settings document of [configuration].
  static void writeConfig(
    Database configuration,
    AssistantConfig config,
    String apiKey,
  ) {
    config.validate();
    ConfigurationDatabase.writeSetting(
      configuration,
      _settingsNamespace,
      _settingsKey,
      {...config.toJson(), if (apiKey.isNotEmpty) 'apiKey': apiKey},
    );
  }

  void _ensureConversations() {
    if (conversations.isEmpty) {
      final hasLegacy = db
          .select('SELECT 1 FROM assistant_turns LIMIT 1')
          .isNotEmpty;
      _addConversation(hasLegacy ? 'legacy' : newId());
    }
    if (_state['active'] == null) {
      _setLocal('active', conversations.first['id'] as String);
    }
  }

  void _addConversation(String id) {
    final created = DateTime.now().microsecondsSinceEpoch;
    _created.add({'id': id, 'title': '', 'created': created});
    _write('INSERT INTO assistant_conversations VALUES (?,?,?)', [
      id,
      '',
      created,
    ]);
  }

  void _setLocal(String key, String value) {
    _state[key] = value;
    _write(
      'INSERT INTO assistant_chat_state VALUES (?,?) ON CONFLICT(key) DO UPDATE SET value=excluded.value',
      [key, value],
    );
  }

  String get conversationId => _state['active']!;

  /// Saved conversations, newest first, with those still being written.
  List<Map<String, Object?>> get conversations {
    final saved = [
      for (final row in db.select(
        'SELECT * FROM assistant_conversations ORDER BY created DESC',
      ))
        Map<String, Object?>.of(row),
    ];
    final ids = {for (final row in saved) row['id']};
    final pending = [
      for (final row in _created)
        if (!ids.contains(row['id'])) row,
    ];
    if (pending.isEmpty) return saved;
    return [...pending, ...saved]
      ..sort((a, b) => (b['created'] as int).compareTo(a['created'] as int));
  }

  String get draft => _state['draft:$conversationId'] ?? '';

  void saveDraft(String value) {
    if (!_closed) _setLocal('draft:$conversationId', value);
  }

  void selectConversation(String id) {
    if (!conversations.any((c) => c['id'] == id)) return;
    _setLocal('active', id);
  }

  String createConversation() {
    final id = newId();
    _addConversation(id);
    selectConversation(id);
    return id;
  }

  List<Row> turns({int? limit, int offset = 0}) {
    if (limit == null) {
      return db.select(
        'SELECT * FROM assistant_turns WHERE conversation_id=? ORDER BY created,id',
        [conversationId],
      );
    }
    return db
        .select(
          'SELECT * FROM assistant_turns WHERE conversation_id=? ORDER BY created DESC,id DESC LIMIT ? OFFSET ?',
          [conversationId, limit, offset],
        )
        .reversed
        .toList();
  }

  bool hasEarlier(int loaded) =>
      (db.select(
            'SELECT COUNT(*) AS total FROM assistant_turns WHERE conversation_id=?',
            [conversationId],
          ).first['total']
          as int) >
      loaded;
  void saveTurn(
    String id,
    String status,
    List<ModelMessage> messages, {
    String? error,
    int? tokens,
  }) {
    _write(
      'INSERT INTO assistant_turns (id,status,messages,error,tokens,created,conversation_id) VALUES (?,?,?,?,?,?,?) ON CONFLICT(id) '
      'DO UPDATE SET status=excluded.status,messages=excluded.messages,error=excluded.error,tokens=excluded.tokens',
      [
        id,
        status,
        jsonEncode(messages.map((m) => m.toJson()).toList()),
        error,
        tokens,
        DateTime.now().microsecondsSinceEpoch,
        conversationId,
      ],
    );
    final title = messages.where((m) => m.role == 'user').firstOrNull?.text;
    if (title != null) {
      final short = title.substring(0, min(60, title.length));
      for (final row in _created) {
        if (row['id'] == conversationId && row['title'] == '') {
          row['title'] = short;
        }
      }
      _write(
        "UPDATE assistant_conversations SET title=? WHERE id=? AND title=''",
        [short, conversationId],
      );
    }
  }
}
