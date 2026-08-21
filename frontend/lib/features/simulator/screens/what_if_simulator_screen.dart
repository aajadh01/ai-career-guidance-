import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../shared/services/providers.dart';

class WhatIfSimulatorScreen extends ConsumerStatefulWidget {
  const WhatIfSimulatorScreen({super.key});

  @override
  ConsumerState<WhatIfSimulatorScreen> createState() => _WhatIfSimulatorScreenState();
}

class _WhatIfSimulatorScreenState extends ConsumerState<WhatIfSimulatorScreen> {
  final Map<String, int> _simulatedSkills = {
    'Python': 85,
    'Statistics & Probability': 80,
    'Machine Learning': 75,
    'SQL': 80,
    'Data Visualization': 75,
    'Deep Learning': 70,
  };

  List<Map<String, dynamic>> _results = [];
  bool _isCalculating = false;

  @override
  void initState() {
    super.initState();
    _recalculateSimulation();
  }

  Future<void> _recalculateSimulation() async {
    setState(() => _isCalculating = true);
    try {
      final modifiedPayload = _simulatedSkills.entries
          .map((e) => {'name': e.key, 'newLevel': e.value})
          .toList();

      final res = await ref.read(apiServiceProvider).simulateWhatIf(modifiedPayload);
      if (mounted) {
        setState(() {
          _results = res;
          _isCalculating = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isCalculating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'What-If Career Simulator',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Intro Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Simulate Your Skill Growth 🔮',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Adjust hypothetical skill levels below to see real-time recalculations on all 15+ career match scores.',
                    style: TextStyle(fontSize: 13, color: Colors.white70, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Skill Sliders
            const Text(
              'Hypothetical Skill Adjustments',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),

            ..._simulatedSkills.keys.map((skill) {
              final val = _simulatedSkills[skill]!;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(skill, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.accentLight,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '$val%',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: val.toDouble(),
                        min: 0,
                        max: 100,
                        divisions: 20,
                        activeColor: AppColors.primary,
                        inactiveColor: AppColors.accentLight,
                        onChanged: (newVal) {
                          setState(() => _simulatedSkills[skill] = newVal.round());
                        },
                        onChangeEnd: (_) => _recalculateSimulation(),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),

            PrimaryButton(
              text: 'Recalculate Career Impact',
              icon: Icons.refresh_rounded,
              isLoading: _isCalculating,
              onPressed: _recalculateSimulation,
            ),
            const SizedBox(height: 28),

            // Recalculated Career Impacts
            const Text(
              'Projected Career Match Impact',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),

            if (_isCalculating)
              const LoadingIndicator(message: 'Running deterministic matching matrix...')
            else if (_results.isEmpty)
              const Center(child: Text('Adjust skills above to simulate impacts.'))
            else
              ..._results.take(6).map((item) {
                final int before = item['beforeScore'] ?? 60;
                final int after = item['afterScore'] ?? 75;
                final int delta = item['delta'] ?? 0;
                final bool isPositive = delta >= 0;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['careerName'] ?? 'Career',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item['category'] ?? 'Technology',
                                style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        // Score Progression
                        Row(
                          children: [
                            Text(
                              '$before%',
                              style: const TextStyle(fontSize: 14, color: AppColors.textMuted, decoration: TextDecoration.lineThrough),
                            ),
                            const Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.textMuted),
                            Text(
                              '$after%',
                              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: isPositive ? AppColors.successLight : AppColors.errorLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${isPositive ? '+' : ''}$delta%',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isPositive ? AppColors.success : AppColors.error,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
