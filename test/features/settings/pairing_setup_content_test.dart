import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/settings/pairing_setup_content.dart';
import 'package:openplayx/capabilities/space/space_model.dart';

import '../../app_test_host.dart';

void main() {
  for (final width in [360.0, 1100.0]) {
    for (final camera in [true, false]) {
      testWidgets(
        'scan-first pairing and manual fallback at $width, camera=$camera',
        (tester) async {
          tester.view.physicalSize = Size(width, 1000);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final input = TextEditingController();
          addTearDown(input.dispose);
          var reviews = 0;
          var scans = 0;
          await tester.pumpWidget(
            TestApp(
              home: Scaffold(
                body: MediaQuery(
                  data: MediaQueryData(
                    size: Size(width, 1000),
                    textScaler: TextScaler.linear(1.5),
                  ),
                  child: PairingSetupContent(
                    icon: Icons.devices_outlined,
                    heading: '添加一起观看的设备',
                    preparation: '在新设备打开「共享与同步」，选择「用已有设备扫码加入」，保持二维码和配对码页面打开。',
                    reviewHint: '核对设备名称，选择观看组后再确认加入。',
                    scanLabel: '扫描新设备二维码',
                    controller: input,
                    validate: SpaceModel.pairingCode,
                    onChanged: (_) {},
                    onScan: camera ? () => scans++ : null,
                    onReview: () => reviews++,
                    inputKey: const ValueKey('code'),
                    scanKey: const ValueKey('scan'),
                    reviewKey: const ValueKey('review'),
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          if (camera) {
            expect(find.byKey(const ValueKey('code')), findsNothing);
            await tester.ensureVisible(find.byKey(const ValueKey('scan')));
            await tester.pumpAndSettle();
            await tester.tap(find.byKey(const ValueKey('scan')));
            expect(scans, 1);
            await tester.ensureVisible(
              find.byKey(const ValueKey('pairing-manual-entry')),
            );
            await tester.pumpAndSettle();
            await tester.tap(
              find.byKey(const ValueKey('pairing-manual-entry')),
            );
            await tester.pumpAndSettle();
          } else {
            expect(find.byKey(const ValueKey('scan')), findsNothing);
          }
          expect(find.byKey(const ValueKey('code')), findsOneWidget);
          expect(
            tester
                .widget<OutlinedButton>(find.byKey(const ValueKey('review')))
                .onPressed,
            isNull,
          );
          await tester.enterText(find.byKey(const ValueKey('code')), 'ABC');
          await tester.pumpAndSettle();
          expect(
            tester
                .widget<OutlinedButton>(find.byKey(const ValueKey('review')))
                .onPressed,
            isNull,
          );
          await tester.enterText(
            find.byKey(const ValueKey('code')),
            'ABCDE FGH23',
          );
          await tester.pumpAndSettle();
          await tester.ensureVisible(find.byKey(const ValueKey('review')));
          await tester.pumpAndSettle();
          await tester.tap(find.byKey(const ValueKey('review')));
          expect(reviews, 1);
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
        },
      );
    }
  }
}
