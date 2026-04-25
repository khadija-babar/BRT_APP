import 'package:flutter/material.dart';
import '../utils/constants.dart';

class BrtLogo extends StatelessWidget {
  final double size;
  final bool darkBackground;

  const BrtLogo({super.key, this.size = 100, this.darkBackground = false});

  @override
  Widget build(BuildContext context) {
    final textColor =
        darkBackground ? Colors.white : AppColors.primaryGreen;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer circle
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: darkBackground
                    ? Colors.white24
                    : AppColors.primaryGreen.withAlpha(51),
                width: 2,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'ZU',
                style: TextStyle(
                  fontSize: size * 0.4,
                  fontWeight: FontWeight.w900,
                  color: textColor,
                  letterSpacing: -2,
                ),
              ),
              Text(
                "Let's go Peshawar",
                style: TextStyle(
                  fontSize: size * 0.105,
                  color: AppColors.accentTeal,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
