import 'package:openplayx/data/sync/device_identity_store.dart';

class MemoryDeviceIdentityStore implements DeviceIdentityStore {
  final values = <String, String>{};
  bool failReads = false, failWrites = false;
  int reads = 0, writes = 0;
  @override
  Future<String?> read(String key) async {
    reads++;
    if (failReads) throw StateError('locked');
    return values[key];
  }

  @override
  Future<void> write(String key, String value) async {
    writes++;
    if (failWrites) throw StateError('unavailable');
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}
