import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/bootstrap/analytics_bootstrap.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

import '../support/temp_paths.dart';

class _Binding extends AutomatedTestWidgetsFlutterBinding {
  final rasterized = Completer<void>();
  bool waited = false;

  @override
  Future<void> get waitUntilFirstFrameRasterized {
    waited = true;
    return rasterized.future;
  }
}

void main() {
  final binding = _Binding();

  testWidgets(
    'first frame and interaction do not wait for analytics; replay preserves state',
    (tester) async {
      final directory = Directory.systemTemp.createTempSync('opx_bootstrap');
      final originalPaths = PathProviderPlatform.instance;
      PathProviderPlatform.instance = TempPaths(directory.path);
      PackageInfo.setMockInitialValues(
        appName: 'OpenPlayX',
        packageName: 'com.openplayx',
        version: '1.0.1',
        buildNumber: '61',
        buildSignature: 'test',
      );
      final setup = Completer<void>();
      final calls = <String>[];
      binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('posthog_flutter'),
        (call) async {
          calls.add(call.method);
          if (call.method == 'setup') await setup.future;
          return null;
        },
      );
      final service = AnalyticsService.instance;
      Future<void> pumpUntil(bool Function() completed) async {
        for (var attempt = 0; attempt < 100 && !completed(); attempt++) {
          await tester.runAsync(() async {
            await Future<void>.delayed(const Duration(milliseconds: 5));
          });
          await tester.pump();
        }
        expect(completed(), isTrue);
      }

      try {
        await tester.pumpWidget(
          const Directionality(
            textDirection: TextDirection.ltr,
            child: AnalyticsBootstrap(child: _Counter()),
          ),
        );
        expect(find.text('Count 0'), findsOneWidget);
        expect(calls, isEmpty);
        expect(WidgetsBinding.instance, same(binding));
        expect(binding.waited, isTrue);
        binding.rasterized.complete();
        await tester.pump();
        await pumpUntil(() => calls.contains('setup'));
        expect(calls, contains('setup'));
        expect(service.enabled, isFalse);
        await tester.tap(find.text('Count 0'));
        await tester.pump();
        expect(find.text('Count 1'), findsOneWidget);
        final state = tester.state(find.byType(_Counter));
        setup.complete();
        var initialized = false;
        unawaited(service.load().then((_) => initialized = true));
        await pumpUntil(() => initialized);
        await tester.pump();
        expect(find.byType(PostHogWidget), findsOneWidget);
        expect(tester.state(find.byType(_Counter)), same(state));
        expect(find.text('Count 1'), findsOneWidget);
        expect(tester.takeException(), isNull);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.runAsync(service.close);
        binding.defaultBinaryMessenger.setMockMethodCallHandler(
          const MethodChannel('posthog_flutter'),
          null,
        );
        PathProviderPlatform.instance = originalPaths;
        directory.deleteSync(recursive: true);
      }
    },
    skip: AnalyticsService.token.isEmpty,
  );
}

class _Counter extends StatefulWidget {
  const _Counter();

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int count = 0;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => setState(() => count++),
    child: Text('Count $count'),
  );
}
