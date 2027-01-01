import 'dart:async';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../l10n/l10n.dart';

class PairingScanPage extends StatefulWidget {
  const PairingScanPage({
    super.key,
    required this.validate,
    this.title,
    this.instruction,
    this.manualLabel,
  });

  /// Returned instead of a code when the user wants to type it.
  static const manual = '';

  /// Names the button for typing the code; none without it.
  final String? manualLabel;
  final String? title, instruction;
  final String Function(String) validate;
  @override
  State<PairingScanPage> createState() => PairingScanPageState();
}

class PairingScanPageState extends State<PairingScanPage>
    with WidgetsBindingObserver {
  final _controller = MobileScannerController(formats: [BarcodeFormat.qrCode]);
  bool _done = false, _picking = false, _imageFailed = false;

  void _detect(BarcodeCapture capture) {
    if (_done || !mounted) return;
    for (final barcode in capture.barcodes) {
      try {
        final raw = barcode.rawValue ?? '';
        widget.validate(raw);
        _done = true;
        Navigator.pop(context, raw);
        return;
      } on FormatException {
        continue;
      }
    }
  }

  void _enterManually() {
    _done = true;
    Navigator.pop(context, PairingScanPage.manual);
  }

  Future<void> _pickImage() async {
    if (_done || _picking) return;
    setState(() {
      _picking = true;
      _imageFailed = false;
    });
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        requestFullMetadata: false,
      );
      if (file == null || !mounted || _done) return;
      final capture = await _controller.analyzeImage(file.path);
      if (capture != null) _detect(capture);
      if (mounted && !_done) setState(() => _imageFailed = true);
    } catch (_) {
      if (mounted && !_done) setState(() => _imageFailed = true);
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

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
      appBar: AppBar(title: Text(widget.title ?? l.syncSpaceScan)),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.instruction != null) ...[
                Text(widget.instruction!, textAlign: TextAlign.center),
                const SizedBox(height: 12),
              ],
              if (_imageFailed) Text(l.syncScanImageFailed),
              OutlinedButton.icon(
                key: const ValueKey('pairing-scan-image'),
                onPressed: _picking || _done ? null : _pickImage,
                icon: const Icon(Icons.photo_library_outlined),
                label: Text(l.syncScanImage),
              ),
              if (widget.manualLabel case final label?) ...[
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  key: const ValueKey('pairing-scan-manual'),
                  onPressed: _done ? null : _enterManually,
                  icon: const Icon(Icons.keyboard_outlined),
                  label: Text(label),
                ),
              ],
            ],
          ),
        ),
      ),
      body: MobileScanner(
        controller: _controller,
        errorBuilder: (context, error) {
          final reason = switch (error.errorCode) {
            MobileScannerErrorCode.permissionDenied =>
              l.pairingScanErrorPermission,
            MobileScannerErrorCode.unsupported => l.pairingScanErrorUnsupported,
            _ => l.syncSpaceCameraFallback,
          };
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(reason, textAlign: TextAlign.center),
                  if (widget.manualLabel == null) ...[
                    const SizedBox(height: 16),
                    OutlinedButton(
                      key: const ValueKey('pairing-scan-back-manual'),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(l.pairingScanBackToManual),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
        onDetect: (capture) {
          if (!_picking) _detect(capture);
        },
      ),
    );
  }
}
