import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_scan/features/scan/painters/scanner_overlay_painter.dart';

class ScannerView extends StatelessWidget {
  const ScannerView({
    super.key,
    required this.controller,
    required this.torchEnabled,
    required this.onToggleTorch,
    required this.onDetect,
  });

  final MobileScannerController controller;
  final bool torchEnabled;
  final VoidCallback onToggleTorch;
  final void Function(BarcodeCapture) onDetect;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        MobileScanner(
          controller: controller,
          onDetect: onDetect,
        ),
        Positioned.fill(
          child: CustomPaint(painter: ScannerOverlayPainter()),
        ),
        _buildTorchButton(),
        _buildScanHint(),
      ],
    );
  }

  Widget _buildTorchButton() {
    return Positioned(
      top: 12,
      right: 12,
      child: GestureDetector(
        onTap: onToggleTorch,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            torchEnabled ? Icons.flash_on_rounded : Icons.flash_off_rounded,
            color: torchEnabled ? Colors.amber : Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget _buildScanHint() {
    return Positioned(
      bottom: 16,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.45),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Point camera at a QR code',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}