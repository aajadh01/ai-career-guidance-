import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/app/app.dart';
import 'package:frontend/core/widgets/primary_button.dart';
import 'package:frontend/core/widgets/match_score_badge.dart';
import 'package:frontend/core/widgets/skill_progress_bar.dart';
import 'package:frontend/core/widgets/progress_ring.dart';
import 'package:frontend/shared/models/career_model.dart';

void main() {
  testWidgets('App smoke test - verifies root initialization and splash timer drain', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AiCareerGuidanceApp(),
      ),
    );

    expect(find.byType(AiCareerGuidanceApp), findsOneWidget);
    // Drain splash timer and transition
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('PrimaryButton renders text and triggers callback', (WidgetTester tester) async {
    bool tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            text: 'Discover Careers',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Discover Careers'), findsOneWidget);
    await tester.tap(find.byType(PrimaryButton));
    expect(tapped, isTrue);
  });

  testWidgets('MatchScoreBadge renders percentage match correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MatchScoreBadge(score: 87),
        ),
      ),
    );

    expect(find.text('87% Match'), findsOneWidget);
  });

  testWidgets('SkillProgressBar renders skill name and levels', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SkillProgressBar(
            skillName: 'Python',
            currentLevel: 65,
            requiredLevel: 85,
            priority: 'High',
          ),
        ),
      ),
    );

    expect(find.text('Python'), findsOneWidget);
    expect(find.text('High'), findsOneWidget);
    expect(find.text('65% / 85%'), findsOneWidget);
  });

  testWidgets('ProgressRing renders bounded percentage label', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ProgressRing(percentage: 78),
        ),
      ),
    );

    expect(find.text('78%'), findsOneWidget);
  });

  test('CareerModel json deserialization parses required fields', () {
    final json = {
      '_id': 'c123',
      'name': 'Data Scientist',
      'category': 'Data & AI',
      'description': 'Predictive models and analytics',
      'salaryRange': {'display': '\$95k - \$165k / yr'},
      'growthRate': 'High Growth (+36%)',
      'matchScore': 88,
      'requiredSkills': [
        {'name': 'Python', 'requiredLevel': 85, 'weight': 1.2, 'category': 'Technical'}
      ]
    };

    final career = CareerModel.fromJson(json);
    expect(career.id, 'c123');
    expect(career.name, 'Data Scientist');
    expect(career.matchScore, 88);
    expect(career.requiredSkills.length, 1);
    expect(career.requiredSkills[0].name, 'Python');
  });
}
