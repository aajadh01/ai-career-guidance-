import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/landing_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/onboarding/screens/onboarding_screen.dart';
import '../features/assessment/screens/assessment_screen.dart';
import '../features/assessment/screens/assessment_result_screen.dart';
import '../features/dashboard/screens/main_navigation_shell.dart';
import '../features/dashboard/screens/home_screen.dart';
import '../features/careers/screens/explore_careers_screen.dart';
import '../features/careers/screens/career_detail_screen.dart';
import '../features/careers/screens/career_comparison_screen.dart';
import '../features/roadmap/screens/roadmap_screen.dart';
import '../features/mentor/screens/ai_mentor_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/simulator/screens/what_if_simulator_screen.dart';
import '../features/challenges/screens/challenges_screen.dart';
import '../features/challenges/screens/challenge_detail_screen.dart';
import '../features/resources/screens/resources_screen.dart';
import '../features/reassessment/screens/reassessment_screen.dart';
import '../shared/models/assessment_result_model.dart';
import '../shared/models/challenge_model.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _homeNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _exploreNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _roadmapNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _mentorNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _profileNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/landing',
      builder: (context, state) => const LandingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/assessment',
      builder: (context, state) => const AssessmentScreen(),
    ),
    GoRoute(
      path: '/assessment/result',
      builder: (context, state) {
        final result = state.extra as AssessmentResultModel?;
        return AssessmentResultScreen(result: result);
      },
    ),

    // Stateful Nested Bottom Navigation Shell
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainNavigationShell(navigationShell: navigationShell);
      },
      branches: [
        // 1. Home
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),

        // 2. Explore
        StatefulShellBranch(
          navigatorKey: _exploreNavigatorKey,
          routes: [
            GoRoute(
              path: '/explore',
              builder: (context, state) => const ExploreCareersScreen(),
            ),
          ],
        ),

        // 3. Roadmap
        StatefulShellBranch(
          navigatorKey: _roadmapNavigatorKey,
          routes: [
            GoRoute(
              path: '/roadmap',
              builder: (context, state) => const RoadmapScreen(),
            ),
          ],
        ),

        // 4. AI Mentor
        StatefulShellBranch(
          navigatorKey: _mentorNavigatorKey,
          routes: [
            GoRoute(
              path: '/mentor',
              builder: (context, state) => const AiMentorScreen(),
            ),
          ],
        ),

        // 5. Profile
        StatefulShellBranch(
          navigatorKey: _profileNavigatorKey,
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),

    // Sub Routes
    GoRoute(
      path: '/careers/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return CareerDetailScreen(careerId: id);
      },
    ),
    GoRoute(
      path: '/compare',
      builder: (context, state) => const CareerComparisonScreen(),
    ),
    GoRoute(
      path: '/simulator',
      builder: (context, state) => const WhatIfSimulatorScreen(),
    ),
    GoRoute(
      path: '/challenges',
      builder: (context, state) => const ChallengesScreen(),
    ),
    GoRoute(
      path: '/challenges/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        final ch = state.extra as ChallengeModel?;
        return ChallengeDetailScreen(challengeId: id, challenge: ch);
      },
    ),
    GoRoute(
      path: '/resources',
      builder: (context, state) => const ResourcesScreen(),
    ),
    GoRoute(
      path: '/reassessment',
      builder: (context, state) => const ReassessmentScreen(),
    ),
  ],
);
