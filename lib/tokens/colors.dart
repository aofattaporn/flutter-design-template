import 'package:flutter/material.dart';

/// Design System Colors
/// 
/// Customize these colors for your brand.
/// Replace the values below with your app's color palette.
abstract class AppColors {
  // ============================================
  // BRAND COLORS - Change these for your app
  // ============================================
  static const Color primary = Color(0xFF6366F1);      // Indigo
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF4F46E5);
  
  static const Color secondary = Color(0xFF0EA5E9);    // Sky blue
  static const Color secondaryLight = Color(0xFF38BDF8);
  static const Color secondaryDark = Color(0xFF0284C7);
  
  static const Color accent = Color(0xFFF59E0B);       // Amber
  
  // ============================================
  // NEUTRALS - Usually don't need to change
  // ============================================
  static const Color black = Color(0xFF000000);
  static const Color dark = Color(0xFF1F2937);
  static const Color darkGrey = Color(0xFF374151);
  static const Color grey = Color(0xFF6B7280);
  static const Color lightGrey = Color(0xFFF3F4F6);
  static const Color white = Color(0xFFFFFFFF);
  
  // Surfaces
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF9FAFB);
  static const Color background = Color(0xFFF3F4F6);
  static const Color backgroundDark = Color(0xFF111827);
  static const Color surfaceDark = Color(0xFF1F2937);
  
  // ============================================
  // SEMANTIC COLORS - Feedback & status
  // ============================================
  static const Color success = Color(0xFF22C55E);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFFDBEAFE);
  
  // ============================================
  // TEXT COLORS
  // ============================================
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textDisabled = Color(0xFFD1D5DB);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnDark = Color(0xFFFFFFFF);
  
  // ============================================
  // BORDER COLORS
  // ============================================
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF3F4F6);
  static const Color borderDark = Color(0xFFD1D5DB);
  static const Color borderFocus = Color(0xFF6366F1);
  
  // ============================================
  // OVERLAY & SHADOW
  // ============================================
  static const Color overlay = Color(0x80000000);
  static const Color shadow = Color(0x1A000000);
}
