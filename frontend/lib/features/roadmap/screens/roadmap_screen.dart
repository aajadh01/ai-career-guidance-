import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/models/roadmap_model.dart';
import '../../../shared/services/providers.dart';

class RoadmapScreen extends ConsumerStatefulWidget {
  const RoadmapScreen({super.key});

  @override
  ConsumerState<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends ConsumerState<RoadmapScreen> {
  final Set<String> _togglingTaskIds = {};

  Future<void> _toggleTask(RoadmapTaskModel task) async {
    setState(() => _togglingTaskIds.add(task.id));
    try {
      await ref.read(apiServiceProvider).updateTaskStatus(task.id, !task.completed);
      ref.invalidate(activeRoadmapProvider);
      ref.invalidate(progressStatsProvider);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update task: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _togglingTaskIds.remove(task.id));
      }
    }
  }

  IconData _getTaskTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'learning':
        return Icons.menu_book_outlined;
      case 'practice':
        return Icons.terminal_outlined;
      case 'quiz':
        return Icons.quiz_outlined;
      case 'project':
        return Icons.rocket_launch_outlined;
      case 'milestone':
        return Icons.emoji_events_outlined;
      default:
        return Icons.check_circle_outline;
    }
  }

  Color _getTaskTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'learning':
        return AppColors.info;
      case 'practice':
        return AppColors.primary;
      case 'quiz':
        return AppColors.warning;
      case 'project':
        return AppColors.success;
      case 'milestone':
        return const Color(0xFFE84393);
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final roadmapAsync = ref.watch(activeRoadmapProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Personalized Roadmap',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: false,
      ),
      body: roadmapAsync.when(
        data: (roadmap) => _buildRoadmapBody(context, roadmap),
        loading: () => const LoadingIndicator(message: 'Generating your phased career roadmap...'),
        error: (err, _) => ErrorStateView(
          message: 'Error loading roadmap: $err',
          onRetry: () => ref.invalidate(activeRoadmapProvider),
        ),
      ),
    );
  }

  Widget _buildRoadmapBody(BuildContext context, RoadmapModel roadmap) {
    return RefreshIndicator(
      onRefresh: () async => ref.invalidate(activeRoadmapProvider),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Target Role Header Card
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
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'TARGET ROLE',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          roadmap.targetRole,
                          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          roadmap.aiRoadmapAdvice.isNotEmpty
                              ? roadmap.aiRoadmapAdvice
                              : 'Execute tasks sequentially to compound measurable portfolio skills.',
                          style: const TextStyle(fontSize: 12.5, color: Colors.white70, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  ProgressRing(
                    percentage: roadmap.overallProgress.toDouble(),
                    size: 85,
                    strokeWidth: 8,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Phases Expansion List
            const Text(
              'Roadmap Phases & Milestones',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),

            ...roadmap.phases.map((phase) {
              final completedTasksInPhase = phase.tasks.where((t) => t.completed).length;
              final totalTasksInPhase = phase.tasks.length;

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Theme(
                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    initiallyExpanded: true,
                    title: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: phase.completed ? AppColors.successLight : AppColors.accentLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Phase ${phase.phaseNumber}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: phase.completed ? AppColors.success : AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            phase.title,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Row(
                        children: [
                          Text(phase.duration, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          const SizedBox(width: 8),
                          const Text('•', style: TextStyle(color: AppColors.textMuted)),
                          const SizedBox(width: 8),
                          Text(
                            '$completedTasksInPhase / $totalTasksInPhase completed',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: phase.completed ? AppColors.success : AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Column(
                          children: phase.tasks.map((task) {
                            final isToggling = _togglingTaskIds.contains(task.id);
                            final icon = _getTaskTypeIcon(task.type);
                            final color = _getTaskTypeColor(task.type);

                            return Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: task.completed ? AppColors.surfaceLight : Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: task.completed ? AppColors.primary.withValues(alpha: 0.2) : AppColors.cardBorder,
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IconButton(
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    icon: isToggling
                                        ? const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(strokeWidth: 2),
                                          )
                                        : Icon(
                                            task.completed ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
                                            color: task.completed ? AppColors.primary : AppColors.textMuted,
                                            size: 24,
                                          ),
                                    onPressed: () => _toggleTask(task),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: color.withValues(alpha: 0.12),
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(icon, size: 12, color: color),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    task.type.toUpperCase(),
                                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const Spacer(),
                                            Text(
                                              '~${task.estimatedHours} hrs',
                                              style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          task.title,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textPrimary,
                                            decoration: task.completed ? TextDecoration.lineThrough : null,
                                          ),
                                        ),
                                        if (task.description.isNotEmpty) ...[
                                          const SizedBox(height: 4),
                                          Text(
                                            task.description,
                                            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
