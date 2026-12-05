import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Pages share their bar styling; only Android needs this native setup.
Future<void> enableEdgeToEdge() async {
  if (kIsWeb || !Platform.isAndroid) return;
  try {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  } catch (error) {
    debugPrint('Could not enable edge-to-edge: $error');
  }
}
