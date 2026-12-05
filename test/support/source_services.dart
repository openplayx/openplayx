import 'package:openplayx/data/sources/source_config.dart';

// Connections to the disposable services in tool/source_services/compose.yaml,
// shared by tool/source_services/probe_test.dart and the private App sources integration suite.

/// Connection to the compose.yaml service for [kind] on [host].
SourceConfig sourceServiceConfig(
  SourceKind kind,
  String host,
  Map<String, dynamic> defines,
) => SourceConfig(
  id: 'probe-${kind.name}',
  kind: kind,
  name: '${kind.label} Test',
  address: switch (kind) {
    SourceKind.onedrive || SourceKind.dropbox || SourceKind.googledrive =>
      throw UnsupportedError('Cloud sources require real OAuth accounts'),
    SourceKind.local => '/',
    SourceKind.smb => 'smb://$host/media',
    SourceKind.webdav => 'http://$host:18080/media',
    SourceKind.ftp => 'ftp://$host:2121/media',
    SourceKind.sftp => 'sftp://$host:2222/media',
    SourceKind.s3 => 'http://$host:19000/media',
    SourceKind.plex => 'http://$host:13240',
    SourceKind.jellyfin => 'http://$host:18096',
    SourceKind.emby => 'http://$host:18097',
    SourceKind.dlna => 'http://$host:8200/rootDesc.xml',
  },
  username: switch (kind) {
    SourceKind.dlna || SourceKind.plex => '',
    _ => 'openplayx-test',
  },
  userId: switch (kind) {
    SourceKind.jellyfin => defines['JELLYFIN_USER_ID'] as String? ?? '',
    SourceKind.emby => defines['EMBY_USER_ID'] as String? ?? '',
    _ => '',
  },
);

String sourceServiceSecret(SourceKind kind, Map<String, dynamic> defines) =>
    switch (kind) {
      SourceKind.plex => 'test-token',
      SourceKind.jellyfin => defines['JELLYFIN_TOKEN'] as String? ?? '',
      SourceKind.emby => defines['EMBY_TOKEN'] as String? ?? '',
      SourceKind.local || SourceKind.dlna => '',
      _ => 'test-only-password',
    };
