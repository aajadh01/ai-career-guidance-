import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/radar_chart_view.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../shared/services/providers.dart';

class ReassessmentScreen extends ConsumerStatefulWidget {
  const ReassessmentScreen({super.key});

  @override
  ConsumerState<ReassessmentScreen> createState() => _ReassessmentScreenState();
}

class _ReassessmentScreenState extends ConsumerState<ReassessmentScreen> {
  bool _isReassessing = false;
  Map<String, dynamic>? _reassessmentResult;

  Future<void> _runReassessment() async {
    setState(() {
      _isReassessing = true;
    });

    try {
      // Simulate/Trigger reassessment answers
      final answers = [
        {'questionId': 'q1', 'selectedOptionIndex': 0, 'scoreValue': 5},
        {'questionId': 'q2', 'selectedOptionIndex': 0, 'scoreValue': 5},
        {'questionId': 'q3', 'selectedOptionIndex': 0, 'scoreValue': 5},
        {'questionId': 'q4', 'selectedOptionIndex': 0, 'scoreValue': 4},
        {'questionId': 'q5', 'selectedOptionIndex': 0, 'scoreValue': 5},
      ];

      final res = await ref.read(apiServiceProvider).performReassessment(answers);
      ref.invalidate(careerMatchesProvider);
      ref.invalidate(assessmentResultProvider);
      ref.invalidate(progressStatsProvider);

      if (mounted) {
        setState(() {
          _reassessmentResult = res;
          _isReassessing = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isReassessing = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Reassessment error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Career Twin Reassessment',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Intro Card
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Continuous Growth Engine 📈',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Track how your cognitive competencies and technical mastery have evolved. Compare your previous Career Twin against your current profile.',
                    style: TextStyle(fontSize: 13, color: Colors.white70, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            if (_isReassessing)
              const LoadingIndicator(message: 'Analyzing competency evolution and recalculating matches...')
            else if (_reassessmentResult != null)
              _buildComparisonView()
            else ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ready to benchmark your growth?',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Reassessment takes into account your completed roadmap milestones, practical challenges, and current self-efficacy ratings.',
                        style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.4),
                      ),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        text: 'Start Reassessment',
                        icon: Icons.play_arrow_rounded,
                        onPressed: _runReassessment,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildComparisonView() {
    final comparison = _reassessmentResult!['comparison'] as Map<String, dynamic>? ?? {};
    final aiAnalysis = _reassessmentResult!['aiGrowthAnalysis'] ?? 'You have demonstrated significant growth in technical execution and analytical reasoning!';

    // Format current and previous DNA for dual radar chart
    final Map<String, double> currentDNA = {};
    final Map<String, double> previousDNA = {};

    comparison.forEach((k, v) {
      final capK = k.substring(0, 1).toUpperCase() + k.substring(1);
      currentDNA[capK] = (v['current'] as num).toDouble();
      previousDNA[capK] = (v['previous'] as num).toDouble();
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Career DNA Evolution (Previous vs Current)',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Container(width: 12, height: 12, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(3))),
            const SizedBox(width: 6),
            const Text('Current Twin', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
            const SizedBox(width: 16),
            Container(width: 12, height: 12, decoration: BoxDecoration(color: AppColors.warning, borderRadius: BorderRadius.circular(3))),
            const SizedBox(width: 6),
            const Text('Previous Twin', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.warning)),
          ],
        ),
        const SizedBox(height: 12),

        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
            child: RadarChartView(
              data: currentDNA,
              comparisonData: previousDNA,
              size: 290,
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Dimension Shift Cards
        const Text('Competency Dimension Deltas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 10),

        ...comparison.entries.map((entry) {
          final dim = entry.key.substring(0, 1).toUpperCase() + entry.key.substring(1);
          final prev = entry.value['previous'];
          final curr = entry.value['current'];
          final delta = entry.value['delta'];
          final isPos = delta >= 0;

          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(dim, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  Row(
                    children: [
                      Text('$prev', style: const TextStyle(fontSize: 13, color: AppColors.textMuted)),
                      const Icon(Icons.arrow_forward_rounded, size: 14, color: AppColors.textMuted),
                      Text('$curr', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: isPos ? AppColors.successLight : AppColors.errorLight,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${isPos ? '+' : ''}$delta',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: isPos ? AppColors.success : AppColors.error),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 18),

        // AI Growth Analysis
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
                  Text('AI Growth Trajectory Analysis', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                ],
              ),
              const SizedBox(height: 8),
              Text(aiAnalysis, style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary, height: 1.45)),
            ],
          ),
        ),
        const SizedBox(height: 24),

        PrimaryButton(
          text: 'Explore Updated Career Matches',
          icon: Icons.auto_graph_rounded,
          onPressed: () => context.go('/home'),
        ),
      ],
    );
  }
}
