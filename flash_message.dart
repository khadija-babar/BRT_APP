import 'package:flutter/material.dart';
import '../utils/constants.dart';

enum FlashType { error, success, info }

void showFlash(BuildContext context, String message, FlashType type) {
  Color bg;
  Color textColor;
  IconData icon;

  switch (type) {
    case FlashType.success:
      bg = AppColors.successBg;
      textColor = AppColors.successGreen;
      icon = Icons.check_circle_outline;
      break;
    case FlashType.error:
      bg = AppColors.errorBg;
      textColor = AppColors.errorRed;
      icon = Icons.error_outline;
      break;
    case FlashType.info:
      bg = AppColors.infoBg;
      textColor = AppColors.infoBlue;
      icon = Icons.info_outline;
      break;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: bg,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: textColor.withAlpha(102), width: 1),
      ),
      content: Row(
        children: [
          Icon(icon, color: textColor, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message,
                style: TextStyle(
                    color: textColor, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
      duration: const Duration(seconds: 3),
    ),
  );
}
