import 'package:flutter/material.dart';
import 'colors.dart';

/// Design System Shadows
/// 
/// Elevation system using box shadows.
abstract class AppShadows {
  // ============================================
  // BASE SHADOWS
  // ============================================
  static List<BoxShadow> get none => [];

  static List<BoxShadow> get xs => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 2,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> get sm => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get md => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get lg => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> get xl => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 24,
      offset: const Offset(0, 12),
    ),
  ];

  // ============================================
  // SEMANTIC SHADOWS - Use these in components
  // ============================================
  
  /// Card shadow
  static List<BoxShadow> get card => sm;
  
  /// Elevated card shadow (hover state)
  static List<BoxShadow> get cardElevated => md;
  
  /// Button shadow
  static List<BoxShadow> get button => xs;
  
  /// Dropdown shadow
  static List<BoxShadow> get dropdown => md;
  
  /// Modal/Dialog shadow
  static List<BoxShadow> get modal => xl;
  
  /// Bottom navigation shadow
  static List<BoxShadow> get bottomNav => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 8,
      offset: const Offset(0, -2),
    ),
  ];
  
  /// App bar shadow
  static List<BoxShadow> get appBar => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];
}
