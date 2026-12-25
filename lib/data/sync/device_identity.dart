import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/app_platform.dart';
import '../configuration/server_environment.dart';
import 'device_identity_store.dart';

enum DeviceIdentityPersistence { keychain, none }

enum DeviceIdentitySource {
  androidId,
  iosVendorId,
  linuxMachineId,
  macosPlatformUuid,
  tvosVendorId,
  localInstallation,
  windowsMachineGuid,
}

/// App-scoped matching hint, never an authentication credential. Apple mobile
/// platforms keep it in device-only Keychain storage. Each other target uses
/// a system ID or the app-local installation ID.
abstract final class DeviceIdentity {
  static const _channel = MethodChannel('openplayx/device_identity');
  static Future<void>? _keychainTail;

  static DeviceIdentityPersistence persistenceFor(AppPlatform platform) =>
      switch (platform) {
        AppPlatform.ios ||
        AppPlatform.tvos => DeviceIdentityPersistence.keychain,
        AppPlatform.android ||
        AppPlatform.linux ||
        AppPlatform.macos ||
        AppPlatform.tizen ||
        AppPlatform.vega ||
        AppPlatform.web ||
        AppPlatform.webos ||
        AppPlatform.windows => DeviceIdentityPersistence.none,
      };

  // Exhaustive on purpose: a new platform must choose a policy before it can
  // compile. Runtime lookup failures may fall back; missing policies may not.
  static DeviceIdentitySource sourceFor(AppPlatform platform) =>
      switch (platform) {
        AppPlatform.android => DeviceIdentitySource.androidId,
        AppPlatform.ios => DeviceIdentitySource.iosVendorId,
        AppPlatform.linux => DeviceIdentitySource.linuxMachineId,
        AppPlatform.macos => DeviceIdentitySource.macosPlatformUuid,
        AppPlatform.tvos => DeviceIdentitySource.tvosVendorId,
        AppPlatform.tizen ||
        AppPlatform.vega ||
        AppPlatform.web ||
        AppPlatform.webos => DeviceIdentitySource.localInstallation,
        AppPlatform.windows => DeviceIdentitySource.windowsMachineGuid,
      };

  static String derive(String platform, String raw) => Hmac(
    sha256,
    utf8.encode('openplayx.device.v1:${ServerEnvironment.origin}'),
  ).convert(utf8.encode('$platform:${raw.trim().toLowerCase()}')).toString();

  static Future<String?> current() => read(AppPlatform.operatingSystem);

  static Future<String?> read(
    String platform, {
    DeviceInfoPlugin? deviceInfo,
    DeviceIdentityStore? identityStore,
  }) async {
    // Resolve outside the fallback catch: an unconfigured OS is a programming
    // error, not a temporarily unavailable system identifier.
    final target = AppPlatform.fromOperatingSystem(platform);
    final source = sourceFor(target);
    if (persistenceFor(target) == DeviceIdentityPersistence.keychain) {
      return _persistentKey(
        platform,
        () => _systemKey(platform, source, deviceInfo),
        identityStore ?? const _DeviceIdentityKeychain(),
      );
    }
    return _systemKey(platform, source, deviceInfo);
  }

  static Future<String?> _systemKey(
    String platform,
    DeviceIdentitySource source,
    DeviceInfoPlugin? deviceInfo,
  ) async {
    try {
      final info = deviceInfo ?? DeviceInfoPlugin();
      final raw = switch (source) {
        DeviceIdentitySource.androidId ||
        DeviceIdentitySource.tvosVendorId ||
        DeviceIdentitySource.windowsMachineGuid =>
          await _channel.invokeMethod<String>('getId'),
        DeviceIdentitySource.iosVendorId =>
          (await info.iosInfo).identifierForVendor,
        DeviceIdentitySource.macosPlatformUuid =>
          (await info.macOsInfo).systemGUID,
        DeviceIdentitySource.linuxMachineId => (await info.linuxInfo).machineId,
        // Browsers have no durable hardware ID. Registration uses the existing
        // local random install alias; this is an explicit policy, not omission.
        DeviceIdentitySource.localInstallation => null,
      };
      if (raw == null ||
          raw.trim().isEmpty ||
          {
            'unknown',
            'null',
            'none',
            '9774d56d682e549c',
          }.contains(raw.trim().toLowerCase()) ||
          RegExp(r'^[0{}-]+$').hasMatch(raw.trim())) {
        return null;
      }
      return derive(platform, raw);
    } catch (_) {
      // Platform unavailable, locked, or an older runner: keep the local alias.
      return null;
    }
  }

  static Future<String?> _persistentKey(
    String platform,
    Future<String?> Function() seed,
    DeviceIdentityStore store,
  ) async {
    // Foreground sync and login may request the ID together. Only one may
    // initialize it; an interrupted read must never create a second identity.
    final previous = _keychainTail;
    final done = Completer<void>();
    _keychainTail = done.future;
    if (previous != null) await previous;
    try {
      final key =
          'opx.device-identity.v1.$platform.${ServerEnvironment.active.name}';
      final saved = await store.read(key);
      if (saved != null && RegExp(r'^[a-f0-9]{64}$').hasMatch(saved)) {
        return saved;
      }
      // Seed with the existing derived ID so upgrading keeps the server's
      // current device record. No vendor ID is needed on subsequent reads.
      final id = await seed();
      // A deterministic seed also prevents separate background engines from
      // initializing different IDs. Without one, retain the local install ID.
      if (id == null) return null;
      await store.write(key, id);
      return id;
    } catch (_) {
      // A locked/unavailable Keychain is not an empty Keychain. Keep the local
      // install alias for this attempt and retry persistence on the next call.
      return null;
    } finally {
      done.complete();
      if (identical(_keychainTail, done.future)) _keychainTail = null;
    }
  }
}

/// Dedicated device-ID storage, separate from legacy credential stores. Device-
/// only and non-synchronizing so backups/iCloud do not give another device this ID.
class _DeviceIdentityKeychain implements DeviceIdentityStore {
  const _DeviceIdentityKeychain();
  static const _storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accountName: 'openplayx.device-identity',
      accessibility: KeychainAccessibility.first_unlock_this_device,
      synchronizable: false,
    ),
  );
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
