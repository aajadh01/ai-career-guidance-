import 'package:flutter/material.dart';

class AppColors {
  // Primary Lavender & Violet Palette
  static const Color primary = Color(0xFF6C5CE7); // Deep modern violet
  static const Color primaryLight = Color(0xFF8C7AE6);
  static const Color primaryDark = Color(0xFF5140C9);
  static const Color accent = Color(0xFFA29BFE); // Soft pastel lavender
  static const Color accentLight = Color(0xFFECEBFE); // Very light lavender background

  // Background & Surfaces
  static const Color background = Color(0xFFF9F9FF);
  static const Color surface = Colors.white;
  static const Color surfaceLight = Color(0xFFF4F3FF);
  static const Color cardBorder = Color(0xFFE8E5FB);

  // Status & Highlights
  static const Color success = Color(0xFF00B894);
  static const Color successLight = Color(0xFFE3F9F4);
  static const Color warning = Color(0xFFFDCB6E);
  static const Color warningLight = Color(0xFFFFF7E6);
  static const Color error = Color(0xFFFF7675);
  static const Color errorLight = Color(0xFFFFECEC);
  static const Color info = Color(0xFF0984E3);

  // Text Colors
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textMuted = Color(0xFFB2BEC3);
  static const Color textOnPrimary = Colors.white;

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C5CE7), Color(0xFF8C7AE6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Colors.white, Color(0xFFFBFBFF)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient scoreGradient = LinearGradient(
    colors: [Color(0xFF6C5CE7), Color(0xFF00CEC9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
