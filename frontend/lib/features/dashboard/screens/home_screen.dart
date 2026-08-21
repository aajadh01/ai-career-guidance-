import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/career_card.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/services/providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;
    final userName = user?.name.isNotEmpty == true ? user!.name : 'Student';

    final matchesAsync = ref.watch(careerMatchesProvider);
    final progressAsync = ref.watch(progressStatsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  userName.substring(0, 1).toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, $userName 👋',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const Text(
                  'Track your path & career progress',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(careerMatchesProvider);
          ref.invalidate(progressStatsProvider);
          ref.invalidate(activeRoadmapProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Career Readiness & Daily Motivation Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.28),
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
                              'CAREER READINESS',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Your Career Journey is Active',
                            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Complete personalized roadmap phases to level up your match confidence.',
                            style: TextStyle(fontSize: 12.5, color: Colors.white70, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    progressAsync.when(
                      data: (stats) => ProgressRing(
                        percentage: (stats['careerReadinessScore'] ?? 58).toDouble(),
                        size: 90,
                        strokeWidth: 8,
                      ),
                      loading: () => const ProgressRing(percentage: 55, size: 90),
                      error: (_, __) => const ProgressRing(percentage: 50, size: 90),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Interactive Hub Quick Actions Grid
              const Text(
                'AI Career Tools',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.35,
                children: [
                  StatCard(
                    title: 'What-If Simulator',
                    value: 'Simulate',
                    icon: Icons.tune_rounded,
                    color: const Color(0xFF6C5CE7),
                    subtitle: 'Multi-skill',
                    onTap: () => context.push('/simulator'),
                  ),
                  StatCard(
                    title: 'Real Challenges',
                    value: 'Experience',
                    icon: Icons.code_rounded,
                    color: const Color(0xFF00B894),
                    subtitle: 'AI Evaluated',
                    onTap: () => context.push('/challenges'),
                  ),
                  StatCard(
                    title: 'Learning Library',
                    value: 'Resources',
                    icon: Icons.menu_book_rounded,
                    color: const Color(0xFF0984E3),
                    subtitle: 'Courses & Docs',
                    onTap: () => context.push('/resources'),
                  ),
                  StatCard(
                    title: 'Growth Reassessment',
                    value: 'Reassess',
                    icon: Icons.psychology_outlined,
                    color: const Color(0xFFE17055),
                    subtitle: 'Update DNA',
                    onTap: () => context.push('/reassessment'),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Top Career Matches Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Your Top Career Matches',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  TextButton(
                    onPressed: () => context.go('/explore'),
                    child: const Text('View All', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              matchesAsync.when(
                data: (matches) {
                  if (matches.isEmpty) {
                    return const Center(child: Text('No career matches found yet.'));
                  }
                  final topMatches = matches.take(4).toList();
                  return ListView.builder(
                    itemCount: topMatches.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final match = topMatches[index];
                      return CareerCard(
                        title: match.name,
                        category: match.category,
                        matchScore: match.matchScore,
                        salary: match.salaryDisplay,
                        growthRate: match.growthRate,
                        description: match.description,
                        onTap: () => context.push('/careers/${match.id}'),
                      );
                    },
                  );
                },
                loading: () => const LoadingIndicator(message: 'Calculating deterministic matches...'),
                error: (err, _) => ErrorStateView(
                  message: 'Could not load career matches: $err',
                  onRetry: () => ref.invalidate(careerMatchesProvider),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
