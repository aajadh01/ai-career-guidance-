import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class ProgressRing extends StatelessWidget {
  final double percentage; // 0.0 to 100.0
  final double size;
  final double strokeWidth;
  final String? label;
  final String? subtitle;

  const ProgressRing({
    super.key,
    required this.percentage,
    this.size = 110,
    this.strokeWidth = 10,
    this.label,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final double boundedPercent = (percentage.clamp(0, 100)) / 100.0;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Track
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: strokeWidth,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accentLight),
            ),
          ),
          // Progress Arc
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: boundedPercent,
              strokeWidth: strokeWidth,
              strokeCap: StrokeCap.round,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
          // Center Text
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label ?? '${percentage.round()}%',
                style: TextStyle(
                  fontSize: size * 0.22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: TextStyle(
                    fontSize: size * 0.11,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
