import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/services/providers.dart';

class ResourcesScreen extends ConsumerStatefulWidget {
  const ResourcesScreen({super.key});

  @override
  ConsumerState<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends ConsumerState<ResourcesScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resourcesAsync = ref.watch(resourcesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Learning & Projects',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          tabs: const [
            Tab(text: 'Learning'),
            Tab(text: 'Projects'),
            Tab(text: 'Challenges'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildLearningTab(), // Tab 1
          _buildProjectsTab(), // Tab 2
          _buildChallengesTab(), // Tab 3
        ],
      ),
    );
  }

  // Tab 1: Learning
  Widget _buildLearningTab() {
    final courses = [
      {'title': 'HTML Basics', 'progress': 0.60, 'icon': Icons.code_rounded, 'color': const Color(0xFF6366F1)},
      {'title': 'CSS Fundamentals', 'progress': 0.45, 'icon': Icons.brush_rounded, 'color': const Color(0xFF3B82F6)},
      {'title': 'JavaScript Basics', 'progress': 0.30, 'icon': Icons.javascript_rounded, 'color': const Color(0xFFF59E0B)},
      {'title': 'Responsive Design', 'progress': 0.20, 'icon': Icons.devices_rounded, 'color': const Color(0xFF10B981)},
      {'title': 'Project: School Sports Website', 'progress': 0.10, 'icon': Icons.sports_volleyball_rounded, 'color': const Color(0xFFEC4899)},
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ...courses.map((c) {
          final p = c['progress'] as double;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: (c['color'] as Color).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(c['icon'] as IconData, color: c['color'] as Color, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        c['title'] as String,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      ),
                    ),
                    Text(
                      '${(p * 100).toInt()}%',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: p,
                    backgroundColor: AppColors.surfaceLight,
                    valueColor: AlwaysStoppedAnimation<Color>(c['color'] as Color),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  // Tab 2: Projects
  Widget _buildProjectsTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildProjectCard(
          title: 'School Sports Event Portal',
          tech: 'HTML5 • CSS3 • Responsive',
          desc: 'Build a sports tournament website with live scoreboards and schedules.',
          progress: 0.10,
        ),
        const SizedBox(height: 12),
        _buildProjectCard(
          title: 'Personal Portfolio Showcase',
          tech: 'Web • Design • UI/UX',
          desc: 'Create an interactive portfolio presenting your projects and bio.',
          progress: 0.0,
        ),
      ],
    );
  }

  Widget _buildProjectCard({required String title, required String tech, required String desc, required double progress}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 4),
          Text(tech, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
          const SizedBox(height: 8),
          Text(desc, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Progress: ${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                ),
                onPressed: () {},
                child: const Text('Continue', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Tab 3: Challenges
  Widget _buildChallengesTab() {
    final challengesAsync = ref.watch(challengesProvider);
    return challengesAsync.when(
      data: (challenges) {
        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: challenges.length,
          itemBuilder: (context, index) {
            final ch = challenges[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(ch.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text(ch.careerName, style: const TextStyle(fontSize: 12, color: AppColors.primary)),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textMuted),
                onTap: () => context.push('/challenges/${ch.id}'),
              ),
            );
          },
        );
      },
      loading: () => const LoadingIndicator(message: 'Loading practical challenges...'),
      error: (err, _) => ErrorStateView(message: 'Error: $err', onRetry: () => ref.invalidate(challengesProvider)),
    );
  }
}
