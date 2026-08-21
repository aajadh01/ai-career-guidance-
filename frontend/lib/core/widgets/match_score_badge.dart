import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class MatchScoreBadge extends StatelessWidget {
  final int score;
  final double size;

  const MatchScoreBadge({
    super.key,
    required this.score,
    this.size = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accentLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.bolt, size: 16, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(
            '$score% Match',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
