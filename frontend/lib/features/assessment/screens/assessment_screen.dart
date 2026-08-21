import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../shared/services/providers.dart';

class AssessmentScreen extends ConsumerStatefulWidget {
  const AssessmentScreen({super.key});

  @override
  ConsumerState<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends ConsumerState<AssessmentScreen> {
  int _currentIndex = 0;
  final Map<String, int> _answers = {};
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    final questionsAsync = ref.watch(questionsProvider);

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
          'AI Assessment',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: questionsAsync.when(
        data: (questions) {
          if (questions.isEmpty) {
            return const EmptyStateView(
              title: 'No Questions Found',
              message: 'Could not load assessment questions at this time.',
            );
          }

          final currentQ = questions[_currentIndex];
          final progress = (_currentIndex + 1) / questions.length;
          final currentScore = _answers[currentQ.id];

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Assessment Progress Card (Screen 4 Reference)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Assessment Progress',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                          ),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: AppColors.surfaceLight,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                          minHeight: 8,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Test Modules Status Chips
                      _buildModuleRow('Aptitude Test', 'Logical, Numerical, Spatial, Analytical', _currentIndex >= 15 ? 'Completed' : 'In Progress', _currentIndex >= 15),
                      const SizedBox(height: 8),
                      _buildModuleRow('Interest Test', 'Discover your natural passions', _currentIndex >= 30 ? 'Completed' : (_currentIndex >= 15 ? 'In Progress' : 'Pending'), _currentIndex >= 30),
                      const SizedBox(height: 8),
                      _buildModuleRow('Skill Test', 'Evaluate your current skills', _currentIndex >= 45 ? 'Completed' : (_currentIndex >= 30 ? 'In Progress' : 'Pending'), _currentIndex >= 45),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Question Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.cardBorder),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.accentLight,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              currentQ.category.toUpperCase(),
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                          ),
                          Text(
                            'Question ${_currentIndex + 1} / ${questions.length}',
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textMuted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      Text(
                        currentQ.text,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // 5 Options
                      ...List.generate(currentQ.options.length, (optIdx) {
                        final option = currentQ.options[optIdx];
                        final isSelected = currentScore == option.scoreValue;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.accentLight : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.cardBorder,
                              width: isSelected ? 1.8 : 1.0,
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () {
                              setState(() {
                                _answers[currentQ.id] = option.scoreValue;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  Icon(
                                    isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                                    color: isSelected ? AppColors.primary : AppColors.textMuted,
                                    size: 22,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      option.text,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                        color: isSelected ? AppColors.primaryDark : AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Action Buttons
                Row(
                  children: [
                    if (_currentIndex > 0) ...[
                      Expanded(
                        flex: 1,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: const BorderSide(color: AppColors.cardBorder),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () => setState(() => _currentIndex--),
                          child: const Text('Previous', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      flex: 2,
                      child: PrimaryButton(
                        text: _currentIndex == questions.length - 1 ? 'Finish Assessment' : 'Next Question',
                        isLoading: _isSubmitting,
                        onPressed: currentScore == null
                            ? null
                            : () async {
                                if (_currentIndex < questions.length - 1) {
                                  setState(() => _currentIndex++);
                                } else {
                                  // Submit assessment
                                  setState(() => _isSubmitting = true);
                                  final answersPayload = _answers.entries.map((e) => {
                                    'questionId': e.key,
                                    'score': e.value,
                                  }).toList();

                                  final result = await ref.read(assessmentResultProvider.notifier).submitAssessment(answersPayload);
                                  setState(() => _isSubmitting = false);

                                  if (mounted) {
                                    // Navigate to Challenge (Screen 5)
                                    context.go('/challenges');
                                  }
                                }
                              },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
        loading: () => const LoadingIndicator(message: 'Loading assessment questions...'),
        error: (err, _) => ErrorStateView(
          message: 'Error loading assessment: $err',
          onRetry: () => ref.invalidate(questionsProvider),
        ),
      ),
    );
  }

  Widget _buildModuleRow(String title, String subtitle, String status, bool isDone) {
    return Row(
      children: [
        Icon(
          isDone ? Icons.check_circle : (status == 'In Progress' ? Icons.timelapse : Icons.radio_button_unchecked),
          size: 18,
          color: isDone ? AppColors.success : (status == 'In Progress' ? AppColors.warning : AppColors.textMuted),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
            ],
          ),
        ),
        Text(
          status,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: isDone ? AppColors.success : (status == 'In Progress' ? AppColors.warning : AppColors.textMuted),
          ),
        ),
      ],
    );
  }
}
