import 'package:flutter/material.dart';
import '../tokens/spacing.dart';

/// BuildContext Extensions for quick access to theme and media query
extension BuildContextExtensions on BuildContext {
  /// Quick access to Theme
  ThemeData get theme => Theme.of(this);
  
  /// Quick access to ColorScheme
  ColorScheme get colors => Theme.of(this).colorScheme;
  
  /// Quick access to TextTheme
  TextTheme get textTheme => Theme.of(this).textTheme;
  
  /// Quick access to MediaQuery
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  
  /// Screen size
  Size get screenSize => mediaQuery.size;
  
  /// Screen width
  double get screenWidth => screenSize.width;
  
  /// Screen height
  double get screenHeight => screenSize.height;
  
  /// Is dark mode
  bool get isDarkMode => theme.brightness == Brightness.dark;
  
  /// Bottom padding (safe area)
  double get bottomPadding => mediaQuery.padding.bottom;
  
  /// Top padding (safe area)
  double get topPadding => mediaQuery.padding.top;
  
  /// Keyboard height
  double get keyboardHeight => mediaQuery.viewInsets.bottom;
  
  /// Is keyboard visible
  bool get isKeyboardVisible => keyboardHeight > 0;
  
  /// Show snackbar helper
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
  
  /// Hide keyboard
  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }
}

/// Spacing Widget Extensions
extension SpacingExtensions on num {
  /// Create SizedBox with width
  SizedBox get horizontalSpace => SizedBox(width: toDouble());
  
  /// Create SizedBox with height
  SizedBox get verticalSpace => SizedBox(height: toDouble());
  
  /// Create SizedBox with both width and height
  SizedBox get squareSpace => SizedBox(width: toDouble(), height: toDouble());
}

/// Convenient spacing getters
extension SpacingGap on SizedBox {
  static SizedBox get xxs => const SizedBox(height: AppSpacing.xxs, width: AppSpacing.xxs);
  static SizedBox get xs => const SizedBox(height: AppSpacing.xs, width: AppSpacing.xs);
  static SizedBox get sm => const SizedBox(height: AppSpacing.sm, width: AppSpacing.sm);
  static SizedBox get md => const SizedBox(height: AppSpacing.md, width: AppSpacing.md);
  static SizedBox get lg => const SizedBox(height: AppSpacing.lg, width: AppSpacing.lg);
  static SizedBox get xl => const SizedBox(height: AppSpacing.xl, width: AppSpacing.xl);
  static SizedBox get xxl => const SizedBox(height: AppSpacing.xxl, width: AppSpacing.xxl);
  
  // Vertical only
  static SizedBox get vXxs => const SizedBox(height: AppSpacing.xxs);
  static SizedBox get vXs => const SizedBox(height: AppSpacing.xs);
  static SizedBox get vSm => const SizedBox(height: AppSpacing.sm);
  static SizedBox get vMd => const SizedBox(height: AppSpacing.md);
  static SizedBox get vLg => const SizedBox(height: AppSpacing.lg);
  static SizedBox get vXl => const SizedBox(height: AppSpacing.xl);
  static SizedBox get vXxl => const SizedBox(height: AppSpacing.xxl);
  
  // Horizontal only
  static SizedBox get hXxs => const SizedBox(width: AppSpacing.xxs);
  static SizedBox get hXs => const SizedBox(width: AppSpacing.xs);
  static SizedBox get hSm => const SizedBox(width: AppSpacing.sm);
  static SizedBox get hMd => const SizedBox(width: AppSpacing.md);
  static SizedBox get hLg => const SizedBox(width: AppSpacing.lg);
  static SizedBox get hXl => const SizedBox(width: AppSpacing.xl);
  static SizedBox get hXxl => const SizedBox(width: AppSpacing.xxl);
}

/// Padding Extensions
extension PaddingExtensions on Widget {
  /// Add padding on all sides
  Widget padAll(double value) => Padding(
    padding: EdgeInsets.all(value),
    child: this,
  );
  
  /// Add horizontal padding
  Widget padHorizontal(double value) => Padding(
    padding: EdgeInsets.symmetric(horizontal: value),
    child: this,
  );
  
  /// Add vertical padding
  Widget padVertical(double value) => Padding(
    padding: EdgeInsets.symmetric(vertical: value),
    child: this,
  );
  
  /// Add symmetric padding
  Widget padSymmetric({double horizontal = 0, double vertical = 0}) => Padding(
    padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
    child: this,
  );
  
  /// Add custom padding
  Widget padOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) => Padding(
    padding: EdgeInsets.only(left: left, top: top, right: right, bottom: bottom),
    child: this,
  );
  
  /// Screen padding preset
  Widget get padScreen => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
    child: this,
  );
}

/// Widget Visibility Extensions
extension VisibilityExtensions on Widget {
  /// Show widget conditionally
  Widget visible(bool isVisible) => isVisible ? this : const SizedBox.shrink();
  
  /// Hide widget conditionally
  Widget hidden(bool isHidden) => isHidden ? const SizedBox.shrink() : this;
  
  /// Add opacity
  Widget withOpacity(double opacity) => Opacity(opacity: opacity, child: this);
}

/// String Extensions
extension StringExtensions on String {
  /// Capitalize first letter
  String get capitalize => isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
  
  /// Capitalize each word
  String get capitalizeWords => split(' ').map((word) => word.capitalize).join(' ');
  
  /// Check if string is valid email
  bool get isValidEmail => RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  
  /// Check if string is valid phone
  bool get isValidPhone => RegExp(r'^\+?[\d\s-]{10,}$').hasMatch(this);
}
