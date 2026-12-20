import 'dart:ffi';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:win32_registry/win32_registry.dart';

import '../../core/app_platform.dart';

/// Hardware model facts that explain which video formats a device can decode.
/// Never the user-chosen device or computer name, a serial number or an ID.
/// Unlike DeviceDescriptor, whose Windows name is the computer name.
abstract final class AnalyticsDevice {
  static Future<Map<String, Object>>? _current;

  /// Anything that cannot be read is left out.
  static Future<Map<String, Object>> properties() => _current ??= _read();

  static Future<Map<String, Object>> _read() async {
    final values = <String, String?>{};
    bool? physical;
    try {
      final platform = AppPlatform.operatingSystem;
      if (platform == 'tvos') {
        // device_info_plus has no tvOS implementation.
        values['device_model'] = _sysctl('hw.machine');
      } else if (!AppPlatform.isSmartTv) {
        final info = DeviceInfoPlugin();
        if (Platform.isIOS) {
          final ios = await info.iosInfo;
          values['device_model'] = ios.modelName;
          values['device_identifier'] = ios.utsname.machine;
          values['os_version'] = ios.systemVersion;
          physical = ios.isPhysicalDevice;
        } else if (Platform.isAndroid) {
          final android = await info.androidInfo;
          values['device_model'] = '${android.manufacturer} ${android.model}';
          values['device_identifier'] = android.device;
          // For example `qcom kalama` is a Snapdragon 8 Gen 2.
          values['device_chip'] = '${android.hardware} ${android.board}';
          values['os_version'] = android.version.release;
          physical = android.isPhysicalDevice;
        } else if (Platform.isMacOS) {
          values['device_chip'] = _sysctl('machdep.cpu.brand_string');
          final mac = await info.macOsInfo;
          values['device_model'] = mac.modelName;
          values['device_identifier'] = mac.model;
          values['os_version'] =
              '${mac.majorVersion}.${mac.minorVersion}.${mac.patchVersion}';
        } else if (Platform.isWindows) {
          _readWindows(values);
          final windows = await info.windowsInfo;
          values['os_version'] =
              '${windows.productName} ${windows.displayVersion}';
        } else if (Platform.isLinux) {
          _readLinux(values);
          final linux = await info.linuxInfo;
          values['os_version'] = linux.prettyName;
        }
      }
    } catch (_) {
      // Keep what was read; analytics never depends on device details.
    }
    return {
      for (final entry in values.entries)
        if (clean(entry.value) case final value?) entry.key: value,
      'physical_device': ?physical,
    };
  }

  /// Fits hardware names to the characters AnalyticsService accepts.
  @visibleForTesting
  static String? clean(String? value) {
    if (value == null) return null;
    var text = value
        .replaceAll(RegExp(r'\((R|TM|C)\)', caseSensitive: false), '')
        .replaceAll(RegExp(r'[^a-zA-Z0-9 _.,:()+-]'), ' ')
        .replaceAll(RegExp(r' +'), ' ')
        .replaceFirst(RegExp(r'^[^a-zA-Z0-9]+'), '');
    if (text.length > 100) text = text.substring(0, 100);
    text = text.trim();
    return text.isEmpty ? null : text;
  }

  static void _readWindows(Map<String, String?> values) {
    String? read(String path, String name) {
      try {
        final key = LOCAL_MACHINE.open(path);
        try {
          return key.getString(name);
        } finally {
          key.close();
        }
      } catch (_) {
        return null;
      }
    }

    const bios = r'HARDWARE\DESCRIPTION\System\BIOS';
    values['device_model'] = [
      ?read(bios, 'SystemManufacturer'),
      ?read(bios, 'SystemProductName'),
    ].join(' ');
    values['device_chip'] = read(
      r'HARDWARE\DESCRIPTION\System\CentralProcessor\0',
      'ProcessorNameString',
    );
    // The display adapter class; laptops often list two GPUs.
    const adapters =
        r'SYSTEM\CurrentControlSet\Control\Class'
        r'\{4d36e968-e325-11ce-bfc1-08002be10318}';
    final gpus = <String>[], drivers = <String>[];
    for (var i = 0; i < 4; i++) {
      final gpu = read('$adapters\\000$i', 'DriverDesc');
      if (gpu == null || gpus.contains(gpu)) continue;
      gpus.add(gpu);
      drivers.add(read('$adapters\\000$i', 'DriverVersion') ?? 'unknown');
    }
    // Same order in both.
    values['gpu_model'] = gpus.join(' + ');
    values['gpu_driver'] = drivers.join(' + ');
  }

  static void _readLinux(Map<String, String?> values) {
    String? read(String path) {
      try {
        return File(path).readAsStringSync().trim();
      } catch (_) {
        return null;
      }
    }

    values['device_model'] = [
      ?read('/sys/class/dmi/id/sys_vendor'),
      ?read('/sys/class/dmi/id/product_name'),
    ].join(' ');
    // PCI vendor:device, for example 8086:46a6.
    values['gpu_model'] = {
      for (var i = 0; i < 4; i++)
        if ((
              read('/sys/class/drm/card$i/device/vendor'),
              read('/sys/class/drm/card$i/device/device'),
            )
            case (final vendor?, final device?))
          '${vendor.replaceFirst('0x', '')}:${device.replaceFirst('0x', '')}',
    }.join(' + ');
    // NVIDIA's driver has its own version; the others ship with the kernel.
    final kernel = read('/proc/sys/kernel/osrelease');
    final drivers = <String>{};
    for (var i = 0; i < 4; i++) {
      try {
        final name = Link('/sys/class/drm/card$i/device/driver')
            .targetSync()
            .split('/')
            .last;
        final version = read('/sys/module/$name/version') ?? kernel;
        drivers.add(version == null ? name : '$name $version');
      } catch (_) {
        // No such card.
      }
    }
    values['gpu_driver'] = drivers.join(' + ');
  }

  /// Reads a string sysctl on Apple systems.
  static String? _sysctl(String name) {
    try {
      final lib = DynamicLibrary.process();
      final malloc = lib
          .lookupFunction<
            Pointer<Uint8> Function(Size),
            Pointer<Uint8> Function(int)
          >('malloc');
      final free = lib
          .lookupFunction<
            Void Function(Pointer<Uint8>),
            void Function(Pointer<Uint8>)
          >('free');
      final sysctl = lib
          .lookupFunction<
            Int32 Function(
              Pointer<Uint8>,
              Pointer<Uint8>,
              Pointer<Size>,
              Pointer<Void>,
              Size,
            ),
            int Function(
              Pointer<Uint8>,
              Pointer<Uint8>,
              Pointer<Size>,
              Pointer<Void>,
              int,
            )
          >('sysctlbyname');
      const capacity = 128;
      final key = malloc(name.length + 1);
      final value = malloc(capacity);
      final length = malloc(sizeOf<Size>()).cast<Size>();
      try {
        key.asTypedList(name.length + 1)
          ..setAll(0, name.codeUnits)
          ..[name.length] = 0;
        length.value = capacity;
        if (sysctl(key, value, length, nullptr, 0) != 0) return null;
        return String.fromCharCodes(
          value.asTypedList(length.value).takeWhile((c) => c != 0),
        );
      } finally {
        free(key);
        free(value);
        free(length.cast());
      }
    } catch (_) {
      return null;
    }
  }
}
