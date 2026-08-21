import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class SkillProgressBar extends StatelessWidget {
  final String skillName;
  final int currentLevel;
  final int? requiredLevel;
  final String? priority;

  const SkillProgressBar({
    super.key,
    required this.skillName,
    required this.currentLevel,
    this.requiredLevel,
    this.priority,
  });

  Color _getPriorityColor(String? prio) {
    switch (prio) {
      case 'High':
        return AppColors.error;
      case 'Medium':
        return AppColors.warning;
      case 'Mastered':
        return AppColors.success;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double currentRatio = (currentLevel.clamp(0, 100)) / 100.0;
    final double? requiredRatio = requiredLevel != null ? (requiredLevel!.clamp(0, 100)) / 100.0 : null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                skillName,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Row(
                children: [
                  if (priority != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: _getPriorityColor(priority).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        priority!,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _getPriorityColor(priority),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    requiredLevel != null ? '$currentLevel% / $requiredLevel%' : '$currentLevel%',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Stack(
            children: [
              // Background track
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              // Required Level marker if present
              if (requiredRatio != null)
                FractionallySizedBox(
                  widthFactor: requiredRatio,
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              // Current Level fill
              FractionallySizedBox(
                widthFactor: currentRatio,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: _getPriorityColor(priority),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
