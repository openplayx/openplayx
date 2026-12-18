import 'dart:async';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';

import '../configuration/configuration_database.dart';
import 'analytics_service.dart';

/// Pairs activation and first successful use without exposing instance IDs.
enum ActivationAnalytics {
  mcp('mcp_configured', 'mcp_first_call_succeeded'),
  builtIn('builtin_plugin_enabled', 'builtin_plugin_first_use_succeeded');

  const ActivationAnalytics(this.startedEvent, this.succeededEvent);

  final String startedEvent;
  final String succeededEvent;
  static final _random = Random.secure();
  String get _namespace =>
      'analytics_activation_${AnalyticsService.environment}_$name';
  static bool get _collecting =>
      AnalyticsService.instance.enabled || AnalyticsService.instance.forwarding;

  void start(
    Database db,
    String instanceId, {
    Map<String, Object> properties = const {},
  }) {
    if (!_collecting) return;
    try {
      final activationId = List.generate(
        16,
        (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
      ).join();
      ConfigurationDatabase.writeSetting(db, _namespace, instanceId, {
        'id': activationId,
        'completed': false,
      });
      unawaited(
        AnalyticsService.instance.capture(startedEvent, {
          ...properties,
          'activation_id': activationId,
        }),
      );
    } catch (_) {
      // Analytics must not affect the configuration change.
    }
  }

  /// Read before doing work so a later reconfiguration cannot claim this call.
  String? pending(Database db, String instanceId) {
    if (!_collecting) return null;
    try {
      final value = ConfigurationDatabase.readSetting(
        db,
        _namespace,
        instanceId,
      );
      return value is Map && value['completed'] == false
          ? value['id'] as String?
          : null;
    } catch (_) {
      return null;
    }
  }

  void succeed(
    Database db,
    String instanceId,
    String? activationId, {
    Map<String, Object> properties = const {},
  }) {
    if (activationId == null || !_collecting) return;
    try {
      db.execute(
        "UPDATE settings SET value_json=json_set(value_json,'\$.completed',json('true')), revision=revision+1 "
        "WHERE namespace=? AND scope='device' AND owner_id='local' AND key=? "
        "AND json_extract(value_json,'\$.id')=? AND json_extract(value_json,'\$.completed')=0",
        [_namespace, instanceId, activationId],
      );
      if (db.updatedRows == 1) {
        unawaited(
          AnalyticsService.instance.capture(succeededEvent, {
            ...properties,
            'activation_id': activationId,
          }),
        );
      }
    } catch (_) {
      // Use may finish as the underlying database is closing.
    }
  }

  void clear(Database db, String instanceId) {
    try {
      db.execute(
        "DELETE FROM settings WHERE namespace=? AND scope='device' AND owner_id='local' AND key=?",
        [_namespace, instanceId],
      );
    } catch (_) {
      // The original disable or removal remains authoritative.
    }
  }
}
