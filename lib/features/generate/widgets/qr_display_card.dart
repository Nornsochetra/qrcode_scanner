import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qr_scan/utils/constants/app_colors.dart';
import 'package:qr_scan/utils/constants/app_text_styles.dart';
import 'package:qr_scan/shared/widgets/app_card.dart';
import 'package:qr_scan/shared/widgets/app_action_chip.dart';

class QrDisplayCard extends StatelessWidget {
  const QrDisplayCard({
    super.key,
    required this.qrData,
    required this.onCopy,
    required this.onShare,
  });

  final String qrData;
  final VoidCallback onCopy;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(28),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.accentLight, width: 2),
            ),
            child: QrImageView(
              data: qrData,
              version: QrVersions.auto,
              size: 200.0,
              gapless: false,
              embeddedImage: const AssetImage('assets/images/itachi.jpg'),
              embeddedImageStyle: const QrEmbeddedImageStyle(
                size: Size(36, 36),
              ),
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: AppColors.textPrimary,
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            qrData.length > 40 ? '${qrData.substring(0, 40)}…' : qrData,
            style: AppTextStyles.bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppActionChip(
                icon: Icons.copy_rounded,
                label: 'Copy Link',
                onTap: onCopy,
              ),
              const SizedBox(width: 10),
              AppActionChip(
                icon: Icons.share_rounded,
                label: 'Share',
                onTap: onShare,
              ),
            ],
          ),
        ],
      ),
    );
  }
}