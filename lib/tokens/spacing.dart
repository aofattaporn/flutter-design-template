/// Design System Spacing
/// 
/// Consistent spacing scale based on 4px grid.
abstract class AppSpacing {
  // ============================================
  // BASE SCALE - 4px grid system
  // ============================================
  static const double none = 0;
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
  static const double xxxxl = 64;
  
  // ============================================
  // SEMANTIC SPACING - Use these in components
  // ============================================
  
  /// Padding inside cards, containers
  static const double cardPadding = lg;
  
  /// Padding for screen edges
  static const double screenPadding = lg;
  
  /// Gap between major sections
  static const double sectionGap = xl;
  
  /// Gap between list items
  static const double itemGap = sm;
  
  /// Gap between form fields
  static const double fieldGap = lg;
  
  /// Gap inside button content
  static const double buttonGap = sm;
  
  /// Icon padding in buttons
  static const double iconPadding = sm;
}
