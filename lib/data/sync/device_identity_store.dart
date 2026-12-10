/// Storage boundary reserved for the device identifier. Credentials and
/// temporary Space pairing material use SQLite, never this interface.
abstract interface class DeviceIdentityStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}
