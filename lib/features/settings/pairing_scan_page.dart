import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../l10n/l10n.dart';

class PairingScanPage extends StatefulWidget {
  const PairingScanPage({super.key, required this.validate});
  final String Function(String) validate;
  @override
  State<PairingScanPage> createState() => PairingScanPageState();
}

class PairingScanPageState extends State<PairingScanPage>
    with WidgetsBindingObserver {
  final _controller = MobileScannerController(formats: [BarcodeFormat.qrCode]);
  bool _done = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_controller.value.hasCameraPermission) return;
    if (state == AppLifecycleState.resumed && !_done) {
      unawaited(_controller.start().catchError((Object _) {}));
    } else if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      unawaited(_controller.stop().catchError((Object _) {}));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.syncSpaceScan)),
      body: MobileScanner(
        controller: _controller,
        errorBuilder: (_, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(l.syncSpaceCameraFallback),
          ),
        ),
        onDetect: (capture) {
          if (_done) return;
          for (final barcode in capture.barcodes) {
            try {
              final raw = barcode.rawValue ?? '';
              widget.validate(raw);
              _done = true;
              // Return the original payload for the caller to validate and review.
              Navigator.pop(context, raw);
              return;
            } on FormatException {
              continue;
            }
          }
        },
      ),
    );
  }
}
