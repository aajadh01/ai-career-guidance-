import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../../core/widgets/skill_progress_bar.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/services/providers.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progressAsync = ref.watch(progressStatsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Learning & Skill Progress',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: false,
      ),
      body: progressAsync.when(
        data: (stats) => _buildProgressBody(context, stats),
        loading: () => const LoadingIndicator(message: 'Loading your growth analytics...'),
        error: (err, _) => ErrorStateView(
          message: 'Error loading progress: $err',
          onRetry: () => ref.invalidate(progressStatsProvider),
        ),
      ),
    );
  }

  Widget _buildProgressBody(BuildContext context, Map<String, dynamic> stats) {
    final int readiness = (stats['careerReadinessScore'] ?? 58).toInt();
    final int overallProgress = (stats['overallProgress'] ?? 0).toInt();
    final int streak = (stats['learningStreakDays'] ?? 3).toInt();
    final int challengesCompleted = (stats['completedChallengesCount'] ?? 1).toInt();
    final int tasksCompleted = (stats['completedTasksCount'] ?? 2).toInt();
    final List<dynamic> skillsProgress = stats['skillsProgress'] ?? [];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Readiness Hero Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.25),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('CAREER READINESS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white70)),
                      const SizedBox(height: 8),
                      Text('$readiness%', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(height: 4),
                      const Text(
                        'Measured across aptitude, skill benchmarks & challenge completion.',
                        style: TextStyle(fontSize: 12.5, color: Colors.white70, height: 1.4),
                      ),
                    ],
                  ),
                ),
                ProgressRing(percentage: readiness.toDouble(), size: 85, strokeWidth: 8),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Stat Metrics Grid
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Roadmap Done',
                  value: '$overallProgress%',
                  icon: Icons.route_outlined,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  title: 'Day Streak 🔥',
                  value: '$streak Days',
                  icon: Icons.local_fire_department_outlined,
                  color: const Color(0xFFE17055),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Tasks Finished',
                  value: '$tasksCompleted Tasks',
                  icon: Icons.task_alt_outlined,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  title: 'Challenges Done',
                  value: '$challengesCompleted Challenges',
                  icon: Icons.code_rounded,
                  color: AppColors.info,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Skills Growth Breakdown
          const Text(
            'Current Skill Proficiencies',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 12),

          if (skillsProgress.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: skillsProgress.map((sp) {
                    return SkillProgressBar(
                      skillName: sp['skillName'] ?? 'Skill',
                      currentLevel: (sp['level'] as num).toInt(),
                      requiredLevel: (sp['targetLevel'] as num?)?.toInt() ?? 80,
                    );
                  }).toList(),
                ),
              ),
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    SkillProgressBar(skillName: 'Python', currentLevel: 75, requiredLevel: 85),
                    SkillProgressBar(skillName: 'SQL', currentLevel: 70, requiredLevel: 80),
                    SkillProgressBar(skillName: 'Machine Learning', currentLevel: 55, requiredLevel: 75),
                    SkillProgressBar(skillName: 'Statistics', currentLevel: 65, requiredLevel: 80),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
