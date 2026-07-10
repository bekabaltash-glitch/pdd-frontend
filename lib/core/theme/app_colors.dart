import 'package:flutter/material.dart';

/// Design-system color tokens for PDD PRO.
/// RULE: widgets must reference `Theme.of(context).colorScheme` first.
/// AppColors is only referenced when building the theme itself.
abstract class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF1B8C5A); // Жол балы green
  static const Color primaryLight = Color(0xFF4CAF7A);
  static const Color primaryDark = Color(0xFF0F6B42);
  static const Color accent = Color(0xFFFFB020); // Achievement gold

  // Semantic
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Light theme surfaces
  static const Color backgroundLight = Color(0xFFF8FAF9);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceVariantLight = Color(0xFFF1F5F3);
  static const Color borderLight = Color(0xFFE2E8E5);

  // Dark theme surfaces
  static const Color backgroundDark = Color(0xFF0F1412);
  static const Color surfaceDark = Color(0xFF1A211E);
  static const Color surfaceVariantDark = Color(0xFF252D29);
  static const Color borderDark = Color(0xFF2E3834);

  // Text
  static const Color textPrimaryLight = Color(0xFF111827);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color textPrimaryDark = Color(0xFFF9FAFB);
  static const Color textSecondaryDark = Color(0xFF9CA3AF);

  // Password strength
  static const Color strengthWeak = Color(0xFFEF4444);
  static const Color strengthMedium = Color(0xFFF59E0B);
  static const Color strengthStrong = Color(0xFF22C55E);

  // Locked content overlay
  static const Color lockOverlay = Color(0x99000000);
}
