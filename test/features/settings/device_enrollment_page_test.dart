import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/presentation/settings/device_enrollment_page.dart';

import '../../app_test_host.dart';

class _Space implements SpaceModel {
  @override
  String? get accountId => owner;
  String? owner = 'space_test';
  @override
  String? get localDeviceId => null;
  int limit = 2, calls = 0;
  String? replaced;
  bool fail = false;
  @override
  Future<Map<String, dynamic>> deviceEnrollment() async => {
    'used': 2,
    'limit': limit,
    'items': [
      {
        'device_id': 'phone',
        'name': 'iPhone 14',
        'platform': 'ios',
        'updated_at': '2026-12-10T01:00:00Z',
      },
      {'device_id': 'mac', 'name': 'MacBook Pro', 'platform': 'macos'},
    ],
  };
  @override
  Future<void> enrollDevice(
    String expectedOwner, {
    String? replaceDeviceId,
  }) async {
    calls++;
    if (fail) throw const RelayApiException('unavailable', 503);
    replaced = replaceDeviceId;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ChangedSpace extends _Space {
  @override
  Future<Map<String, dynamic>> deviceEnrollment() async {
    owner = 'another-space';
    return super.deviceEnrollment();
  }
}

void main() {
  testWidgets(
    'identity changes while loading cannot present the old replacement list',
    (tester) async {
      await tester.pumpWidget(
        TestApp(home: DeviceEnrollmentPage(space: _ChangedSpace())),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('device-enrollment-submit')),
        findsNothing,
      );
      expect(find.text('iPhone 14'), findsNothing);
    },
  );

  testWidgets(
    'full quota requires selection and explicit replacement confirmation',
    (tester) async {
      final space = _Space();
      await tester.pumpWidget(
        TestApp(home: DeviceEnrollmentPage(space: space)),
      );
      await tester.pumpAndSettle();
      expect(find.text('设备数量：2/2'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('device-enrollment-submit')));
      await tester.pump();
      expect(space.calls, 0);
      await tester.tap(find.byKey(const ValueKey('replace-device-phone')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('device-enrollment-submit')));
      await tester.pumpAndSettle();
      expect(space.calls, 0);
      await tester.tap(find.text('取消').last);
      await tester.pumpAndSettle();
      expect(space.calls, 0);
      await tester.tap(find.byKey(const ValueKey('device-enrollment-submit')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(ShadButton, '替换所选设备并继续').last,
      );
      await tester.pumpAndSettle();
      expect(space.calls, 1);
      expect(space.replaced, 'phone');
    },
  );

  testWidgets('available slot can register without replacing another device', (
    tester,
  ) async {
    final space = _Space()..limit = 3;
    await tester.pumpWidget(TestApp(home: DeviceEnrollmentPage(space: space)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('device-enrollment-submit')));
    await tester.pumpAndSettle();
    expect(space.calls, 1);
    expect(space.replaced, isNull);
  });

  testWidgets('failed replacement keeps the selection for retry', (
    tester,
  ) async {
    final space = _Space()..fail = true;
    await tester.pumpWidget(TestApp(home: DeviceEnrollmentPage(space: space)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('replace-device-phone')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('device-enrollment-submit')));
    await tester.pumpAndSettle();
    await tester.tap(
      find.widgetWithText(ShadButton, '替换所选设备并继续').last,
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('replace-device-phone')), findsOneWidget);
    expect(space.replaced, isNull);
  });
}
