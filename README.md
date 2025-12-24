# 🎨 Flutter Design System Skeleton

A comprehensive, production-ready design system skeleton for Flutter applications. Clone this repository and customize it for your brand to kickstart any new Flutter project with consistent, beautiful UI components.

[![Flutter](https://img.shields.io/badge/Flutter-3.19+-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.5+-blue.svg)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 📑 Table of Contents

- [Features](#-features)
- [Installation](#-installation)
- [Quick Start](#-quick-start)
- [Architecture](#-architecture)
- [Layer 1: Tokens](#-layer-1-tokens)
- [Layer 2: Theme](#-layer-2-theme)
- [Layer 3: Components](#-layer-3-components)
- [Layer 4: Utils](#-layer-4-utils)
- [Customization Guide](#-customization-guide)
- [Dependencies](#-dependencies)
- [Contributing](#-contributing)
- [License](#-license)

---

## ✨ Features

- 🎯 **Production-Ready** - Battle-tested components for real-world apps
- 🌙 **Dark Mode** - Full light/dark theme support out of the box
- 📱 **Responsive** - Built-in responsive utilities for all screen sizes
- 🧩 **Modular** - Pick and choose what you need
- 🎨 **Customizable** - Easy to adapt to your brand
- 📖 **Well Documented** - Comprehensive docs and examples
- ✅ **Type-Safe** - Full TypeScript-style type safety with Dart

---

## 📦 Installation

### Option 1: Clone as a Package

```bash
git clone https://github.com/your-username/flutter-design-system.git packages/design_system
```

### Option 2: Add as Git Dependency

```yaml
# pubspec.yaml
dependencies:
  design_system:
    git:
      url: https://github.com/your-username/flutter-design-system.git
      ref: main
```

### Option 3: Local Path

```yaml
# pubspec.yaml
dependencies:
  budgetwise_design_system:
    path: ../packages/budgetwise_design_system
```

Then run:

```bash
flutter pub get
```

---

## 🚀 Quick Start

### 1. Import the Design System

```dart
import 'package:budgetwise_design_system/budgetwise_design_system.dart';
```

### 2. Apply the Theme

```dart
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      theme: AppTheme.light(),      // Light theme
      darkTheme: AppTheme.dark(),   // Dark theme
      themeMode: ThemeMode.system,  // Follow system setting
      home: const HomeScreen(),
    );
  }
}
```

### 3. Use Components

```dart
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSAppBar(title: 'Home'),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          children: [
            DSTextField(
              label: 'Email',
              hint: 'Enter your email',
              prefixIcon: const Icon(Icons.email),
            ),
            const DSGap.md(),
            DSButton(
              label: 'Continue',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 🏗 Architecture

The design system follows a **layered architecture** for maximum maintainability:

```
┌─────────────────────────────────────────────────────────────┐
│                    Layer 4: UTILS                           │
│         Extensions, Responsive Helpers, Utilities           │
├─────────────────────────────────────────────────────────────┤
│                   Layer 3: COMPONENTS                       │
│     Buttons, Inputs, Cards, Dialogs, Navigation, etc.       │
├─────────────────────────────────────────────────────────────┤
│                    Layer 2: THEME                           │
│              Light Theme, Dark Theme                        │
├─────────────────────────────────────────────────────────────┤
│                    Layer 1: TOKENS                          │
│        Colors, Typography, Spacing, Radius, Shadows         │
└─────────────────────────────────────────────────────────────┘
```

---

## 🎨 Layer 1: Tokens

Design tokens are the foundational visual values of the design system. They ensure consistency across the entire app.

### Colors (`tokens/colors.dart`)

```dart
import 'package:budgetwise_design_system/budgetwise_design_system.dart';

// Brand Colors
Container(color: AppColors.primary)     // Main brand color
Container(color: AppColors.secondary)   // Secondary brand color
Container(color: AppColors.accent)      // Accent/highlight color

// Semantic Colors
Container(color: AppColors.success)     // Success states (green)
Container(color: AppColors.error)       // Error states (red)
Container(color: AppColors.warning)     // Warning states (amber)
Container(color: AppColors.info)        // Info states (blue)

// Neutrals
Container(color: AppColors.surface)     // Card/surface background
Container(color: AppColors.background)  // Screen background
Container(color: AppColors.border)      // Border color

// Text Colors
Text('Primary', style: TextStyle(color: AppColors.textPrimary))
Text('Secondary', style: TextStyle(color: AppColors.textSecondary))
Text('Disabled', style: TextStyle(color: AppColors.textDisabled))
```

**Available Colors:**

| Category | Colors |
|----------|--------|
| Brand | `primary`, `primaryLight`, `primaryDark`, `secondary`, `secondaryLight`, `secondaryDark`, `accent` |
| Neutral | `black`, `dark`, `darkGrey`, `grey`, `lightGrey`, `white` |
| Surface | `surface`, `surfaceVariant`, `background`, `backgroundDark`, `surfaceDark` |
| Semantic | `success`, `successLight`, `error`, `errorLight`, `warning`, `warningLight`, `info`, `infoLight` |
| Text | `textPrimary`, `textSecondary`, `textTertiary`, `textDisabled`, `textOnPrimary`, `textOnDark` |
| Border | `border`, `borderLight`, `borderDark`, `borderFocus` |
| Other | `overlay`, `shadow` |

---

### Typography (`tokens/typography.dart`)

```dart
// Display - Large headlines
Text('Welcome', style: AppTypography.displayLarge)   // 48px
Text('Welcome', style: AppTypography.displayMedium)  // 40px
Text('Welcome', style: AppTypography.displaySmall)   // 32px

// Headlines
Text('Section', style: AppTypography.headlineLarge)  // 28px
Text('Section', style: AppTypography.headlineMedium) // 24px
Text('Section', style: AppTypography.headlineSmall)  // 20px

// Titles
Text('Title', style: AppTypography.titleLarge)   // 20px semi-bold
Text('Title', style: AppTypography.titleMedium)  // 16px semi-bold
Text('Title', style: AppTypography.titleSmall)   // 14px semi-bold

// Body
Text('Content', style: AppTypography.bodyLarge)   // 16px
Text('Content', style: AppTypography.bodyMedium)  // 14px (default)
Text('Content', style: AppTypography.bodySmall)   // 12px

// Labels (buttons, tabs)
Text('BUTTON', style: AppTypography.labelLarge)   // 14px medium
Text('BUTTON', style: AppTypography.labelMedium)  // 12px medium
Text('BUTTON', style: AppTypography.labelSmall)   // 11px medium

// Caption
Text('Fine print', style: AppTypography.caption)  // 12px grey
```

---

### Spacing (`tokens/spacing.dart`)

Based on a **4px grid system**:

```dart
// Base Scale
const SizedBox(height: AppSpacing.xxs)  //  4px
const SizedBox(height: AppSpacing.xs)   //  8px
const SizedBox(height: AppSpacing.sm)   // 12px
const SizedBox(height: AppSpacing.md)   // 16px
const SizedBox(height: AppSpacing.lg)   // 24px
const SizedBox(height: AppSpacing.xl)   // 32px
const SizedBox(height: AppSpacing.xxl)  // 48px

// Semantic Spacing
Padding(padding: EdgeInsets.all(AppSpacing.screenPadding))  // 16px - Screen edge
Padding(padding: EdgeInsets.all(AppSpacing.cardPadding))    // 16px - Inside cards
SizedBox(width: AppSpacing.buttonGap)                       //  8px - Between icon & text
SizedBox(height: AppSpacing.inputGap)                       //  8px - Form field spacing
SizedBox(height: AppSpacing.sectionGap)                     // 24px - Between sections
SizedBox(height: AppSpacing.listItemGap)                    // 12px - List item spacing
```

---

### Border Radius (`tokens/radius.dart`)

```dart
// Base Scale
BorderRadius.circular(AppRadius.none)  //  0px
BorderRadius.circular(AppRadius.xs)    //  4px
BorderRadius.circular(AppRadius.sm)    //  8px
BorderRadius.circular(AppRadius.md)    // 12px
BorderRadius.circular(AppRadius.lg)    // 16px
BorderRadius.circular(AppRadius.xl)    // 24px
BorderRadius.circular(AppRadius.full)  // 9999px (pill shape)

// Semantic Radius
BorderRadius.circular(AppRadius.button)  //  8px
BorderRadius.circular(AppRadius.card)    // 12px
BorderRadius.circular(AppRadius.input)   //  8px
BorderRadius.circular(AppRadius.chip)    // 16px
BorderRadius.circular(AppRadius.modal)   // 16px
```

---

### Shadows (`tokens/shadows.dart`)

```dart
// Base Shadows
Container(decoration: BoxDecoration(boxShadow: AppShadows.xs))   // Subtle
Container(decoration: BoxDecoration(boxShadow: AppShadows.sm))   // Small
Container(decoration: BoxDecoration(boxShadow: AppShadows.md))   // Medium
Container(decoration: BoxDecoration(boxShadow: AppShadows.lg))   // Large
Container(decoration: BoxDecoration(boxShadow: AppShadows.xl))   // Extra large

// Semantic Shadows
Container(decoration: BoxDecoration(boxShadow: AppShadows.card))      // Cards
Container(decoration: BoxDecoration(boxShadow: AppShadows.dropdown))  // Dropdowns
Container(decoration: BoxDecoration(boxShadow: AppShadows.modal))     // Dialogs
Container(decoration: BoxDecoration(boxShadow: AppShadows.appBar))    // App bar
Container(decoration: BoxDecoration(boxShadow: AppShadows.bottomNav)) // Bottom nav
```

---

## 🌓 Layer 2: Theme

Pre-configured Material 3 themes that use all the design tokens.

### Basic Usage

```dart
MaterialApp(
  theme: AppTheme.light(),
  darkTheme: AppTheme.dark(),
  themeMode: ThemeMode.system,
)
```

### Accessing Theme in Widgets

```dart
// Via context extension
context.theme        // ThemeData
context.colors       // ColorScheme
context.textTheme    // TextTheme
context.isDarkMode   // bool

// Traditional way
Theme.of(context).colorScheme.primary
Theme.of(context).textTheme.headlineMedium
```

### What's Included

The theme configures:
- ✅ ColorScheme (light & dark)
- ✅ Typography (all text styles)
- ✅ AppBar styling
- ✅ Card styling
- ✅ Button themes (Elevated, Outlined, Text)
- ✅ Input decoration theme
- ✅ Chip theme
- ✅ Dialog theme
- ✅ Bottom navigation theme
- ✅ Tab bar theme
- ✅ Divider theme
- ✅ Icon theme

---

## 🧱 Layer 3: Components

Reusable UI widgets built on tokens and theme.

### Buttons

#### DSButton

Multi-variant button with loading states:

```dart
// Filled (Primary)
DSButton(
  label: 'Save',
  onPressed: () {},
)

// Outlined
DSButton(
  label: 'Cancel',
  variant: DSButtonVariant.outlined,
  onPressed: () {},
)

// Text
DSButton(
  label: 'Learn More',
  variant: DSButtonVariant.text,
  onPressed: () {},
)

// Tonal (subtle background)
DSButton(
  label: 'Filter',
  variant: DSButtonVariant.tonal,
  onPressed: () {},
)

// With Icon
DSButton(
  label: 'Add Item',
  icon: Icons.add,
  onPressed: () {},
)

// Loading State
DSButton(
  label: 'Saving...',
  isLoading: true,
  onPressed: () {},
)

// Sizes
DSButton(label: 'Small', size: DSButtonSize.small, onPressed: () {})
DSButton(label: 'Medium', size: DSButtonSize.medium, onPressed: () {})
DSButton(label: 'Large', size: DSButtonSize.large, onPressed: () {})

// Full Width
DSButton(
  label: 'Continue',
  isFullWidth: true,
  onPressed: () {},
)

// Custom Color
DSButton(
  label: 'Delete',
  color: AppColors.error,
  onPressed: () {},
)
```

#### DSIconButton

Icon-only button with optional badge:

```dart
// Basic
DSIconButton(
  icon: Icons.notifications,
  onPressed: () {},
)

// With Badge
DSIconButton(
  icon: Icons.shopping_cart,
  badgeCount: 3,
  onPressed: () {},
)

// Custom Size
DSIconButton(
  icon: Icons.settings,
  size: 48,
  onPressed: () {},
)
```

---

### Input Fields

#### DSTextField

```dart
// Basic
DSTextField(
  label: 'Name',
  hint: 'Enter your name',
)

// With Controller
final _controller = TextEditingController();

DSTextField(
  controller: _controller,
  label: 'Email',
  keyboardType: TextInputType.emailAddress,
)

// With Icons
DSTextField(
  label: 'Password',
  prefixIcon: Icon(Icons.lock),
  suffixIcon: IconButton(
    icon: Icon(Icons.visibility),
    onPressed: () {},
  ),
  isPassword: true,
)

// With Validation
DSTextField(
  label: 'Email',
  errorText: _showError ? 'Invalid email' : null,
  helperText: 'We\'ll never share your email',
)

// Multiline
DSTextField(
  label: 'Bio',
  maxLines: 4,
  maxLength: 200,
)
```

#### DSSearchField

```dart
DSSearchField(
  hint: 'Search products...',
  onChanged: (value) => _search(value),
  onClear: () => _clearSearch(),
)
```

#### DSDropdown

```dart
DSDropdown<String>(
  label: 'Country',
  value: _selectedCountry,
  items: ['USA', 'Canada', 'UK', 'Australia'],
  itemLabelBuilder: (item) => item,
  onChanged: (value) => setState(() => _selectedCountry = value),
)

// With Custom Objects
DSDropdown<Category>(
  label: 'Category',
  value: _selectedCategory,
  items: categories,
  itemLabelBuilder: (cat) => cat.name,
  onChanged: (value) => setState(() => _selectedCategory = value),
)
```

#### DSCheckbox & DSSwitch

```dart
// Checkbox
DSCheckbox(
  value: _isChecked,
  label: 'I agree to the terms',
  onChanged: (value) => setState(() => _isChecked = value ?? false),
)

// Switch
DSSwitch(
  value: _isEnabled,
  label: 'Enable notifications',
  onChanged: (value) => setState(() => _isEnabled = value),
)
```

---

### Feedback

#### Loading Indicators

```dart
// Circular (default)
const DSLoading()

// Custom Size & Color
DSLoading(
  size: 48,
  color: AppColors.secondary,
)

// Full Screen Overlay
DSLoadingOverlay(
  message: 'Please wait...',
)

// Linear Progress
DSLinearProgress(
  value: 0.7, // 70% complete, null for indeterminate
)

// Skeleton Loading
DSSkeleton(
  width: 200,
  height: 20,
)
```

#### Snackbars & Toasts

```dart
// Success
showDSSnackbar(
  context,
  message: 'Item saved successfully!',
  variant: DSSnackbarVariant.success,
);

// Error
showDSSnackbar(
  context,
  message: 'Something went wrong',
  variant: DSSnackbarVariant.error,
);

// Warning
showDSSnackbar(
  context,
  message: 'Connection unstable',
  variant: DSSnackbarVariant.warning,
);

// With Action
showDSSnackbar(
  context,
  message: 'Item deleted',
  actionLabel: 'Undo',
  onAction: () => _undoDelete(),
);

// Simple Toast
showDSToast(context, message: 'Copied to clipboard');
```

#### Dialogs

```dart
// Alert Dialog
showDSDialog(
  context: context,
  title: 'Welcome!',
  message: 'Thanks for signing up.',
  confirmLabel: 'Get Started',
);

// Confirmation Dialog
final confirmed = await showDSConfirmDialog(
  context: context,
  title: 'Delete Item?',
  message: 'This action cannot be undone.',
  confirmLabel: 'Delete',
  cancelLabel: 'Cancel',
  isDestructive: true,
);

if (confirmed) {
  _deleteItem();
}

// Custom Content Dialog
showDSDialog(
  context: context,
  title: 'Select Option',
  content: Column(
    children: [
      ListTile(title: Text('Option 1')),
      ListTile(title: Text('Option 2')),
    ],
  ),
);
```

---

### Layout

#### DSCard

```dart
// Basic Card
DSCard(
  child: Text('Card Content'),
)

// Tappable Card
DSCard(
  onTap: () => _navigateToDetail(),
  child: Column(
    children: [
      Text('Title'),
      Text('Description'),
    ],
  ),
)

// Custom Styling
DSCard(
  padding: EdgeInsets.all(24),
  borderRadius: 16,
  shadow: AppShadows.lg,
  child: Text('Custom Card'),
)
```

#### DSListTile

```dart
DSListTile(
  leading: CircleAvatar(child: Icon(Icons.person)),
  title: 'John Doe',
  subtitle: 'john@example.com',
  trailing: Icon(Icons.chevron_right),
  onTap: () => _openProfile(),
)
```

#### Spacing Widgets

```dart
// Gap (spacer)
Column(
  children: [
    Text('Item 1'),
    const DSGap.md(),     // 16px gap
    Text('Item 2'),
    const DSGap.lg(),     // 24px gap
    Text('Item 3'),
  ],
)

// Available gaps: DSGap.xxs, .xs, .sm, .md, .lg, .xl, .xxl

// Custom gap
const DSGap(size: 20)

// Expanded gap (like Spacer)
Row(
  children: [
    Text('Left'),
    const DSExpandedGap(),
    Text('Right'),
  ],
)

// Padding wrapper
DSPadding.screen(child: MyContent())  // Screen padding
DSPadding.card(child: MyContent())    // Card padding
```

#### Dividers

```dart
// Simple
const DSDivider()

// With Label
DSDivider(label: 'OR')

// Vertical
const DSVerticalDivider()
```

---

### Navigation

#### DSAppBar

```dart
// Basic
Scaffold(
  appBar: DSAppBar(title: 'Home'),
)

// With Actions
Scaffold(
  appBar: DSAppBar(
    title: 'Products',
    actions: [
      DSIconButton(icon: Icons.search, onPressed: () {}),
      DSIconButton(icon: Icons.filter_list, onPressed: () {}),
    ],
  ),
)

// With Custom Title Widget
Scaffold(
  appBar: DSAppBar(
    titleWidget: Image.asset('logo.png', height: 32),
  ),
)

// Sliver App Bar (for scrolling)
CustomScrollView(
  slivers: [
    DSSliverAppBar(
      title: 'Profile',
      expandedHeight: 200,
      flexibleSpace: ProfileHeader(),
    ),
    // ... other slivers
  ],
)
```

#### DSBottomNav

```dart
Scaffold(
  body: _pages[_currentIndex],
  bottomNavigationBar: DSBottomNav(
    currentIndex: _currentIndex,
    onTap: (index) => setState(() => _currentIndex = index),
    items: const [
      DSBottomNavItem(icon: Icons.home_outlined, activeIcon: Icons.home, label: 'Home'),
      DSBottomNavItem(icon: Icons.search_outlined, activeIcon: Icons.search, label: 'Search'),
      DSBottomNavItem(icon: Icons.person_outlined, activeIcon: Icons.person, label: 'Profile'),
    ],
  ),
)
```

#### DSTabBar

```dart
DefaultTabController(
  length: 3,
  child: Scaffold(
    appBar: AppBar(
      bottom: DSTabBar(
        tabs: ['All', 'Active', 'Completed'],
      ),
    ),
    body: TabBarView(
      children: [
        AllItems(),
        ActiveItems(),
        CompletedItems(),
      ],
    ),
  ),
)
```

---

## 🛠 Layer 4: Utils

Helper utilities for common patterns.

### Context Extensions

```dart
// Quick access to theme
context.theme           // ThemeData
context.colors          // ColorScheme
context.textTheme       // TextTheme

// Screen info
context.screenWidth     // double
context.screenHeight    // double
context.screenSize      // Size

// Mode checks
context.isDarkMode      // bool
context.isKeyboardVisible  // bool

// Safe area
context.topPadding      // Status bar height
context.bottomPadding   // Bottom safe area

// Helpers
context.hideKeyboard()  // Dismiss keyboard
context.showSnackBar('Message')  // Quick snackbar
```

### Widget Extensions

```dart
// Padding
Text('Hello').padAll(16)
Text('Hello').padHorizontal(24)
Text('Hello').padVertical(8)
Text('Hello').padScreen  // Screen padding preset

// Visibility
widget.visible(isShown)    // Show/hide based on condition
widget.hidden(isHidden)    // Opposite of visible
widget.withOpacity(0.5)    // Apply opacity
```

### Spacing Extensions

```dart
// Quick SizedBox creation
16.horizontalSpace   // SizedBox(width: 16)
24.verticalSpace     // SizedBox(height: 24)
32.squareSpace       // SizedBox(width: 32, height: 32)

// Static gaps
SizedBox.vMd   // Vertical medium gap
SizedBox.hLg   // Horizontal large gap
```

### String Extensions

```dart
'hello'.capitalize        // 'Hello'
'hello world'.capitalizeWords  // 'Hello World'
'test@email.com'.isValidEmail  // true
'+1234567890'.isValidPhone     // true
```

### Responsive Utilities

```dart
// Device type detection
Responsive.isMobile(context)   // < 600px
Responsive.isTablet(context)   // 600-1024px
Responsive.isDesktop(context)  // > 1024px

// Responsive values
final columns = Responsive.value(
  context,
  mobile: 1,
  tablet: 2,
  desktop: 3,
);

// Responsive Builder
ResponsiveBuilder(
  mobile: MobileLayout(),
  tablet: TabletLayout(),
  desktop: DesktopLayout(),
)

// Responsive Grid
ResponsiveGrid(
  mobileColumns: 1,
  tabletColumns: 2,
  desktopColumns: 3,
  spacing: 16,
  children: items.map((item) => ItemCard(item)).toList(),
)

// Responsive Padding
ResponsivePadding(
  mobilePadding: EdgeInsets.all(16),
  tabletPadding: EdgeInsets.all(24),
  desktopPadding: EdgeInsets.all(32),
  child: MyContent(),
)

// Max Width Container
MaxWidthContainer(
  maxWidth: 1200,
  child: MyContent(),
)
```

### Breakpoints

```dart
Breakpoints.mobile   // 600
Breakpoints.tablet   // 1024
Breakpoints.desktop  // 1440
```

---

## 🎯 Customization Guide

### Step 1: Clone and Rename

```bash
# Clone the repository
git clone https://github.com/your-username/flutter-design-system.git my_app_design_system

# Update pubspec.yaml
name: my_app_design_system
```

### Step 2: Customize Colors

Edit `lib/tokens/colors.dart`:

```dart
abstract class AppColors {
  // Change these to your brand colors!
  static const Color primary = Color(0xFF YOUR_PRIMARY);
  static const Color secondary = Color(0xFF YOUR_SECONDARY);
  static const Color accent = Color(0xFF YOUR_ACCENT);
  // ...
}
```

### Step 3: Customize Typography

Edit `lib/tokens/typography.dart`:

```dart
class AppTypography {
  static const String _fontFamily = 'YourFont'; // Change font
  // Or use Google Fonts:
  // static TextStyle get bodyMedium => GoogleFonts.poppins(...)
}
```

### Step 4: Adjust Spacing/Radius (Optional)

Edit `lib/tokens/spacing.dart` and `lib/tokens/radius.dart` if your design uses different values.

### Step 5: Update Exports

Edit `lib/budgetwise_design_system.dart` (rename to `lib/my_app_design_system.dart`):

```dart
library my_app_design_system;

// All exports remain the same
export 'tokens/colors.dart';
// ...
```

---

## 📚 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `google_fonts` | ^6.1.0 | Custom typography |
| `flutter_svg` | ^2.0.9 | SVG asset support |
| `lucide_icons` | ^0.257.0 | Icon pack |
| `flutter_animate` | ^4.3.0 | Animations |
| `shimmer` | ^3.0.0 | Loading effects |
| `fl_chart` | ^0.66.0 | Charts (optional) |

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/new-component`)
3. Commit your changes (`git commit -m 'Add new component'`)
4. Push to the branch (`git push origin feature/new-component`)
5. Open a Pull Request

---

## 📋 New Project Checklist

When starting a new project with this design system:

- [ ] Clone/copy the package to your project
- [ ] Update `pubspec.yaml` package name
- [ ] Customize `AppColors` with brand colors
- [ ] Update font in `AppTypography`
- [ ] Adjust `AppSpacing` and `AppRadius` if needed
- [ ] Apply theme in `MaterialApp`
- [ ] Create additional project-specific components as needed
- [ ] Remove unused dependencies (e.g., `fl_chart` if not using charts)

---

## 📄 License

MIT License - feel free to use in personal and commercial projects.

---

## 🙏 Acknowledgments

Built with ❤️ using Flutter and Material Design 3 guidelines.

---

**Happy Coding! 🚀**
