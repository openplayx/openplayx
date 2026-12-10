import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/source_config.dart';

void main() {
  const unnamed = SourceConfig(
    id: 'nas',
    kind: SourceKind.smb,
    name: '',
    address: 'smb://192.168.1.107',
  );

  test('connection labels share the custom-name or type-address rule', () {
    expect(unnamed.displayName, 'SMB · smb://192.168.1.107');
    expect(unnamed.copyWith(name: '   ').displayName, unnamed.displayName);
    expect(unnamed.copyWith(name: '  Home NAS  ').displayName, 'Home NAS');
    expect(
      const SourceConfig(
        id: 'drive',
        kind: SourceKind.googledrive,
        name: '',
        address: 'googledrive://account',
      ).displayName,
      'Google Drive · googledrive://account',
    );
  });

  test('display labels never replace the stored configuration name', () {
    for (final name in ['', '  Home NAS  ']) {
      final config = unnamed.copyWith(name: name);
      expect(config.toJson()['name'], name);
      final restored = SourceConfig.fromJson(config.toJson());
      expect(restored.configuredName, name);
      expect(restored.displayName, config.displayName);
      expect(config.copyWith(enabled: false).configuredName, name);
    }
  });
}
