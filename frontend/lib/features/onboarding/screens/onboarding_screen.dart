import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/secondary_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../shared/services/providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _currentStep = 0;
  bool _isSaving = false;

  // Step 1: Personal
  final _nameController = TextEditingController(text: 'Sandhya');
  String _selectedAgeRange = '18-22';
  String _selectedEducationLevel = 'Undergraduate';

  // Step 2: Academic
  final _collegeController = TextEditingController(text: 'National Institute of Technology');
  final _degreeController = TextEditingController(text: 'B.Tech / B.E.');
  final _branchController = TextEditingController(text: 'Computer Science & Engineering');
  String _selectedYear = '3rd Year';

  // Step 3: Interests
  final List<String> _availableInterests = [
    'Technology', 'Design', 'Data', 'Artificial Intelligence',
    'Business', 'Finance', 'Research', 'Cybersecurity',
    'Cloud Computing', 'Product Management', 'Mobile Apps', 'Robotics'
  ];
  final Set<String> _selectedInterests = {'Technology', 'Data', 'Artificial Intelligence'};

  // Step 4: Career Goals
  final List<String> _availableGoals = [
    'High Salary', 'Job Security', 'Creativity & Innovation',
    'Entrepreneurship', 'Research & Academia', 'Social Impact',
    'Remote Work', 'Team Leadership'
  ];
  final Set<String> _selectedGoals = {'High Salary', 'Creativity & Innovation', 'Remote Work'};

  // Step 5: Existing Skills
  final Map<String, int> _userSkills = {
    'Python': 75,
    'SQL': 70,
    'Data Structures & Algorithms': 65,
    'Machine Learning': 50,
    'React / Next.js / Flutter': 60,
    'Figma & Prototyping': 45,
  };

  // Step 6: Learning Preferences
  final List<String> _availablePreferences = [
    'Hands-on Projects', 'Video Tutorials', 'Interactive Practice',
    'In-Depth Reading & Books', '1-on-1 AI Mentorship', 'Coding Quizzes'
  ];
  final Set<String> _selectedPreferences = {'Hands-on Projects', 'Interactive Practice', '1-on-1 AI Mentorship'};

  @override
  void dispose() {
    _nameController.dispose();
    _collegeController.dispose();
    _degreeController.dispose();
    _branchController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    setState(() => _isSaving = true);
    final skillsList = _userSkills.entries.map((e) => {
      'name': e.key,
      'proficiency': e.value,
      'category': 'Technical',
    }).toList();

    final data = {
      'name': _nameController.text.trim(),
      'education': {
        'ageRange': _selectedAgeRange,
        'level': _selectedEducationLevel,
        'college': _collegeController.text.trim(),
        'degree': _degreeController.text.trim(),
        'branch': _branchController.text.trim(),
        'year': _selectedYear,
      },
      'interests': _selectedInterests.toList(),
      'goals': _selectedGoals.toList(),
      'skills': skillsList,
      'learningPreferences': _selectedPreferences.toList(),
      'onboardingCompleted': true,
    };

    await ref.read(authProvider.notifier).updateUserProfile(data);
    await ref.read(tokenStorageProvider).setOnboardingCompleted(true);

    if (mounted) {
      setState(() => _isSaving = false);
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
        title: Text(
          'Step ${_currentStep + 1} of 6',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (_currentStep + 1) / 6,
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
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: _buildStepContent(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  if (_currentStep > 0) ...[
                    Expanded(
                      flex: 1,
                      child: SecondaryButton(
                        text: 'Back',
                        onPressed: () => setState(() => _currentStep--),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(
                      text: _currentStep == 5 ? 'Finish & Start Assessment' : 'Continue',
                      isLoading: _isSaving,
                      onPressed: () {
                        if (_currentStep < 5) {
                          setState(() => _currentStep++);
                        } else {
                          _completeOnboarding();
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

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildStep1Personal();
      case 1:
        return _buildStep2Academic();
      case 2:
        return _buildStep3Interests();
      case 3:
        return _buildStep4Goals();
      case 4:
        return _buildStep5Skills();
      case 5:
        return _buildStep6Preferences();
      default:
        return const SizedBox();
    }
  }

  Widget _buildStep1Personal() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Personal Background',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        const Text(
          'Tell us a little bit about yourself to personalize recommendations.',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        CustomTextField(
          controller: _nameController,
          label: 'What should we call you?',
          hint: 'Your Full Name',
          prefixIcon: Icons.person_outline,
        ),
        const SizedBox(height: 20),
        const Text('Age Range', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          children: ['Under 18', '18-22', '23-26', '27+'].map((age) {
            final isSelected = _selectedAgeRange == age;
            return ChoiceChip(
              label: Text(age),
              selected: isSelected,
              selectedColor: AppColors.primary,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder),
              ),
              onSelected: (_) => setState(() => _selectedAgeRange = age),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        const Text('Education Level', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          children: ['High School', 'Undergraduate', 'Postgraduate', 'Self-Taught / Bootcamp'].map((lvl) {
            final isSelected = _selectedEducationLevel == lvl;
            return ChoiceChip(
              label: Text(lvl),
              selected: isSelected,
              selectedColor: AppColors.primary,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder),
              ),
              onSelected: (_) => setState(() => _selectedEducationLevel = lvl),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStep2Academic() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Academic Information',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        const Text(
          'Where and what are you currently studying?',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        CustomTextField(
          controller: _collegeController,
          label: 'College / University',
          hint: 'e.g. Stanford University or NIT',
          prefixIcon: Icons.school_outlined,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: _degreeController,
          label: 'Degree',
          hint: 'e.g. B.Tech, B.S., B.B.A.',
          prefixIcon: Icons.workspace_premium_outlined,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: _branchController,
          label: 'Major / Branch',
          hint: 'e.g. Computer Science, Mechanical, Economics',
          prefixIcon: Icons.account_tree_outlined,
        ),
        const SizedBox(height: 20),
        const Text('Current Academic Year', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          children: ['1st Year', '2nd Year', '3rd Year', 'Final Year', 'Graduated'].map((yr) {
            final isSelected = _selectedYear == yr;
            return ChoiceChip(
              label: Text(yr),
              selected: isSelected,
              selectedColor: AppColors.primary,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder),
              ),
              onSelected: (_) => setState(() => _selectedYear = yr),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStep3Interests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Field Interests',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        const Text(
          'Select the domains that spark your curiosity and passion (Select all that apply):',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 12,
          children: _availableInterests.map((interest) {
            final isSelected = _selectedInterests.contains(interest);
            return FilterChip(
              label: Text(interest),
              selected: isSelected,
              selectedColor: AppColors.accentLight,
              checkmarkColor: AppColors.primary,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder, width: isSelected ? 1.5 : 1),
              ),
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedInterests.add(interest);
                  } else {
                    _selectedInterests.remove(interest);
                  }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStep4Goals() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Career Goals',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        const Text(
          'What outcomes matter most in your future profession?',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 12,
          children: _availableGoals.map((goal) {
            final isSelected = _selectedGoals.contains(goal);
            return FilterChip(
              label: Text(goal),
              selected: isSelected,
              selectedColor: AppColors.accentLight,
              checkmarkColor: AppColors.primary,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder, width: isSelected ? 1.5 : 1),
              ),
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedGoals.add(goal);
                  } else {
                    _selectedGoals.remove(goal);
                  }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStep5Skills() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Estimate Your Existing Skills',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        const Text(
          'Adjust the sliders to estimate your current proficiency in relevant areas (0-100%):',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 20),
        ..._userSkills.keys.map((skill) {
          final level = _userSkills[skill]!;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(skill, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      Text('$level%', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
                    ],
                  ),
                  Slider(
                    value: level.toDouble(),
                    min: 0,
                    max: 100,
                    divisions: 20,
                    activeColor: AppColors.primary,
                    inactiveColor: AppColors.accentLight,
                    onChanged: (val) {
                      setState(() => _userSkills[skill] = val.round());
                    },
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildStep6Preferences() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Learning Preferences',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        const Text(
          'How do you absorb knowledge and master complex concepts best?',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 12,
          children: _availablePreferences.map((pref) {
            final isSelected = _selectedPreferences.contains(pref);
            return FilterChip(
              label: Text(pref),
              selected: isSelected,
              selectedColor: AppColors.accentLight,
              checkmarkColor: AppColors.primary,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder, width: isSelected ? 1.5 : 1),
              ),
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedPreferences.add(pref);
                  } else {
                    _selectedPreferences.remove(pref);
                  }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
