import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/secondary_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/models/question_model.dart';
import '../../../shared/services/providers.dart';

class AssessmentScreen extends ConsumerStatefulWidget {
  const AssessmentScreen({super.key});

  @override
  ConsumerState<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends ConsumerState<AssessmentScreen> {
  int _currentIndex = 0;
  final Map<int, int> _selectedAnswers = {}; // question index -> option index
  bool _isSubmitting = false;
  List<QuestionModel> _questions = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchQuestions();
  }

  Future<void> _fetchQuestions() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final questions = await ref.read(apiServiceProvider).getQuestions();
      setState(() {
        _questions = questions;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _submitAssessment() async {
    setState(() => _isSubmitting = true);
    try {
      final List<Map<String, dynamic>> answersPayload = [];
      for (int i = 0; i < _questions.length; i++) {
        final q = _questions[i];
        final selectedOptIndex = _selectedAnswers[i] ?? 0;
        final opt = q.options.isNotEmpty ? q.options[selectedOptIndex] : null;

        answersPayload.add({
          'questionId': q.id,
          'selectedOptionIndex': selectedOptIndex,
          'scoreValue': opt?.scoreValue ?? 3,
          'category': q.category,
        });
      }

      final result = await ref.read(apiServiceProvider).submitAssessment(answersPayload);
      await ref.read(tokenStorageProvider).setAssessmentCompleted(true);
      await ref.read(authProvider.notifier).checkAuthStatus();

      if (mounted) {
        setState(() => _isSubmitting = false);
        context.go('/assessment/result', extra: result);
      }
    } catch (e) {
      setState(() {
        _isSubmitting = false;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to submit assessment: $e')),
        );
      });
    }
  }

  String _formatCategory(String cat) {
    switch (cat.toLowerCase()) {
      case 'aptitude':
        return '🧠 Cognitive Aptitude';
      case 'interests':
        return '🎯 Domain Interests';
      case 'skills':
        return '⚡ Practical Skills';
      case 'workpreferences':
        return '🤝 Work Style & Preferences';
      default:
        return '📊 Self-Discovery';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: LoadingIndicator(message: 'Loading your personalized assessment...'),
      );
    }

    if (_error != null || _questions.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: ErrorStateView(
          message: _error ?? 'No assessment questions available.',
          onRetry: _fetchQuestions,
        ),
      );
    }

    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;
    final int selectedOption = _selectedAnswers[_currentIndex] ?? -1;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: _currentIndex > 0
              ? () => setState(() => _currentIndex--)
              : () => context.pop(),
        ),
        title: Text(
          'Question ${_currentIndex + 1} of ${_questions.length}',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: AppColors.accentLight,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 6,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Tag
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _formatCategory(question.category),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Question Prompt
              Text(
                question.text,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
              // Options List
              Expanded(
                child: ListView.separated(
                  itemCount: question.options.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, optIdx) {
                    final option = question.options[optIdx];
                    final isSelected = selectedOption == optIdx;

                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedAnswers[_currentIndex] = optIdx;
                        });
                      },
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.accentLight : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected ? AppColors.primary : AppColors.cardBorder,
                            width: isSelected ? 2.0 : 1.2,
                          ),
                          boxShadow: [
                            if (isSelected)
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.12),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected ? AppColors.primary : Colors.transparent,
                                border: Border.all(
                                  color: isSelected ? AppColors.primary : AppColors.cardBorder,
                                  width: 2,
                                ),
                              ),
                              child: isSelected
                                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                                  : null,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                option.text,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                  color: isSelected ? AppColors.primaryDark : AppColors.textPrimary,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              // Navigation Buttons
              Row(
                children: [
                  if (_currentIndex > 0) ...[
                    Expanded(
                      flex: 1,
                      child: SecondaryButton(
                        text: 'Previous',
                        onPressed: () => setState(() => _currentIndex--),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(
                      text: _currentIndex == _questions.length - 1 ? 'Analyze My Career DNA' : 'Next Question',
                      isLoading: _isSubmitting,
                      onPressed: selectedOption == -1
                          ? null
                          : () {
                              if (_currentIndex < _questions.length - 1) {
                                setState(() => _currentIndex++);
                              } else {
                                _submitAssessment();
                              }
                            },
                    ),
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
