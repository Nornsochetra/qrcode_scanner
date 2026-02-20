import 'package:flutter/material.dart';
import 'package:qr_scan/utils/constants/app_colors.dart';
import 'package:qr_scan/utils/constants/app_text_styles.dart';

class AppActionChip extends StatelessWidget {
  const AppActionChip({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.accentLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, size: 15, color: AppColors.accent),
            const SizedBox(width: 6),
            Text(label, style: AppTextStyles.chip),
          ],
        ),
      ),
    );
  }
}