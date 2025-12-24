/// BudgetWise Design System
/// 
/// A comprehensive, reusable design system skeleton for Flutter applications.
/// 
/// ## Quick Start
/// 
/// 1. Import the design system:
/// ```dart
/// import 'package:budgetwise_design_system/budgetwise_design_system.dart';
/// ```
/// 
/// 2. Wrap your app with the theme:
/// ```dart
/// MaterialApp(
///   theme: AppTheme.light(),
///   darkTheme: AppTheme.dark(),
///   ...
/// )
/// ```
/// 
/// ## Structure
/// 
/// - **Tokens**: Design primitives (colors, typography, spacing, radius, shadows)
/// - **Theme**: Pre-configured Material themes
/// - **Components**: Reusable UI components
/// - **Utils**: Helper extensions and responsive utilities
/// 
/// ## Customization
/// 
/// To customize the design system for your brand:
/// 1. Modify `tokens/colors.dart` with your brand colors
/// 2. Update `tokens/typography.dart` with your fonts
/// 3. Adjust spacing/radius values as needed
/// 
/// All components will automatically use your customized tokens.
library;

// ============================================================================
// TOKENS - Design primitives
// ============================================================================

/// Color tokens - brand, neutral, and semantic colors
export 'tokens/colors.dart';

/// Typography tokens - text styles and fonts
export 'tokens/typography.dart';

/// Spacing tokens - consistent spacing scale
export 'tokens/spacing.dart';

/// Radius tokens - border radius values
export 'tokens/radius.dart';

/// Shadow tokens - elevation shadows
export 'tokens/shadows.dart';

// ============================================================================
// THEME - Pre-configured Material themes
// ============================================================================

/// App theme with light and dark variants
export 'theme/app_theme.dart';

// ============================================================================
// COMPONENTS - Reusable UI widgets
// ============================================================================

// Buttons
/// Primary button component with multiple variants
export 'components/buttons/ds_button.dart';

/// Icon button with optional badge
export 'components/buttons/ds_icon_button.dart';

// Inputs
/// Text field component with various configurations
export 'components/inputs/ds_text_field.dart';

/// Dropdown selector component
export 'components/inputs/ds_dropdown.dart';

/// Checkbox and switch components
export 'components/inputs/ds_checkbox.dart';

// Feedback
/// Loading indicators and skeleton loaders
export 'components/feedback/ds_loading.dart';

/// Snackbar and toast notifications
export 'components/feedback/ds_snackbar.dart';

/// Dialog and confirmation modals
export 'components/feedback/ds_dialog.dart';

// Layout
/// Card container component
export 'components/layout/ds_card.dart';

/// Divider components
export 'components/layout/ds_divider.dart';

/// Spacing helper widgets
export 'components/layout/ds_spacer.dart';

// Navigation
/// App bar components
export 'components/navigation/ds_app_bar.dart';

/// Bottom navigation bar
export 'components/navigation/ds_bottom_nav.dart';

// ============================================================================
// UTILS - Helper utilities
// ============================================================================

/// Context and widget extensions
export 'utils/extensions.dart';

/// Responsive layout helpers
export 'utils/responsive.dart';
