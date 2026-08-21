import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/career_card.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_state_view.dart';
import '../../../shared/services/providers.dart';

class ExploreCareersScreen extends ConsumerStatefulWidget {
  const ExploreCareersScreen({super.key});

  @override
  ConsumerState<ExploreCareersScreen> createState() => _ExploreCareersScreenState();
}

class _ExploreCareersScreenState extends ConsumerState<ExploreCareersScreen> {
  final _searchController = TextEditingController();

  final List<String> _categories = const [
    'All',
    'Technology',
    'Data & AI',
    'Design',
    'Management',
    'Finance',
    'Science & Research',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCategory = ref.watch(careerCategoryFilterProvider);
    final careersAsync = ref.watch(careersProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Explore Career Paths',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.compare_arrows_rounded, color: AppColors.primary),
            tooltip: 'Compare Careers',
            onPressed: () => context.push('/compare'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Tools Bar (Reference Footer Inspiration)
            SizedBox(
              height: 72,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildQuickToolItem(Icons.search_rounded, 'Explorer', () {}),
                  _buildQuickToolItem(Icons.balance_rounded, 'Comparisons', () => context.push('/compare')),
                  _buildQuickToolItem(Icons.help_outline_rounded, 'Why Career?', () => context.push('/careers/web-dev-001')),
                  _buildQuickToolItem(Icons.checklist_rounded, 'Required Skills', () => context.push('/careers/web-dev-001')),
                  _buildQuickToolItem(Icons.school_rounded, 'Education', () => context.push('/careers/web-dev-001')),
                  _buildQuickToolItem(Icons.bar_chart_rounded, 'Skill Gap', () => context.push('/careers/web-dev-001')),
                  _buildQuickToolItem(Icons.timeline_rounded, 'Roadmap', () => context.go('/roadmap')),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Search Bar
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search careers, skills, or roles...',
                prefixIcon: const Icon(Icons.search, color: AppColors.primaryLight),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(careerSearchQueryProvider.notifier).state = '';
                        },
                      )
                    : null,
              ),
              onChanged: (val) {
                ref.read(careerSearchQueryProvider.notifier).state = val.trim();
              },
            ),
            const SizedBox(height: 14),

            // Category Filter Pills
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected = selectedCategory == cat;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder),
                    ),
                    onSelected: (_) {
                      ref.read(careerCategoryFilterProvider.notifier).state = cat;
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Career List
            Expanded(
              child: careersAsync.when(
                data: (careers) {
                  if (careers.isEmpty) {
                    return const Center(child: Text('No careers match your search criteria.'));
                  }
                  return ListView.builder(
                    itemCount: careers.length,
                    itemBuilder: (context, index) {
                      final career = careers[index];
                      return CareerCard(
                        title: career.name,
                        category: career.category,
                        matchScore: career.matchScore,
                        salary: career.salaryDisplay,
                        growthRate: career.growthRate,
                        description: career.description,
                        onTap: () => context.push('/careers/${career.id}'),
                      );
                    },
                  );
                },
                loading: () => const LoadingIndicator(message: 'Loading career paths...'),
                error: (err, _) => ErrorStateView(
                  message: 'Error loading careers: $err',
                  onRetry: () => ref.invalidate(careersProvider),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickToolItem(IconData icon, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          width: 82,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: AppColors.primary),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
