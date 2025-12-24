import 'package:flutter/material.dart';
import 'colors.dart';

/// Design System Typography
/// 
/// Customize font family and sizes for your brand.
abstract class AppTypography {
  // ============================================
  // FONT FAMILY - Change for your brand
  // ============================================
  static const String fontFamily = 'Inter'; // or null for system default
  
  // ============================================
  // DISPLAY - Hero text, large numbers
  // ============================================
  static const TextStyle displayLarge = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayMedium = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: -0.25,
    color: AppColors.textPrimary,
  );

  static const TextStyle displaySmall = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  // ============================================
  // HEADLINE - Section headers
  // ============================================
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  // ============================================
  // TITLE - Card titles, list items
  // ============================================
  static const TextStyle titleLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleSmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  // ============================================
  // BODY - Paragraphs, descriptions
  // ============================================
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.5,
    color: AppColors.textSecondary,
  );

  // ============================================
  // LABEL - Buttons, inputs, chips
  // ============================================
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.4,
    letterSpacing: 0.25,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.4,
    letterSpacing: 0.25,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 1.4,
    letterSpacing: 0.25,
    color: AppColors.textSecondary,
  );

  // ============================================
  // CAPTION - Helper text, timestamps
  // ============================================
  static const TextStyle caption = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.normal,
    height: 1.3,
    color: AppColors.textTertiary,
  );
}

/// Generate TextTheme from AppTypography
TextTheme get appTextTheme => const TextTheme(
  displayLarge: AppTypography.displayLarge,
  displayMedium: AppTypography.displayMedium,
  displaySmall: AppTypography.displaySmall,
  headlineLarge: AppTypography.headlineLarge,
  headlineMedium: AppTypography.headlineMedium,
  headlineSmall: AppTypography.headlineSmall,
  titleLarge: AppTypography.titleLarge,
  titleMedium: AppTypography.titleMedium,
  titleSmall: AppTypography.titleSmall,
  bodyLarge: AppTypography.bodyLarge,
  bodyMedium: AppTypography.bodyMedium,
  bodySmall: AppTypography.bodySmall,
  labelLarge: AppTypography.labelLarge,
  labelMedium: AppTypography.labelMedium,
  labelSmall: AppTypography.labelSmall,
);
