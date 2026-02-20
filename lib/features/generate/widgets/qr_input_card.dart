import 'package:flutter/material.dart';
import 'package:qr_scan/utils/constants/app_colors.dart';
import 'package:qr_scan/utils/constants/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';

class QrInputCard extends StatelessWidget {
  const QrInputCard({
    super.key,
    required this.controller,
    required this.onGenerate,
  });

  final TextEditingController controller;
  final VoidCallback onGenerate;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Enter Content', style: AppTextStyles.label),
          const SizedBox(height: 10),
          TextField(
            controller: controller,
            style: AppTextStyles.body,
            decoration: InputDecoration(
              hintText: 'URL, text, contact info...',
              hintStyle: AppTextStyles.hint,
              filled: true,
              fillColor: AppColors.accentLight,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              suffixIcon: IconButton(
                icon: const Icon(
                  Icons.clear_rounded,
                  color: AppColors.textSecondary,
                  size: 18,
                ),
                onPressed: controller.clear,
              ),
            ),
            onSubmitted: (_) => onGenerate(),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: onGenerate,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: const Text('Generate QR Code', style: AppTextStyles.button),
            ),
          ),
        ],
      ),
    );
  }
}