import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';

class ReassessmentScreen extends ConsumerStatefulWidget {
  const ReassessmentScreen({super.key});

  @override
  ConsumerState<ReassessmentScreen> createState() => _ReassessmentScreenState();
}

class _ReassessmentScreenState extends ConsumerState<ReassessmentScreen> {
  final List<Map<String, dynamic>> _comparisonData = [
    {'metric': 'Problem Solving', 'before': 74, 'after': 85},
    {'metric': 'Logical Thinking', 'before': 78, 'after': 88},
    {'metric': 'Digital Skills', 'before': 40, 'after': 65},
    {'metric': 'Creativity', 'before': 75, 'after': 83},
  ];

  final List<Map<String, dynamic>> _updatedMatches = [
    {'rank': 1, 'name': 'Web Developer', 'score': '94%'},
    {'rank': 2, 'name': 'UI/UX Designer', 'score': '89%'},
    {'rank': 3, 'name': 'Game Developer', 'score': '87%'},
    {'rank': 4, 'name': 'Software Developer', 'score': '84%'},
    {'rank': 5, 'name': 'Sports Technology', 'score': '78%'},
  ];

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
          'Reassessment & Career Twin',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Message (Screen 16 Reference)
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
                children: const [
                  Text(
                    'Reassessment Complete!',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Your skills have improved based on your completed lessons and challenge evaluations.',
                    style: TextStyle(fontSize: 12.5, color: AppColors.success, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Before vs After Comparison Table
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                children: [
                  Row(
                    children: const [
                      Expanded(flex: 3, child: Text('Skill Area', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textMuted))),
                      Expanded(flex: 1, child: Text('Before', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textMuted))),
                      SizedBox(width: 24),
                      Expanded(flex: 1, child: Text('After', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.success))),
                    ],
                  ),
                  const Divider(color: AppColors.cardBorder, height: 20),
                  ..._comparisonData.map((d) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Expanded(flex: 3, child: Text(d['metric'], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
                          Expanded(flex: 1, child: Text('${d['before']}%', textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_rounded, size: 14, color: AppColors.success),
                          const SizedBox(width: 8),
                          Expanded(flex: 1, child: Text('${d['after']}%', textAlign: TextAlign.center, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: AppColors.success))),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Updated Career Matches
            const Text(
              'Updated Career Matches',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 10),

            ..._updatedMatches.map((m) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  children: [
                    Text('${m['rank']}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.primary)),
                    const SizedBox(width: 14),
                    Expanded(child: Text(m['name'], style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
                    Text('${m['score']} ↑', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.success)),
                  ],
                ),
              );
            }),
            const SizedBox(height: 24),

            PrimaryButton(
              text: 'Explore Updated Results',
              onPressed: () => context.go('/explore'),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}
