import 'package:flutter/material.dart';
import '../../tokens/colors.dart';
import '../../tokens/spacing.dart';

/// Design System Divider
/// 
/// A styled divider with optional label.
class DSDivider extends StatelessWidget {
  const DSDivider({
    super.key,
    this.label,
    this.color,
    this.thickness = 1,
    this.indent = 0,
    this.endIndent = 0,
  });

  final String? label;
  final Color? color;
  final double thickness;
  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) {
    if (label == null) {
      return Divider(
        color: color ?? AppColors.border,
        thickness: thickness,
        indent: indent,
        endIndent: endIndent,
      );
    }

    return Row(
      children: [
        Expanded(
          child: Divider(
            color: color ?? AppColors.border,
            thickness: thickness,
            indent: indent,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            label!,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: color ?? AppColors.border,
            thickness: thickness,
            endIndent: endIndent,
          ),
        ),
      ],
    );
  }
}

/// Vertical divider
class DSVerticalDivider extends StatelessWidget {
  const DSVerticalDivider({
    super.key,
    this.color,
    this.thickness = 1,
    this.width = 16,
    this.indent = 0,
    this.endIndent = 0,
  });

  final Color? color;
  final double thickness;
  final double width;
  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) {
    return VerticalDivider(
      color: color ?? AppColors.border,
      thickness: thickness,
      width: width,
      indent: indent,
      endIndent: endIndent,
    );
  }
}
