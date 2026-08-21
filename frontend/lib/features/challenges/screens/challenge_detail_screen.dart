import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/models/challenge_model.dart';
import '../../../shared/services/providers.dart';

class ChallengeDetailScreen extends ConsumerStatefulWidget {
  final String challengeId;
  final ChallengeModel? challenge;

  const ChallengeDetailScreen({
    super.key,
    required this.challengeId,
    this.challenge,
  });

  @override
  ConsumerState<ChallengeDetailScreen> createState() => _ChallengeDetailScreenState();
}

class _ChallengeDetailScreenState extends ConsumerState<ChallengeDetailScreen> {
  final _submissionController = TextEditingController();
  final Map<int, TextEditingController> _answerControllers = {};
  bool _isSubmitting = false;
  ChallengeModel? _currentChallenge;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.challenge != null) {
      _currentChallenge = widget.challenge;
      _initControllers();
    } else {
      _fetchChallenge();
    }
  }

  void _initControllers() {
    if (_currentChallenge != null) {
      _submissionController.text = _currentChallenge!.starterCode;
      for (int i = 0; i < _currentChallenge!.promptQuestions.length; i++) {
        _answerControllers[i] = TextEditingController();
      }
    }
  }

  Future<void> _fetchChallenge() async {
    setState(() => _isLoading = true);
    try {
      final ch = await ref.read(apiServiceProvider).getChallengeDetail(widget.challengeId);
      if (mounted) {
        setState(() {
          _currentChallenge = ch;
          _isLoading = false;
        });
        _initControllers();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _submissionController.dispose();
    for (final c in _answerControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submitChallenge() async {
    if (_currentChallenge == null) return;
    setState(() => _isSubmitting = true);

    try {
      final structuredAnswers = <Map<String, String>>[];
      for (int i = 0; i < _currentChallenge!.promptQuestions.length; i++) {
        structuredAnswers.add({
          'question': _currentChallenge!.promptQuestions[i],
          'answer': _answerControllers[i]?.text.trim() ?? '',
        });
      }

      final result = await ref.read(apiServiceProvider).submitChallenge(
            _currentChallenge!.id,
            _submissionController.text.trim(),
            structuredAnswers,
          );

      ref.invalidate(progressStatsProvider);

      if (mounted) {
        setState(() => _isSubmitting = false);
        _showEvaluationReportDialog(result);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to submit challenge: $e')),
        );
      }
    }
  }

  void _showEvaluationReportDialog(ChallengeSubmissionResult result) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.cardBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: AppColors.successLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.verified, color: AppColors.success, size: 24),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'AI Performance Report',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Scores Summary Grid
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.accentLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Text('Performance Score', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          const SizedBox(height: 4),
                          Text('${result.score}%', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.successLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Text('Career Confidence', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          const SizedBox(height: 4),
                          Text('${result.careerConfidence}%', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.success)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Breakdown
              const Text('Rubric Breakdown', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 8),
              ...result.scoresBreakdown.entries.map((e) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(e.key, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                        Text('${e.value}%', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      ],
                    ),
                  )),
              const SizedBox(height: 16),

              // AI Feedback
              const Text('AI Evaluator Feedback', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
                ),
                child: Text(
                  result.aiFeedback.isNotEmpty
                      ? result.aiFeedback
                      : 'You demonstrate strong reasoning and structured problem solving. Keep building depth in production edge cases.',
                  style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary, height: 1.45),
                ),
              ),
              const SizedBox(height: 24),

              PrimaryButton(
                text: 'Done & Return to Challenges',
                onPressed: () {
                  Navigator.pop(ctx);
                  context.pop();
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: LoadingIndicator(message: 'Loading challenge context...'),
      );
    }

    if (_error != null || _currentChallenge == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: ErrorStateView(
          message: _error ?? 'Challenge not found',
          onRetry: _fetchChallenge,
        ),
      );
    }

    final ch = _currentChallenge!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          ch.careerName,
          style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title & Difficulty
            Text(
              ch.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.accentLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    ch.difficulty,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.timer_outlined, size: 14, color: AppColors.textMuted),
                const SizedBox(width: 4),
                Text('${ch.estimatedMinutes} mins', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
            const SizedBox(height: 18),

            // Scenario Context Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.description_outlined, color: AppColors.primary, size: 18),
                      SizedBox(width: 8),
                      Text('Scenario & Mission', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ch.scenario,
                    style: const TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Submission Solution Box
            const Text(
              'Your Solution & Approach',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _submissionController,
              maxLines: 8,
              style: TextStyle(
                fontFamily: ch.type == 'code' ? 'monospace' : null,
                fontSize: 13.5,
              ),
              decoration: InputDecoration(
                hintText: ch.type == 'code'
                    ? '// Write your atomic solution code here...'
                    : 'Explain your reasoning, diagnostic root-cause, and action steps...',
              ),
            ),
            const SizedBox(height: 20),

            // Prompt Questions Answers
            if (ch.promptQuestions.isNotEmpty) ...[
              const Text(
                'Key Scenario Questions',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 12),
              ...ch.promptQuestions.asMap().entries.map((entry) {
                final idx = entry.key;
                final q = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${idx + 1}. $q',
                        style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _answerControllers[idx],
                        maxLines: 2,
                        decoration: const InputDecoration(
                          hintText: 'Your answer...',
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
            const SizedBox(height: 20),

            PrimaryButton(
              text: 'Submit for AI Evaluation',
              icon: Icons.send_rounded,
              isLoading: _isSubmitting,
              onPressed: _submitChallenge,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
