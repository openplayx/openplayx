import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:openplayx/presentation/settings/pairing_scan_page.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';

import '../../app_test_host.dart';

void main() {
  testWidgets(
    'pairing scanner ignores invalid QR codes, handles image failure and returns one valid code',
    (tester) async {
      const imagePicker = MethodChannel('plugins.flutter.io/image_picker');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        imagePicker,
        (_) async => '/fixture/image.png',
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          imagePicker,
          null,
        ),
      );
      String? result;
      final checked = <String>[];
      await tester.pumpWidget(
        TestApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  result = await Navigator.of(context).push<String>(
                    MaterialPageRoute(
                      builder: (_) => PairingScanPage(
                        title: 'Scan Connector',
                        instruction: 'Use the QR code on the Connector page',
                        validate: (value) {
                          checked.add(value);
                          if (!value.startsWith('openplayx:')) {
                            throw const FormatException('Not a pairing code');
                          }
                          return value;
                        },
                      ),
                    ),
                  );
                },
                child: const Text('Scan'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Scan'));
      await tester.pumpAndSettle();
      expect(find.text('Scan Connector'), findsOneWidget);
      expect(
        find.text('Use the QR code on the Connector page'),
        findsOneWidget,
      );
      final l = AppLocalizations.of(
        tester.element(find.byType(PairingScanPage)),
      );
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const ValueKey('pairing-scan-image')));
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pumpAndSettle();
      expect(find.text(l.syncScanImageFailed), findsOneWidget);
      final state = tester.state<PairingScanPageState>(
        find.byType(PairingScanPage),
      );
      state.didChangeAppLifecycleState(AppLifecycleState.paused);
      state.didChangeAppLifecycleState(AppLifecycleState.resumed);
      final scanner = tester.widget<MobileScanner>(find.byType(MobileScanner));
      scanner.onDetect!(
        const BarcodeCapture(
          barcodes: [
            Barcode(rawValue: null),
            Barcode(rawValue: 'https://example.test'),
            Barcode(rawValue: 'openplayx:fixture-pairing'),
          ],
        ),
      );
      scanner.onDetect!(
        const BarcodeCapture(
          barcodes: [Barcode(rawValue: 'openplayx:duplicate')],
        ),
      );
      await tester.pumpAndSettle();
      expect(result, 'openplayx:fixture-pairing');
      expect(checked, [
        '',
        'https://example.test',
        'openplayx:fixture-pairing',
      ]);
      expect(find.text('Scan'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
