import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sync/device_descriptor.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_palette.dart';

import 'support/contrast_guard.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Device registration would otherwise query device_info/package_info
  // platform channels; tests register as the plain `OpenPlayX <os>` device.
  DeviceDescriptor.debugOverride = DeviceDescriptor.fallback();
  if (ContrastGuard.theme.isNotEmpty) {
    AppThemeController.debugDefaultPalette = AppPalette.values.byName(
      ContrastGuard.theme,
    );
  }
  // Device sensors are supplied by native hosts, which widget tests do not run.
  setUp(() {
    // Only install the mock when the suite already needs a Flutter binding.
    // Creating one here also replaces HttpClient in pure unit tests, preventing
    // their local HTTP servers from receiving requests.
    if (BindingBase.debugBindingType() == null) return;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('openplayx/device_orientation'),
          (_) async => null,
        );
    ContrastGuard.instance.start();
    addTearDown(ContrastGuard.instance.verify);
  });
  await testMain();
}
