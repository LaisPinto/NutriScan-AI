import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand
  static const Color primary = Color(0xFFFF6B35);
  static const Color primaryLight = Color(0xFFFF8C5E);
  static const Color primaryDark = Color(0xFFE04E1A);

  // Backgrounds
  static const Color backgroundLight = Color(0xFFF8F6F3);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF262626);

  // Text
  static const Color textPrimaryLight = Color(0xFF1A1A1A);
  static const Color textPrimaryDark = Color(0xFFF5F5F5);
  static const Color textSecondaryLight = Color(0xFF6B6B6B);
  static const Color textSecondaryDark = Color(0xFFAAAAAA);

  // Macros
  static const Color protein = Color(0xFF4CAF82);
  static const Color carbs = Color(0xFFFFB347);
  static const Color fat = Color(0xFFE57373);
  static const Color calories = Color(0xFFFF6B35);

  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);

  // Neutral
  static const Color divider = Color(0xFFE8E8E8);
  static const Color dividerDark = Color(0xFF2E2E2E);
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  static const Color shimmerBaseDark = Color(0xFF2A2A2A);
  static const Color shimmerHighlightDark = Color(0xFF3A3A3A);

  // Chip / Input backgrounds
  static const Color chipBackgroundLight = Color(0xFFF0EDEA);
  static const Color chipBackgroundDark = Color(0xFF2A2A2A);
}