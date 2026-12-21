import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/billing_page.dart';
import 'package:openplayx/presentation/settings/usage_page.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:shadcn_ui/shadcn_ui.dart' show ShadButton;

class PreviewAccount extends RelaySubscription {
  PreviewAccount(
    super.db, {
    this.planIndex = 0,
    this.source = 'free',
    this.nextPlanIndex,
    this.autoRenew,
  });
  final int planIndex;
  final int? nextPlanIndex;
  final bool? autoRenew;
  final String source;
  final calls = <String>[];
  @override
  bool get signedIn => true;
  @override
  String get syncSpaceId => 'space_preview';
  @override
  void load() {}
  @override
  Future<Map<String, dynamic>> relayEntitlements() async {
    final result = await requestBilling('/entitlements');
    return result
      ..remove('plans')
      ..remove('products')
      ..remove('purchasesEnabled');
  }

  @override
  Future<Map<String, dynamic>> requestBilling(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    String? expectedSpace,
  }) async {
    calls.add(path);
    return {
      'spaceId': 'space_preview',
      'purchasesEnabled': true,
      'memberCount': 2,
      'entitlement': {
        'source': source,
        'plan': plans[planIndex],
        'end': '2027-01-01T00:00:00Z',
        if (autoRenew != null) 'autoRenew': autoRenew,
        if (nextPlanIndex != null) 'nextPlan': plans[nextPlanIndex!],
      },
      'period': {
        'grantedBytes': 2000000000,
        'usedBytes': 600000000,
        'availableBytes': 1350000000,
        'reservedBytes': 40000000,
        'heldBytes': 10000000,
      },
      'plans': plans,
      'products': [
        for (final p in plans.skip(1))
          {
            'provider': 'stripe',
            'planId': p['id'],
            'productId': 'price_preview_${p['id']}',
          },
      ],
    };
  }
}

final plans = [
  for (final row in [
    ('free', 0, 2, 2, 1),
    ('family6', 199, 6, 10, 2),
    ('family12', 399, 12, 10, 2),
    ('relay30', 799, 12, 30, 5),
    ('relay100', 1299, 12, 100, 5),
    ('relay500', 4499, 12, 500, 5),
  ])
    {
      'id': row.$1,
      'usdCents': row.$2,
      'memberLimit': row.$3,
      'allowanceBytes': row.$4 * 1000000000,
      'sessionBytesPerSecond': row.$5 * 1000000,
    },
];

class PreviewRemote extends RemoteAccessService {
  PreviewRemote(super.db, this.sub, {this.hasPayer = true});
  final bool hasPayer;
  final PreviewAccount sub;
  @override
  Future<void> load() async {}
  @override
  RelaySubscription get account => sub;
  @override
  RelaySubscription get billingAccount => hasPayer ? sub : super.billingAccount;
}

class PreviewSources extends SourceManager {
  PreviewSources(this.remote);
  final RemoteAccessService remote;
  @override
  Future<RemoteAccessService> get remoteSettings async => remote;
}

Future<void> _loadScreenshotFonts(WidgetTester tester) async {
  final manifest =
      jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(entry['family'] as String);
    for (final font in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(Uri.decodeFull(font['asset'] as String)));
    }
    await tester.runAsync(loader.load);
  }
  final font = File('/System/Library/Fonts/Hiragino Sans GB.ttc');
  if (font.existsSync()) {
    final loader = FontLoader('PingFang SC')
      ..addFont(Future.value(ByteData.sublistView(font.readAsBytesSync())));
    await tester.runAsync(loader.load);
  }
}

Future<void> _saveScreenshot(
  WidgetTester tester,
  GlobalKey key,
  String output,
  String name, {
  double pixelRatio = 1,
}) async {
  await tester.runAsync(() async {
    await Directory(output).create(recursive: true);
    final boundary =
        key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    try {
      final bytes = (await image.toByteData(format: ui.ImageByteFormat.png))!;
      await File('$output/$name.png').writeAsBytes(bytes.buffer.asUint8List());
    } finally {
      image.dispose();
    }
  });
}

