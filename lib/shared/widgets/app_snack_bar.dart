import 'package:flutter/material.dart';
import 'package:qr_scan/utils/constants/app_colors.dart';

class AppSnackBar {
  AppSnackBar._();

  static SnackBar show(String message) {
    return SnackBar(
      content: Text(message),
      backgroundColor: AppColors.textPrimary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }
}