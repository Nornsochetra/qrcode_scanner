import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'widgets/scanner_view.dart';
import 'widgets/scan_result_card.dart';
import 'package:qr_scan/shared/widgets/app_card.dart';

class ScanTab extends StatefulWidget {
  const ScanTab({super.key});

  @override
  State<ScanTab> createState() => _ScanTabState();
}

class _ScanTabState extends State<ScanTab> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  String? _scannedResult;
  bool _torchEnabled = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    final barcodes = capture.barcodes;
    if (barcodes.isNotEmpty) {
      setState(() => _scannedResult = barcodes.first.rawValue);
    }
  }

  void _toggleTorch() {
    _controller.toggleTorch();
    setState(() => _torchEnabled = !_torchEnabled);
  }

  void _copyResult() {
    if (_scannedResult == null) return;
    Clipboard.setData(ClipboardData(text: _scannedResult!));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Result copied!'),
        backgroundColor: const Color(0xFF1A1F36),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 8),
          Expanded(
            child: AppCard(
              padding: EdgeInsets.zero,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: ScannerView(
                  controller: _controller,
                  torchEnabled: _torchEnabled,
                  onToggleTorch: _toggleTorch,
                  onDetect: _onDetect,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ScanResultCard(
            result: _scannedResult,
            onCopy: _copyResult,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}