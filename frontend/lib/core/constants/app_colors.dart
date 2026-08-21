import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette (Royal Blue & Purple Inspired by Reference)
  static const Color primary = Color(0xFF4353FF); // Bright Royal Blue
  static const Color primaryDark = Color(0xFF2B37B2); // Deep Navy/Royal
  static const Color primaryLight = Color(0xFF6C7BFF); // Soft Violet Blue
  static const Color accent = Color(0xFF7C3AED); // Purple Accent
  static const Color accentLight = Color(0xFFEEF0FF); // Very Light Blue/Lavender

  // Secondary Accents
  static const Color secondary = Color(0xFF8B5CF6);
  static const Color secondaryLight = Color(0xFFF3F0FF);

  // Status & Priority Colors
  static const Color success = Color(0xFF10B981); // Emerald Green
  static const Color successLight = Color(0xFFECFDF5);
  static const Color warning = Color(0xFFF59E0B); // Amber / Medium Gap
  static const Color warningLight = Color(0xFFFFFBEB);
  static const Color error = Color(0xFFEF4444); // Red / High Gap
  static const Color errorLight = Color(0xFFFEF2F2);
  static const Color info = Color(0xFF3B82F6); // Sky Blue
  static const Color infoLight = Color(0xFFEFF6FF);

  // Backgrounds & Surfaces
  static const Color background = Color(0xFFF7F8FC); // Crisp Light Lavender/Gray
  static const Color surface = Color(0xFFFFFFFF); // Pure White
  static const Color surfaceLight = Color(0xFFF1F3FB);
  static const Color cardBorder = Color(0xFFE4E7F4); // Subtle Border

  // Text Colors
  static const Color textPrimary = Color(0xFF1E293B); // Dark Slate
  static const Color textSecondary = Color(0xFF64748B); // Muted Slate
  static const Color textMuted = Color(0xFF94A3B8); // Light Gray Text
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4353FF), Color(0xFF6B46C1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
