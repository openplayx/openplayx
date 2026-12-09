// tvOS StoreKit wiring check: the native in_app_purchase plugin answers on
// Apple TV. No purchase, restore or account sign-in is attempted.
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const MaterialApp(
      home: Scaffold(body: Center(child: Text('Apple TV StoreKit check'))),
    ),
  );
  final report = <String, Object>{
    'target_platform': defaultTargetPlatform.name,
  };
  try {
    final store = InAppPurchase.instance;
    report['store_available'] = await store.isAvailable();
    const probe = 'com.openplayx.client.tvos_wiring_probe';
    final response = await store.queryProductDetails({probe});
    if (response.error != null) {
      report['query_error'] = response.error!.message;
    }
    report['query_not_found'] = response.notFoundIDs;
    report['status'] = response.notFoundIDs.contains(probe)
        ? 'passed'
        : 'failed';
  } catch (e) {
    report['status'] = 'failed';
    report['error'] = '$e';
  }
  debugPrint('OPX_TVOS_BILLING_SMOKE ${jsonEncode(report)}');
}
