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
}
