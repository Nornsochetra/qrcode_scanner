import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/qr_input_card.dart';
import 'widgets/qr_display_card.dart';

class GenerateTab extends StatefulWidget {
  const GenerateTab({super.key});

  @override
  State<GenerateTab> createState() => _GenerateTabState();
}

class _GenerateTabState extends State<GenerateTab> {
  final TextEditingController _controller = TextEditingController();
  String _qrData = 'https://sochetra.com';

  @override
  void initState() {
    super.initState();
    _controller.text = _qrData;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _generateQR() {
    final input = _controller.text.trim();
    if (input.isNotEmpty) {
      setState(() => _qrData = input);
      FocusScope.of(context).unfocus();
    }
  }

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _qrData));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Copied to clipboard!'),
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
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 8),
          QrInputCard(
            controller: _controller,
            onGenerate: _generateQR,
          ),
          const SizedBox(height: 16),
          QrDisplayCard(
            qrData: _qrData,
            onCopy: _copyToClipboard,
            onShare: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Share coming soon!'),
                  backgroundColor: const Color(0xFF1A1F36),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.all(16),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}