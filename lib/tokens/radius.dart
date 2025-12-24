/// Design System Border Radius
/// 
/// Consistent border radius values.
abstract class AppRadius {
  // ============================================
  // BASE SCALE
  // ============================================
  static const double none = 0;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double full = 999;
  
  // ============================================
  // SEMANTIC RADIUS - Use these in components
  // ============================================
  
  /// Buttons
  static const double button = md;
  static const double buttonSmall = sm;
  static const double buttonPill = full;
  
  /// Cards & Containers
  static const double card = lg;
  static const double cardSmall = md;
  
  /// Inputs
  static const double input = sm;
  
  /// Chips & Tags
  static const double chip = full;
  
  /// Modal & Dialog
  static const double modal = xl;
  
  /// Bottom Sheet
  static const double bottomSheet = xl;
  
  /// Avatar
  static const double avatar = full;
  
  /// Image
  static const double image = md;
}
