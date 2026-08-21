import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/match_score_badge.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/models/career_model.dart';
import '../../../shared/services/providers.dart';

class CareerComparisonScreen extends ConsumerStatefulWidget {
  const CareerComparisonScreen({super.key});

  @override
  ConsumerState<CareerComparisonScreen> createState() => _CareerComparisonScreenState();
}

class _CareerComparisonScreenState extends ConsumerState<CareerComparisonScreen> {
  String? _selectedCareerId1;
  String? _selectedCareerId2;

  @override
  Widget build(BuildContext context) {
    final careersAsync = ref.watch(careersProvider);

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
          'Career Comparison',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
      ),
      body: careersAsync.when(
        data: (careers) {
          if (careers.isEmpty) {
            return const Center(child: Text('No careers available for comparison.'));
          }

          _selectedCareerId1 ??= careers[0].id;
          _selectedCareerId2 ??= careers.length > 1 ? careers[1].id : careers[0].id;

          final career1 = careers.firstWhere((c) => c.id == _selectedCareerId1, orElse: () => careers[0]);
          final career2 = careers.firstWhere((c) => c.id == _selectedCareerId2, orElse: () => careers.length > 1 ? careers[1] : careers[0]);

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Dropdowns
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _buildCareerDropdown(
                              label: 'Career 1',
                              selectedId: _selectedCareerId1!,
                              careers: careers,
                              onChanged: (val) => setState(() => _selectedCareerId1 = val),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text('vs', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
                          ),
                          Expanded(
                            child: _buildCareerDropdown(
                              label: 'Career 2',
                              selectedId: _selectedCareerId2!,
                              careers: careers,
                              onChanged: (val) => setState(() => _selectedCareerId2 = val),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Side by Side Match Score Card
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(career1, isLeft: true),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSummaryCard(career2, isLeft: false),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Dimension Comparison Matrix
                const Text(
                  'Competency & Focus Comparison',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 12),
                _buildComparisonTable(career1, career2),
                const SizedBox(height: 24),

                // Skills Comparison
                const Text(
                  'Top Required Skills',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildSkillsColumn(career1),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSkillsColumn(career2),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Work Style & Growth
                const Text(
                  'Work Environment & Growth',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 12),
                _buildEnvironmentComparison(career1, career2),
                const SizedBox(height: 28),
              ],
            ),
          );
        },
        loading: () => const LoadingIndicator(message: 'Loading career comparison matrix...'),
        error: (err, _) => ErrorStateView(
          message: 'Error loading careers: $err',
          onRetry: () => ref.invalidate(careersProvider),
        ),
      ),
    );
  }

  Widget _buildCareerDropdown({
    required String label,
    required String selectedId,
    required List<CareerModel> careers,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textMuted)),
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          initialValue: selectedId,
          isExpanded: true,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          items: careers.map((c) => DropdownMenuItem(
            value: c.id,
            child: Text(c.name, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
          )).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildSummaryCard(CareerModel career, {required bool isLeft}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isLeft ? AppColors.primary.withValues(alpha: 0.3) : AppColors.primaryDark.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(career.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text(career.category, style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
          const SizedBox(height: 12),
          MatchScoreBadge(score: career.matchScore),
          const SizedBox(height: 8),
          Text(career.salaryDisplay, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.success)),
        ],
      ),
    );
  }

  Widget _buildComparisonTable(CareerModel c1, CareerModel c2) {
    final rows = [
      {'metric': 'Salary Level', 'v1': 'High', 'v2': 'High'},
      {'metric': 'Math & Statistics', 'v1': c1.category.contains('Data') ? 'Very High' : 'Medium', 'v2': c2.category.contains('Data') ? 'Very High' : 'Medium'},
      {'metric': 'Programming Rigor', 'v1': c1.category.contains('Tech') ? 'Very High' : 'High', 'v2': c2.category.contains('Tech') ? 'Very High' : 'High'},
      {'metric': 'Design & Creativity', 'v1': c1.category.contains('Design') ? 'Very High' : 'Medium', 'v2': c2.category.contains('Design') ? 'Very High' : 'Medium'},
      {'metric': 'Industry Growth', 'v1': c1.growthRate, 'v2': c2.growthRate},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: rows.map((r) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.cardBorder, width: 0.8)),
            ),
            child: Row(
              children: [
                Expanded(flex: 3, child: Text(r['metric']!, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary))),
                Expanded(flex: 2, child: Text(r['v1']!, style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
                Expanded(flex: 2, child: Text(r['v2']!, style: const TextStyle(fontSize: 12, color: AppColors.primaryDark, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSkillsColumn(CareerModel career) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...career.requiredSkills.take(4).map((s) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline, size: 14, color: AppColors.primary),
                const SizedBox(width: 6),
                Expanded(child: Text(s.name, style: const TextStyle(fontSize: 12, color: AppColors.textPrimary), maxLines: 1, overflow: TextOverflow.ellipsis)),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildEnvironmentComparison(CareerModel c1, CareerModel c2) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ${c1.name}: ${c1.workEnvironment}', style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.4)),
          const SizedBox(height: 10),
          Text('• ${c2.name}: ${c2.workEnvironment}', style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.4)),
        ],
      ),
    );
  }
}
