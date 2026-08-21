import 'package:flutter/material.dart';
import 'router.dart';
import 'theme.dart';

class AiCareerGuidanceApp extends StatelessWidget {
  const AiCareerGuidanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'AI Career Guidance',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}
