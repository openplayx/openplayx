/// A storage boundary injected by the capability layer. Implementations own
/// their SQLite connections; repositories cannot import library orchestration.
abstract interface class LibraryWorkExecutor {
  Future<Object?> request(String operation, Map<String, Object?> arguments);
  void close();
}
