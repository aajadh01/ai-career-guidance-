import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/radar_chart_view.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../shared/services/providers.dart';

class AssessmentResultScreen extends ConsumerStatefulWidget {
  const AssessmentResultScreen({super.key});

  @override
  ConsumerState<AssessmentResultScreen> createState() => _AssessmentResultScreenState();
}

class _AssessmentResultScreenState extends ConsumerState<AssessmentResultScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
    _progressAnim = Tween<double>(begin: 0.0, end: 0.85).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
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
          onPressed: () => context.go('/home'),
        ),
        title: const Text(
          'AI Analysis',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              const Text(
                'Analyzing Your Profile...',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 24),

              // Large 85% Progress Ring (Screen 6 Reference)
              AnimatedBuilder(
                animation: _progressAnim,
                builder: (context, child) {
                  final scoreInt = (_progressAnim.value * 100).toInt();
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 140,
                        height: 140,
                        child: CircularProgressIndicator(
                          value: _progressAnim.value,
                          strokeWidth: 10,
                          backgroundColor: AppColors.cardBorder,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                        ),
                      ),
                      Text(
                        '$scoreInt%',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),

              // 5 Checkmark Analysis Matrix
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  children: [
                    _buildAnalysisCheckItem('Aptitude Analysis'),
                    const Divider(color: AppColors.surfaceLight, height: 16),
                    _buildAnalysisCheckItem('Interest Analysis'),
                    const Divider(color: AppColors.surfaceLight, height: 16),
                    _buildAnalysisCheckItem('Skill Analysis'),
                    const Divider(color: AppColors.surfaceLight, height: 16),
                    _buildAnalysisCheckItem('Challenge Evaluation'),
                    const Divider(color: AppColors.surfaceLight, height: 16),
                    _buildAnalysisCheckItem('Overall Analysis'),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              const Text(
                'AI analysis complete!',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.success),
              ),
              const SizedBox(height: 28),

              // Career DNA Radar Chart (Screen 12 Reference)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Career Profile',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 12),
                    const SizedBox(
                      height: 240,
                      child: RadarChartView(
                        data: {
                          'Analytical': 85.0,
                          'Technical': 78.0,
                          'Creativity': 72.0,
                          'Communication': 63.0,
                          'Leadership': 60.0,
                          'Problem Solving': 81.0,
                          'Adaptability': 75.0,
                          'Research': 70.0,
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Strengths & Development Areas
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Strengths',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 8),
                    _buildBullet('✓ Strong analytical and logical thinking', AppColors.success),
                    _buildBullet('✓ Good problem-solving skills in challenge', AppColors.success),
                    _buildBullet('✓ High interest in technology and web apps', AppColors.success),
                    const SizedBox(height: 16),
                    const Text(
                      'Development Areas',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 8),
                    _buildBullet('⚠ Modern JavaScript Frameworks', AppColors.warning),
                    _buildBullet('⚠ Responsive UI/UX Design', AppColors.warning),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              PrimaryButton(
                text: 'View Career Matches',
                onPressed: () => context.go('/home'),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnalysisCheckItem(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const Icon(Icons.check_rounded, color: AppColors.success, size: 20),
      ],
    );
  }

  Widget _buildBullet(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(fontSize: 13, color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}
