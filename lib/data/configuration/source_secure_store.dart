import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'server_environment.dart';

/// Injectable OS-backed storage for provider credentials and pairing proofs.
abstract interface class SourceSecureStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class SystemSourceSecureStore implements SourceSecureStore {
  const SystemSourceSecureStore();
  static const _storage = FlutterSecureStorage();
  @override
  Future<String?> read(String key) =>
      _storage.read(key: ServerEnvironment.secureKey(key));
  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: ServerEnvironment.secureKey(key), value: value);
  @override
  Future<void> delete(String key) =>
      _storage.delete(key: ServerEnvironment.secureKey(key));
}
