import 'package:flutter/material.dart';
import 'package:qr_scan/utils/constants/app_colors.dart';
import 'package:qr_scan/utils/constants/app_text_styles.dart';
import 'package:qr_scan/shared/widgets/app_card.dart';

class ScanResultCard extends StatelessWidget {
  const ScanResultCard({
    super.key,
    required this.result,
    required this.onCopy,
  });

  final String? result;
  final VoidCallback onCopy;

  bool get _hasResult => result != null;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      borderColor: _hasResult ? AppColors.success.withOpacity(0.4) : null,
      child: Row(
        children: [
          _buildIcon(),
          const SizedBox(width: 14),
          Expanded(child: _buildText()),
          if (_hasResult) ...[
            const SizedBox(width: 10),
            _buildCopyButton(),
          ],
        ],
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: _hasResult
            ? AppColors.success.withOpacity(0.15)
            : AppColors.accentLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        _hasResult
            ? Icons.check_circle_rounded
            : Icons.qr_code_scanner_rounded,
        color: _hasResult ? AppColors.success : AppColors.textSecondary,
        size: 22,
      ),
    );
  }

  Widget _buildText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _hasResult ? 'Scan Result' : 'No result yet',
          style: AppTextStyles.resultLabel.copyWith(
            color: _hasResult ? AppColors.success : AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          _hasResult ? result! : 'Scan a QR code to see the result here',
          style: AppTextStyles.body.copyWith(
            color: _hasResult ? AppColors.textPrimary : AppColors.textSecondary,
            fontSize: 14,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildCopyButton() {
    return GestureDetector(
      onTap: onCopy,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.accentLight,
          borderRadius: BorderRadius.circular(9),
        ),
        child: const Icon(
          Icons.copy_rounded,
          size: 16,
          color: AppColors.accent,
        ),
      ),
    );
  }
}