import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/skill_progress_bar.dart';
import '../../../core/widgets/match_score_badge.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/models/career_model.dart';
import '../../../shared/services/providers.dart';

class CareerDetailScreen extends ConsumerStatefulWidget {
  final String careerId;

  const CareerDetailScreen({super.key, required this.careerId});

  @override
  ConsumerState<CareerDetailScreen> createState() => _CareerDetailScreenState();
}

class _CareerDetailScreenState extends ConsumerState<CareerDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isGeneratingRoadmap = false;
  Map<String, dynamic>? _skillGapData;
  Map<String, dynamic>? _explanationData;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadAdditionalDetails();
  }

  Future<void> _loadAdditionalDetails() async {
    try {
      final api = ref.read(apiServiceProvider);
      final gap = await api.getSkillGap(widget.careerId);
      final exp = await api.getCareerExplanation(widget.careerId);
      if (mounted) {
        setState(() {
          _skillGapData = gap;
          _explanationData = exp;
        });
      }
    } catch (_) {}
  }

  Future<void> _setActiveRoadmap(CareerModel career) async {
    setState(() => _isGeneratingRoadmap = true);
    try {
      await ref.read(apiServiceProvider).generateRoadmap(career.id);
      ref.invalidate(activeRoadmapProvider);
      if (mounted) {
        setState(() => _isGeneratingRoadmap = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${career.name} roadmap generated and set as your active path!'),
            backgroundColor: AppColors.success,
          ),
        );
        context.go('/roadmap');
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isGeneratingRoadmap = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to generate roadmap: $e')),
        );
      }
    }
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
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune_rounded, color: AppColors.primary),
            tooltip: 'Simulate in What-If',
            onPressed: () => context.push('/simulator'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: careerAsync.when(
        data: (career) => _buildCareerBody(context, career),
        loading: () => const LoadingIndicator(message: 'Loading career insights...'),
        error: (err, _) => ErrorStateView(
          message: 'Error loading career details: $err',
          onRetry: () => ref.invalidate(careerDetailProvider(widget.careerId)),
        ),
      ),
    );
  }

  Widget _buildCareerBody(BuildContext context, CareerModel career) {
    final int score = _explanationData?['score'] ?? career.matchScore;

    return Column(
      children: [
        // Career Header Card
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder, width: 1.2),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.accentLight,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.code_rounded, color: AppColors.primary, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        career.name,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        career.category,
                        style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                MatchScoreBadge(score: score),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Tabs
        TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Skills'),
            Tab(text: 'Roadmap'),
            Tab(text: 'Jobs'),
          ],
        ),

        // Tab Content Views
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildOverviewTab(career),
              _buildSkillsTab(career),
              _buildRoadmapTab(career),
              _buildJobsTab(career),
            ],
          ),
        ),

        // Bottom Action Bar
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withValues(alpha: 0.1),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  text: 'Select as Active Roadmap',
                  icon: Icons.flag_rounded,
                  isLoading: _isGeneratingRoadmap,
                  onPressed: () => _setActiveRoadmap(career),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOverviewTab(CareerModel career) {
    final strengths = (_explanationData?['strengthFactors'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? career.strengthFactors;
    final gaps = (_explanationData?['gapFactors'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? career.gapFactors;
    final aiExplanation = _explanationData?['aiExplanation'] ?? career.aiExplanation;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Explainable AI Box: Why this matches you
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.auto_awesome, color: AppColors.primary, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Why this matches you',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  aiExplanation ?? 'This career matches your analytical strengths and problem solving traits.',
                  style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary, height: 1.45),
                ),
                if (strengths.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  const Text('Verified Strengths:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.success)),
                  const SizedBox(height: 6),
                  ...strengths.map((s) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('✓ ', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold)),
                            Expanded(child: Text(s, style: const TextStyle(fontSize: 13, color: AppColors.textPrimary))),
                          ],
                        ),
                      )),
                ],
                if (gaps.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text('Identified Skill Gaps:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.error)),
                  const SizedBox(height: 6),
                  ...gaps.map((g) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('⚠ ', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
                            Expanded(child: Text(g, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
                          ],
                        ),
                      )),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Description
          const Text('About the Role', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          Text(career.description, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 20),

          // Key Highlights
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Salary Range', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      const SizedBox(height: 4),
                      Text(career.salaryDisplay, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: AppColors.success)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Industry Growth', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      const SizedBox(height: 4),
                      Text(career.growthRate, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Work Environment
          const Text('Work Environment', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          Text(career.workEnvironment, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
          const SizedBox(height: 20),

          // Education Requirements
          if (career.educationRequirements.isNotEmpty) ...[
            const Text('Education Benchmark', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            const SizedBox(height: 6),
            ...career.educationRequirements.map((edu) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      const Icon(Icons.school_outlined, size: 16, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Expanded(child: Text(edu, style: const TextStyle(fontSize: 13.5, color: AppColors.textSecondary))),
                    ],
                  ),
                )),
          ],
        ],
      ),
    );
  }

  Widget _buildSkillsTab(CareerModel career) {
    final List<dynamic> skillsList = _skillGapData?['skills'] ?? [];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Required Skill Profiling', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              Text(
                'Overall Gap: ${_skillGapData?['overallGap'] ?? 35}%',
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (skillsList.isNotEmpty)
            ...skillsList.map((s) => SkillProgressBar(
                  skillName: s['name'],
                  currentLevel: (s['currentLevel'] as num).toInt(),
                  requiredLevel: (s['requiredLevel'] as num).toInt(),
                  priority: s['priority'],
                ))
          else
            ...career.requiredSkills.map((s) => SkillProgressBar(
                  skillName: s.name,
                  currentLevel: 55,
                  requiredLevel: s.requiredLevel,
                  priority: 'Medium',
                )),
          const SizedBox(height: 24),
          PrimaryButton(
            text: 'Launch What-If Skill Simulator',
            icon: Icons.tune_rounded,
            onPressed: () => context.push('/simulator'),
          ),
        ],
      ),
    );
  }

  Widget _buildRoadmapTab(CareerModel career) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Phased Roadmap Preview',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 6),
          const Text(
            'Master core concepts, practice with realistic labs, and ship capstone projects.',
            style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 16),
          _buildRoadmapPhaseCard(
            phase: 'Phase 1: Foundations (0-3 Months)',
            skills: ['Core Language & Tooling', 'Basic Algorithmic Problem Solving'],
            tasksCount: 5,
          ),
          const SizedBox(height: 12),
          _buildRoadmapPhaseCard(
            phase: 'Phase 2: Applied Mastery (3-6 Months)',
            skills: ['Framework Implementation', 'Interactive Dashboards / APIs'],
            tasksCount: 4,
          ),
          const SizedBox(height: 12),
          _buildRoadmapPhaseCard(
            phase: 'Phase 3: Production Capstone (6-9 Months)',
            skills: ['Large-scale Systems & Cloud Deployment', 'Portfolio Artifacts'],
            tasksCount: 4,
          ),
        ],
      ),
    );
  }

  Widget _buildRoadmapPhaseCard({required String phase, required List<String> skills, required int tasksCount}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(phase, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: skills.map((s) => Chip(
                label: Text(s, style: const TextStyle(fontSize: 11.5, color: AppColors.primaryDark)),
                backgroundColor: AppColors.accentLight,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              )).toList(),
            ),
            const SizedBox(height: 8),
            Text('$tasksCount learning & practice tasks', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _buildJobsTab(CareerModel career) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Career Ladder & Job Progression', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          _buildJobLevelCard('Entry-Level Positions (Years 0-2)', career.entryRoles),
          const SizedBox(height: 14),
          _buildJobLevelCard('Mid-Level Specialists (Years 2-5)', career.midRoles),
          const SizedBox(height: 14),
          _buildJobLevelCard('Senior & Leadership Roles (Years 5+)', career.seniorRoles),
        ],
      ),
    );
  }

  Widget _buildJobLevelCard(String title, List<String> roles) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
          const SizedBox(height: 8),
          if (roles.isNotEmpty)
            ...roles.map((r) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      const Icon(Icons.arrow_right_rounded, color: AppColors.primary, size: 20),
                      Text(r, style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary)),
                    ],
                  ),
                ))
          else
            const Text('Roles dynamically updated with market demand.', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
