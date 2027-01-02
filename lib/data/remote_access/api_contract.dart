/// Public transport names. SQLite keys and stored outbox fingerprints stay local.
abstract final class ApiContract {
  static const fields = <String, String>{
    "watch_group_id": "watchGroupId",
    "watch_group_name": "watchGroupName",
    "watch_group_history": "watchGroupHistory",
    "availability_clock": "availabilityClock",
    "write_clock": "writeClock",
    "field_clocks": "fieldClocks",
    "operation_id": "operationId",
    "source_uid": "sourceId",
    "media_uid": "mediaId",
    "resource_uid": "resourceId",
    "timeline_uid": "timelineId",
    "saved_subtitle_uid": "savedSubtitleId",
    "source_session_id": "sourceSessionId",
    "source_seq": "sourceSeq",
    "space_id": "spaceId",
    "session_id": "sessionId",
    "device_id": "deviceId",
    "checkpoint_id": "checkpointId",
    "pairing_id": "pairingId",
    "request_id": "requestId",
    "recovery_secret": "recoverySecret",
    "join_secret": "joinSecret",
    "mutation_id": "mutationId",
    "install_id": "installId",
    "device_key": "deviceKey",
    "replace_device_id": "replaceDeviceId",
    "item_id": "itemId",
    "base_version": "baseVersion",
    "base_locator_version": "baseLocatorVersion",
    "confirmed_replacement": "confirmedReplacement",
    "metadata_key": "metadataKey",
    "duration_ms": "durationMs",
    "position_ms": "positionMs",
    "playback_epoch": "playbackEpoch",
    "report_epoch": "reportEpoch",
    "last_seq": "lastSeq",
    "created_at": "createdAt",
    "updated_at": "updatedAt",
    "deleted_at": "deletedAt",
    "received_at": "receivedAt",
    "locator_version": "locatorVersion",
    "account_access_token": "accountAccessToken",
    "has_more": "hasMore",
    "next_cursor": "nextCursor",
    "history_cleared": "historyCleared",
    "scan_roots": "scanRoots",
    "scan_exclusions": "scanExclusions",
    "scan_enabled": "scanEnabled",
    "key_id": "keyId",
    "key_backup": "keyBackup",
    "public_key": "publicKey",
    "key_envelope": "keyEnvelope",
    "browse_mode": "browseMode",
    "previous_proof": "previousProof",
    "reset_allowed": "resetAllowed",
    "has_key_backup": "hasKeyBackup",
  };
  static Object? _map(Object? value, Map<String, String> names) {
    if (value is List) return value.map((v) => _map(v, names)).toList();
    if (value is Map) {
      return <String, dynamic>{
        for (final entry in value.entries)
          names[entry.key] ?? entry.key as String: _map(entry.value, names),
      };
    }
    return value;
  }

  static Map<String, String> _fields(String path) =>
      path.startsWith('/v1/auth/') || path.startsWith('/v1/remote-access/')
      ? const {'userId': 'accountId', 'userPolicies': 'accountPolicies'}
      : fields;
  static Map<String, dynamic> request(
    Map<String, dynamic> value,
    String path,
  ) => Map<String, dynamic>.from(_map(value, _fields(path)) as Map);
  static Map<String, dynamic> response(
    Map<String, dynamic> value,
    String path,
  ) {
    final result = Map<String, dynamic>.from(
      _map(value, {
        for (final e in _fields(path).entries)
          if (e.key != 'space_id') e.value: e.key,
      }) as Map,
    );
    if (result['spaceId'] is String && result['userId'] == null) {
      result['userId'] = result['spaceId'];
    }
    if (result['identityType'] == 'space') {
      result['identityType'] = 'sync-space';
    }
    return result;
  }
}
