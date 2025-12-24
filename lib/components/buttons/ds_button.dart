import 'package:flutter/material.dart';
import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';

/// Design System Button Variants
enum DSButtonVariant { filled, outlined, text, tonal }

/// Design System Button Sizes
enum DSButtonSize { small, medium, large }

/// Design System Button
/// 
/// A flexible button component with multiple variants and sizes.
/// 
/// Usage:
/// ```dart
/// DSButton(
///   label: 'Click me',
///   onPressed: () {},
///   variant: DSButtonVariant.filled,
/// )
/// ```
class DSButton extends StatelessWidget {
  const DSButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = DSButtonVariant.filled,
    this.size = DSButtonSize.medium,
    this.icon,
    this.iconPosition = IconPosition.leading,
    this.isLoading = false,
    this.isEnabled = true,
    this.isFullWidth = false,
    this.color,
  });

  final String label;
  final VoidCallback? onPressed;
  final DSButtonVariant variant;
  final DSButtonSize size;
  final IconData? icon;
  final IconPosition iconPosition;
  final bool isLoading;
  final bool isEnabled;
  final bool isFullWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? AppColors.primary;
    final isDisabled = !isEnabled || isLoading;
    
    // Size configurations
    final EdgeInsets padding;
    final double iconSize;
    final TextStyle textStyle;
    
    switch (size) {
      case DSButtonSize.small:
        padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
        iconSize = 16;
        textStyle = Theme.of(context).textTheme.labelMedium!;
      case DSButtonSize.large:
        padding = const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
        iconSize = 24;
        textStyle = Theme.of(context).textTheme.labelLarge!;
      case DSButtonSize.medium:
      default:
        padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
        iconSize = 20;
        textStyle = Theme.of(context).textTheme.labelLarge!;
    }

    // Build button content
    Widget content = isLoading
        ? SizedBox(
            width: iconSize,
            height: iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                variant == DSButtonVariant.filled
                    ? AppColors.white
                    : effectiveColor,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null && iconPosition == IconPosition.leading) ...[
                Icon(icon, size: iconSize),
                SizedBox(width: AppSpacing.buttonGap),
              ],
              Text(label, style: textStyle),
              if (icon != null && iconPosition == IconPosition.trailing) ...[
                SizedBox(width: AppSpacing.buttonGap),
                Icon(icon, size: iconSize),
              ],
            ],
          );

    // Button style based on variant
    final ButtonStyle style;
    
    switch (variant) {
      case DSButtonVariant.outlined:
        style = OutlinedButton.styleFrom(
          foregroundColor: effectiveColor,
          padding: padding,
          side: BorderSide(
            color: isDisabled ? AppColors.border : effectiveColor,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
        );
        break;
      case DSButtonVariant.text:
        style = TextButton.styleFrom(
          foregroundColor: effectiveColor,
          padding: padding,
        );
        break;
      case DSButtonVariant.tonal:
        style = ElevatedButton.styleFrom(
          backgroundColor: effectiveColor.withOpacity(0.1),
          foregroundColor: effectiveColor,
          elevation: 0,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
        );
        break;
      case DSButtonVariant.filled:
      default:
        style = ElevatedButton.styleFrom(
          backgroundColor: effectiveColor,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: AppColors.border,
          disabledForegroundColor: AppColors.textDisabled,
          elevation: 0,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
        );
    }

    Widget button;
    
    switch (variant) {
      case DSButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: isDisabled ? null : onPressed,
          style: style,
          child: content,
        );
        break;
      case DSButtonVariant.text:
        button = TextButton(
          onPressed: isDisabled ? null : onPressed,
          style: style,
          child: content,
        );
        break;
      case DSButtonVariant.tonal:
      case DSButtonVariant.filled:
      default:
        button = ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          style: style,
          child: content,
        );
    }

    return isFullWidth 
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }
}

enum IconPosition { leading, trailing }
