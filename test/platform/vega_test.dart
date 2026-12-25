import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:openplayx/platform/input/remote_back.dart';
import 'package:openplayx/platform/vega/vega_platform.dart';

void main() {
  testWidgets('Back on the first screen hands the app back to the system', (
    tester,
  ) async {
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        calls.add(call.method);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await tester.pumpWidget(
      RemoteBack(
        navigator: GlobalKey<NavigatorState>(),
        exit: SystemNavigator.pop,
        child: Focus(
          focusNode: focus,
          autofocus: true,
          child: const SizedBox(),
        ),
      ),
    );
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(calls, contains('SystemNavigator.pop'));
  });

  test('Vega keeps every file below its own data directory', () async {
    final paths = VegaPathProvider();
    expect(await paths.getApplicationSupportPath(), startsWith('/data/'));
    expect(await paths.getApplicationDocumentsPath(), startsWith('/data/'));
    expect(await paths.getApplicationCachePath(), startsWith('/data/'));
    expect(await paths.getDownloadsPath(), isNull);
  });
}
