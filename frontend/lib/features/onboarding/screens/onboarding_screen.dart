import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../shared/services/providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _currentStep = 0; // 0 = Student Profile (Screen 2), 1 = Discover Yourself (Screen 3)

  // Screen 2 Data (Student Profile)
  final _nameController = TextEditingController(text: 'Anmol');
  final _classController = TextEditingController(text: '9th Standard');
  final _schoolController = TextEditingController(text: 'ABC High School');
  final _dobController = TextEditingController(text: '02 May 2010');

  // Screen 3 Data (Discover Yourself)
  final Set<String> _selectedHobbies = {'Gaming', 'Volleyball'};
  final Set<String> _selectedInterests = {'Making Websites', 'Technology'};
  final Set<String> _selectedSubjects = {'Science', 'Computer Science'};
  final Set<String> _selectedThingsLike = {'Photography', 'Coding'};

  @override
  void dispose() {
    _nameController.dispose();
    _classController.dispose();
    _schoolController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _handleComplete() async {
    final payload = {
      'name': _nameController.text.trim(),
      'education': {
        'class': _classController.text.trim(),
        'school': _schoolController.text.trim(),
        'dob': _dobController.text.trim(),
        'college': _schoolController.text.trim(),
        'degree': _classController.text.trim(),
        'branch': 'Computer Science & Science',
        'year': '2026',
      },
      'interests': _selectedInterests.toList(),
      'hobbies': _selectedHobbies.toList(),
      'favoriteSubjects': _selectedSubjects.toList(),
      'thingsLiked': _selectedThingsLike.toList(),
      'onboardingCompleted': true,
      'skills': [
        {'name': 'Problem Solving', 'proficiency': 80, 'category': 'Aptitude'},
        {'name': 'HTML/CSS Basics', 'proficiency': 40, 'category': 'Technical'},
        {'name': 'Logical Thinking', 'proficiency': 85, 'category': 'Aptitude'},
      ],
    };

    await ref.read(authProvider.notifier).updateUserProfile(payload);
    if (mounted) {
      context.go('/assessment');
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
          onPressed: () {
            if (_currentStep > 0) {
              setState(() => _currentStep--);
            } else {
              context.pop();
            }
          },
        ),
        title: Text(
          _currentStep == 0 ? 'Student Profile' : 'Discover Yourself',
          style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: _currentStep == 0 ? _buildScreen2StudentProfile() : _buildScreen3DiscoverYourself(),
        ),
      ),
    );
  }

  // ==================== SCREEN 2: STUDENT PROFILE ====================
  Widget _buildScreen2StudentProfile() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 100% Profile Complete indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: const [
            Text('100%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: const LinearProgressIndicator(
            value: 1.0,
            backgroundColor: AppColors.cardBorder,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 2),
        const Align(
          alignment: Alignment.centerRight,
          child: Text('Profile Complete', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
        ),
        const SizedBox(height: 16),

        // Character Avatar
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.25),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Center(
            child: Icon(Icons.face_rounded, size: 56, color: Colors.white),
          ),
        ),
        const SizedBox(height: 24),

        // Inputs
        CustomTextField(
          label: 'Name',
          hintText: 'Your Full Name',
          prefixIcon: Icons.person_outline,
          controller: _nameController,
        ),
        const SizedBox(height: 14),

        CustomTextField(
          label: 'Class / Grade',
          hintText: 'e.g. 9th Standard, B.Tech 1st Year',
          prefixIcon: Icons.school_outlined,
          controller: _classController,
        ),
        const SizedBox(height: 14),

        CustomTextField(
          label: 'School / Institution',
          hintText: 'e.g. ABC High School',
          prefixIcon: Icons.account_balance_outlined,
          controller: _schoolController,
        ),
        const SizedBox(height: 14),

        CustomTextField(
          label: 'Date of Birth',
          hintText: 'DD Month YYYY',
          prefixIcon: Icons.calendar_today_outlined,
          controller: _dobController,
        ),
        const SizedBox(height: 32),

        PrimaryButton(
          text: 'Next',
          onPressed: () => setState(() => _currentStep = 1),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  // ==================== SCREEN 3: DISCOVER YOURSELF ====================
  Widget _buildScreen3DiscoverYourself() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tell us about yourself',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        const Text(
          'Select your favorite subjects, hobbies and interests to help AI match your natural passions.',
          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 20),

        // Card 1: Hobbies
        _buildDiscoveryCard(
          title: 'Hobbies',
          icon: Icons.sports_esports_outlined,
          iconColor: const Color(0xFF10B981),
          bgColor: const Color(0xFFECFDF5),
          options: ['Gaming', 'Volleyball', 'Cricket', 'Drawing', 'Music', 'Chess'],
          selectedItems: _selectedHobbies,
        ),
        const SizedBox(height: 14),

        // Card 2: Interested In
        _buildDiscoveryCard(
          title: 'Interested In',
          icon: Icons.language_outlined,
          iconColor: const Color(0xFF3B82F6),
          bgColor: const Color(0xFFEFF6FF),
          options: ['Making Websites', 'Robotics & AI', 'Mobile Apps', 'Cyber Security', 'Game Design'],
          selectedItems: _selectedInterests,
        ),
        const SizedBox(height: 14),

        // Card 3: Favorite Subject
        _buildDiscoveryCard(
          title: 'Favorite Subject',
          icon: Icons.menu_book_outlined,
          iconColor: const Color(0xFF059669),
          bgColor: const Color(0xFFECFDF5),
          options: ['Science', 'Mathematics', 'Computer Science', 'Physics', 'Economics'],
          selectedItems: _selectedSubjects,
        ),
        const SizedBox(height: 14),

        // Card 4: Things You Like
        _buildDiscoveryCard(
          title: 'Things You Like',
          icon: Icons.favorite_outline,
          iconColor: const Color(0xFFEC4899),
          bgColor: const Color(0xFFFDF2F8),
          options: ['Photography', 'Coding', 'Leading Teams', 'Problem Solving', 'Creativity'],
          selectedItems: _selectedThingsLike,
        ),
        const SizedBox(height: 28),

        // Student Character Banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.accentLight,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.psychology, color: AppColors.primary, size: 28),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Text(
                  'Great job! Next, we will measure your aptitude and problem-solving abilities.',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.primaryDark),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        PrimaryButton(
          text: 'Next',
          onPressed: _handleComplete,
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildDiscoveryCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required List<String> options,
    required Set<String> selectedItems,
  }) {
    return Container(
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
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, size: 20, color: iconColor),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: options.map((opt) {
              final isSelected = selectedItems.contains(opt);
              return FilterChip(
                label: Text(opt),
                selected: isSelected,
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surfaceLight,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder),
                ),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      selectedItems.add(opt);
                    } else {
                      selectedItems.remove(opt);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
