import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'match_score_badge.dart';

class CareerCard extends StatelessWidget {
  final String title;
  final String category;
  final int matchScore;
  final String salary;
  final String growthRate;
  final String description;
  final VoidCallback onTap;

  const CareerCard({
    super.key,
    required this.title,
    required this.category,
    required this.matchScore,
    required this.salary,
    required this.growthRate,
    required this.description,
    required this.onTap,
  });

  IconData _getIconForCareer(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('data') || lower.contains('analyst')) return Icons.analytics_outlined;
    if (lower.contains('ai') || lower.contains('ml') || lower.contains('research')) return Icons.psychology_outlined;
    if (lower.contains('design') || lower.contains('ui')) return Icons.palette_outlined;
    if (lower.contains('security')) return Icons.security_outlined;
    if (lower.contains('cloud') || lower.contains('devops')) return Icons.cloud_queue_outlined;
    if (lower.contains('product') || lower.contains('business')) return Icons.business_center_outlined;
    if (lower.contains('finance')) return Icons.account_balance_outlined;
    return Icons.code_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.cardBorder, width: 1.2),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.accentLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      _getIconForCareer(title),
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          category,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  MatchScoreBadge(score: matchScore),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              const Divider(height: 1, color: AppColors.cardBorder),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.payments_outlined, size: 16, color: AppColors.success),
                      const SizedBox(width: 6),
                      Text(
                        salary,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.trending_up, size: 16, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Text(
                        growthRate,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
