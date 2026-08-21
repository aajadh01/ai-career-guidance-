import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/match_score_badge.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../shared/services/providers.dart';

class CareerDetailScreen extends ConsumerStatefulWidget {
  final String careerId;

  const CareerDetailScreen({super.key, required this.careerId});

  @override
  ConsumerState<CareerDetailScreen> createState() => _CareerDetailScreenState();
}

class _CareerDetailScreenState extends ConsumerState<CareerDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final careerAsync = ref.watch(careerDetailProvider(widget.careerId));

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
          'Career Deep Dive',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5),
          tabs: const [
            Tab(text: 'Why Match?'),
            Tab(text: 'Overview'),
            Tab(text: 'Skill Gap'),
            Tab(text: 'Roadmap'),
          ],
        ),
      ),
      body: careerAsync.when(
        data: (career) {
          return TabBarView(
            controller: _tabController,
            children: [
              _buildWhyThisCareerTab(career), // Screen 8
              _buildOverviewTab(career), // Screen 9
              _buildSkillGapTab(career), // Screen 10
              _buildRoadmapTab(career), // Screen 11
            ],
          );
        },
        loading: () => const LoadingIndicator(message: 'Loading career intelligence...'),
        error: (err, _) => ErrorStateView(
          message: 'Error loading career: $err',
          onRetry: () => ref.invalidate(careerDetailProvider(widget.careerId)),
        ),
      ),
    );
  }

  // ==================== SCREEN 8: WHY THIS CAREER? ====================
  Widget _buildWhyThisCareerTab(dynamic career) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Why ${career.name}?',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
              ),
              MatchScoreBadge(score: career.matchScore),
            ],
          ),
          const SizedBox(height: 16),

          // Verified Green Checkmark Reasons (Screen 8 Reference)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              children: [
                _buildCheckReason('You are interested in making websites and digital products'),
                _buildCheckReason('You have strong logical thinking and problem-solving skills'),
                _buildCheckReason('You performed exceptionally well in the real-world challenge'),
                _buildCheckReason('You naturally enjoy technology and creative innovation'),
                _buildCheckReason('Your photography and design interest help build attractive interfaces'),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Your Strengths Chips (Screen 8 Reference)
          const Text(
            'Your Strengths',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildStrengthChip('Problem Solving', '81%'),
              _buildStrengthChip('Logical Thinking', '84%'),
              _buildStrengthChip('Creativity', '82%'),
            ],
          ),
          const SizedBox(height: 32),

          PrimaryButton(
            text: 'Explore This Career',
            onPressed: () => _tabController.animateTo(1),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckReason(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary, height: 1.35),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStrengthChip(String title, String score) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.accentLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.primaryDark)),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(6)),
            child: Text(score, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ==================== SCREEN 9: CAREER EXPLORER ====================
  Widget _buildOverviewTab(dynamic career) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  career.name,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 6),
                Text(
                  '${career.category} • ${career.growthRate}',
                  style: const TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),
                const Text(
                  'What do they do?',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  career.description,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Important Skills
          const Text(
            'Important Skills',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: (career.requiredSkills as List).map<Widget>((s) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Text(s.name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Education Pathway (Screen 9 Reference)
          const Text(
            'Education Pathway',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: const Text(
              '9th ➔ 10th ➔ 11th/12th or Diploma ➔ Degree / Skill Pathway ➔ Professional Career',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: AppColors.primaryDark, height: 1.4),
            ),
          ),
          const SizedBox(height: 24),

          // Related Careers
          const Text(
            'Related Careers',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildRelatedChip('UI/UX Designer'),
              _buildRelatedChip('Software Developer'),
              _buildRelatedChip('Frontend Developer'),
              _buildRelatedChip('Full Stack Developer'),
            ],
          ),
          const SizedBox(height: 32),

          PrimaryButton(
            text: 'Save Career to Profile',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Career saved to your target profile!')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
    );
  }

  // ==================== SCREEN 10: SKILL GAP ====================
  Widget _buildSkillGapTab(dynamic career) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Skill Gap Analysis (${career.name})',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 8),

          // Legend (Screen 10 Reference)
          Row(
            children: const [
              Icon(Icons.circle, color: AppColors.success, size: 10),
              SizedBox(width: 4),
              Text('You Have', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              SizedBox(width: 14),
              Icon(Icons.circle, color: AppColors.primary, size: 10),
              SizedBox(width: 4),
              Text('Required', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              SizedBox(width: 14),
              Icon(Icons.circle, color: AppColors.error, size: 10),
              SizedBox(width: 4),
              Text('Gap', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 16),

          // Skill Gap Table Matrix
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              children: [
                _buildGapRow('HTML/CSS', 20, 75, 'High', AppColors.error),
                const Divider(color: AppColors.cardBorder, height: 16),
                _buildGapRow('JavaScript', 10, 75, 'High', AppColors.error),
                const Divider(color: AppColors.cardBorder, height: 16),
                _buildGapRow('UI Design', 45, 70, 'Medium', AppColors.warning),
                const Divider(color: AppColors.cardBorder, height: 16),
                _buildGapRow('Problem Solving', 81, 80, 'Low', AppColors.success),
                const Divider(color: AppColors.cardBorder, height: 16),
                _buildGapRow('Creativity', 82, 75, 'Low', AppColors.success),
                const Divider(color: AppColors.cardBorder, height: 16),
                _buildGapRow('Communication', 65, 70, 'Medium', AppColors.warning),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Advice Note
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.accentLight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              'Focus on improving your web technologies (HTML, CSS, JavaScript) and UI Design.',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
            ),
          ),
          const SizedBox(height: 24),

          PrimaryButton(
            text: 'View Personalized Roadmap',
            onPressed: () => _tabController.animateTo(3),
          ),
        ],
      ),
    );
  }

  Widget _buildGapRow(String skill, int userVal, int reqVal, String gapLabel, Color gapColor) {
    return Row(
      children: [
        Expanded(flex: 3, child: Text(skill, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
        Expanded(flex: 2, child: Text('$userVal%', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
        Expanded(flex: 2, child: Text('$reqVal%', style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.bold))),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: gapColor.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
          child: Text(gapLabel, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: gapColor)),
        ),
      ],
    );
  }

  // ==================== SCREEN 11: PERSONALIZED ROADMAP ====================
  Widget _buildRoadmapTab(dynamic career) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Roadmap (${career.name})',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 16),

          _buildRoadmapLevel('Level 1: Web Basics', 'HTML • CSS • Build your first webpage', true, AppColors.success),
          _buildRoadmapLevel('Level 2: Make It Interactive', 'JavaScript Basics • Forms & Buttons • Events', false, AppColors.warning),
          _buildRoadmapLevel('Level 3: Design & Improve', 'UI/UX Fundamentals • Responsive Design • Website Layouts', false, AppColors.textMuted),
          _buildRoadmapLevel('Level 4: Real Project', 'Build a School Sports Website (Schedules, Results, Gallery)', false, AppColors.primary),
          const SizedBox(height: 24),

          PrimaryButton(
            text: 'View Full Roadmap',
            onPressed: () => context.go('/roadmap'),
          ),
        ],
      ),
    );
  }

  Widget _buildRoadmapLevel(String title, String tasks, bool isDone, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(isDone ? Icons.check_circle : Icons.circle_outlined, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const SizedBox(height: 4),
                Text(tasks, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.35)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
