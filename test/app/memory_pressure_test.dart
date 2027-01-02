import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/diagnostics/diagnostics_bootstrap.dart';
import 'package:openplayx/data/diagnostics/memory_pressure.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

Future<void> _systemMemoryWarning() => TestDefaultBinaryMessengerBinding
    .instance
    .defaultBinaryMessenger
    .handlePlatformMessage(
      SystemChannels.system.name,
      SystemChannels.system.codec.encodeMessage({'type': 'memoryPressure'}),
      (_) {},
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(Sentry.close);

  test('a memory warning tells what is used and what is left', () async {
    final recorded = <(String, String, Map<String, Object>)>[];
    final recorder = MemoryPressureRecorder(
      record: (category, message, {data = const {}}) async =>
          recorded.add((category, message, data)),
      available: () => 90 * 1024 * 1024,
    );
    WidgetsBinding.instance.addObserver(recorder);
    addTearDown(() => WidgetsBinding.instance.removeObserver(recorder));

    await _systemMemoryWarning();

    final (category, message, data) = recorded.single;
    expect((category, message), ('memory', 'pressure'));
    expect(data['available_mb'], 90);
    expect(data['resident_mb'], greaterThan(0));
    expect(
      data['resident_peak_mb'],
      greaterThanOrEqualTo(data['resident_mb']! as int),
    );
  });

  test('the peak is never below what is used now', () {
    const mib = 1024 * 1024;
    (Object?, Object?) report({required int now, required int peak}) {
      late Map<String, Object> recorded;
      MemoryPressureRecorder(
        record: (_, _, {data = const {}}) async => recorded = data,
        available: () => null,
        resident: () => now,
        residentPeak: () => peak,
      ).didHaveMemoryPressure();
      return (recorded['resident_mb'], recorded['resident_peak_mb']);
    }

    // Linux: the peak lags behind by a moment.
    expect(report(now: 272 * mib, peak: 272 * mib - 1), (272, 272));
    expect(report(now: 200 * mib, peak: 300 * mib), (200, 300));
  });

  test('the allowance is left out where the system does not tell it', () async {
    Map<String, Object>? recorded;
    MemoryPressureRecorder(
      record: (_, _, {data = const {}}) async => recorded = data,
      available: () => null,
    ).didHaveMemoryPressure();
    expect(recorded, isNotNull);
    expect(recorded, isNot(contains('available_mb')));
    if (!Platform.isIOS) expect(availableProcessMemory(), isNull);
  });

  test('the next report of the running app carries the warning', () async {
    SentryEvent? reported;
    await Sentry.init((options) {
      options
        ..dsn = 'https://public@example.invalid/1'
        ..beforeSend = (event, hint) {
          reported = event;
          return null;
        };
    });
    await runWithDiagnostics(DiagnosticRole.main, () async {});

    await _systemMemoryWarning();
    await Sentry.captureException(StateError('later'));

    expect(
      reported!.breadcrumbs!.where((b) => b.category == 'openplayx.memory'),
      hasLength(1),
    );
  });
}