void main() {
  Future<(PreviewSources, PreviewAccount, AppThemeController, GlobalKey)> host(
    WidgetTester tester, {
    bool usage = false,
    double width = 390,
    double scale = 1,
    int planIndex = 0,
    String source = 'free',
    int? nextPlanIndex,
    bool? autoRenew,
    bool hasPayer = true,
  }) async {
    tester.view.physicalSize = Size(width, 844);
    tester.view.devicePixelRatio = 1;
    final db = sqlite3.openInMemory(),
        account = PreviewAccount(
          sqlite3.openInMemory(),
          planIndex: planIndex,
          source: source,
          nextPlanIndex: nextPlanIndex,
          autoRenew: autoRenew,
        );
    final remote = PreviewRemote(db, account, hasPayer: hasPayer),
        sources = PreviewSources(remote),
        appearance = AppThemeController(
          initialMode: ThemeMode.light,
          initialLanguage: 'zh-Hans',
        ),
        key = GlobalKey();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      remote.dispose();
      account.db.close();
      db.close();
      appearance.dispose();
      tester.view.reset();
    });
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: OpenPlayXApp(
          appearance: appearance,
          home: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: usage
                  ? UsagePage(sources: sources)
                  : BillingPage(sources: sources),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return (sources, account, appearance, key);
  }

  Future<void> selectPlan(WidgetTester tester, String id) async {
    await tester.tap(find.byKey(const ValueKey('billing-open-plans')));
    await tester.pumpAndSettle();
    final plan = find.byKey(ValueKey('billing-plan-$id'));
    await tester.ensureVisible(plan);
    await tester.tap(plan);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'mobile subscription shows the free allowance and selecting a paid plan does not purchase',
    (tester) async {
      final (_, account, _, _) = await host(tester);
      expect(find.byKey(const ValueKey('billing-free-plan')), findsOneWidget);
      expect(find.text('0.6 / 2 GB'), findsOneWidget);
      expect(find.text('最高 1 MB/s'), findsOneWidget);
      expect(find.text('2 / 2'), findsOneWidget);
      expect(find.text('space_preview'), findsNothing);
      expect(find.text('用量'), findsNothing);
      expect(find.byKey(const ValueKey('billing-plan-relay100')), findsNothing);
      await selectPlan(tester, 'relay100');
      expect(find.text('US\$12.99'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('billing-plan-relay100')),
          matching: find.text('每月'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('billing-plan-free')),
          matching: find.text('每月'),
        ),
        findsNothing,
      );
      await tester.tap(find.byKey(const ValueKey('billing-subscribe')));
      await tester.pumpAndSettle();
      expect(find.text('确认套餐'), findsOneWidget);
      expect(find.textContaining('Stripe'), findsOneWidget);
      expect(find.textContaining('自动续费'), findsOneWidget);
      expect(account.calls, everyElement('/me'));
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(find.text('确认套餐'), findsNothing);
      expect(account.calls, everyElement('/me'));
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'Windows compares plans side by side and confirms through Stripe',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      const evidenceDir = String.fromEnvironment(
        'OPENPLAYX_WINDOWS_UX_EVIDENCE_DIR',
      );
      if (evidenceDir.isNotEmpty) await _loadScreenshotFonts(tester);
      final (_, account, _, key) = await host(tester, width: 1024);
      await selectPlan(tester, 'family6');
      final basic = find.byKey(const ValueKey('billing-plan-family6'));
      final plus = find.byKey(const ValueKey('billing-plan-family12'));
      expect(tester.getTopLeft(basic).dy, tester.getTopLeft(plus).dy);
      expect(tester.getTopLeft(basic).dx, lessThan(tester.getTopLeft(plus).dx));
      final subscribe = find.byKey(const ValueKey('billing-subscribe'));
      expect(
        find.descendant(
          of: subscribe,
          matching: find.textContaining(r'US$1.99'),
        ),
        findsOneWidget,
      );
      if (evidenceDir.isNotEmpty) {
        await _saveScreenshot(
          tester,
          key,
          evidenceDir,
          'windows-plan-comparison',
        );
      }
      await tester.tap(subscribe);
      await tester.pumpAndSettle();
      expect(find.textContaining('Stripe'), findsOneWidget);
      expect(find.textContaining('App Store'), findsNothing);
      expect(find.textContaining('自动续费'), findsOneWidget);
      expect(find.textContaining('恢复购买'), findsNothing);
      expect(account.calls, everyElement('/me'));
      if (evidenceDir.isNotEmpty) {
        await _saveScreenshot(
          tester,
          key,
          evidenceDir,
          'windows-stripe-confirmation',
        );
      }
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(account.calls, everyElement('/me'));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'usage is a separate page without accounting details or a plans button',
    (tester) async {
      final (_, account, _, _) = await host(tester, usage: true);
      expect(find.text('1.4 GB'), findsOneWidget);
      expect(find.text('已用 0.6 GB'), findsOneWidget);
      expect(find.byKey(const ValueKey('billing-subscribe')), findsNothing);
      expect(find.text('传输暂占'), findsNothing);
      expect(find.text('核对中'), findsNothing);
      expect(find.text('这个月的流量，一眼就清楚。'), findsNothing);
      expect(find.text('看套餐'), findsNothing);
      expect(account.calls, everyElement('/me'));
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'paid subscription shows current plan card at the top instead of free card',
    (tester) async {
      await host(tester, planIndex: 1, source: 'apple');
      expect(
        find.byKey(const ValueKey('billing-current-plan')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('billing-free-plan')), findsNothing);
      final card = find.byKey(const ValueKey('billing-current-plan'));
      expect(
        find.descendant(of: card, matching: find.text('0.6 / 2 GB')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: card, matching: find.text('最高 2 MB/s')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: card, matching: find.text('2 / 6')),
        findsOneWidget,
      );
      expect(find.text('用量'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'scheduled downgrade shows the next plan and cannot be bought again',
    (tester) async {
      await host(tester, planIndex: 2, source: 'apple', nextPlanIndex: 1);
      final next = find.byKey(const ValueKey('billing-next-plan'));
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('billing-current-plan')),
          matching: next,
        ),
        findsOneWidget,
      );
      expect(tester.widget<Text>(next).data, contains('家庭基础版'));
      await selectPlan(tester, 'family6');
      final button = find.byKey(const ValueKey('billing-subscribe'));
      expect(
        find.descendant(of: button, matching: find.text('已预约')),
        findsOneWidget,
      );
      expect(tester.widget<ShadButton>(button).onPressed, isNull);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'Space without a payer can view usage through its Space session',
    (tester) async {
      final (_, account, _, _) = await host(tester, hasPayer: false);
      expect(find.text('2 / 2'), findsOneWidget);
      expect(find.byKey(const ValueKey('billing-open-plans')), findsNothing);
      expect(account.calls, ['/entitlements']);
    },
  );

  testWidgets(
    'disabled auto-renewal keeps the paid plan and shows its end date',
    (tester) async {
      await host(tester, planIndex: 1, source: 'apple', autoRenew: false);
      expect(find.textContaining('已关闭自动续费'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('billing-current-plan')),
        findsOneWidget,
      );
    },
  );

  group('usage display', () {
    UsageDisplay show(num used, num available) => UsageDisplay.fromPeriod({
      'grantedBytes': 10e9,
      'usedBytes': used,
      'availableBytes': available,
    });
    test('ignores pending allowance below the plan', () {
      final d = show(7.9e9, 2.0e9);
      expect(d.exhausted, isFalse);
      expect(d.used, 7.9e9);
      expect(d.available, closeTo(2.1e9, 1));
    });
    test('caps overuse at the plan and reports used up', () {
      final d = show(10.01e9, 0);
      expect(d.exhausted, isTrue);
      expect(d.used, 10e9);
      expect(d.available, 0);
    });
    test('used up once the server stops granting relay allowance', () {
      final d = show(9.99e9, 0);
      expect(d.exhausted, isTrue);
      expect(d.used, 10e9);
    });
    test('a sliver that would show as 0 GB counts as used up', () {
      expect(show(9.998e9, 2e6).exhausted, isTrue);
    });
  });
  for (final usage in [false, true])
    testWidgets(
      'mobile ${usage ? 'usage' : 'subscription'} supports large text',
      (tester) async {
        await host(tester, usage: usage, width: 320, scale: 1.8);
        expect(tester.takeException(), isNull);
      },
    );
  const output = String.fromEnvironment('OPENPLAYX_BILLING_PREVIEW_DIR');
  testWidgets('export mobile subscription and usage screenshots', (
    tester,
  ) async {
    await _loadScreenshotFonts(tester);
    final (sources, _, appearance, key) = await host(tester, width: 430);

    await _saveScreenshot(
      tester,
      key,
      output,
      'mobile-subscription',
      pixelRatio: 2,
    );
    await selectPlan(tester, 'family6');
    await _saveScreenshot(tester, key, output, 'mobile-plans', pixelRatio: 2);
    await tester.tap(find.byKey(const ValueKey('billing-subscribe')));
    await tester.pumpAndSettle();
    await _saveScreenshot(
      tester,
      key,
      output,
      'mobile-confirmation',
      pixelRatio: 2,
    );
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    Navigator.of(
      tester.element(find.byKey(const ValueKey('billing-subscribe'))),
    ).pop();
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: OpenPlayXApp(
          appearance: appearance,
          home: UsagePage(sources: sources),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _saveScreenshot(tester, key, output, 'mobile-usage', pixelRatio: 2);
  }, skip: output.isEmpty);
}
