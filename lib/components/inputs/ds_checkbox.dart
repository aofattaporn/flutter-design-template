import 'package:flutter/material.dart';
import '../../tokens/colors.dart';
import '../../tokens/typography.dart';

/// Design System Checkbox
/// 
/// A styled checkbox with optional label.
class DSCheckbox extends StatelessWidget {
  const DSCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.isEnabled = true,
  });

  final bool value;
  final ValueChanged<bool?>? onChanged;
  final String? label;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final checkbox = Checkbox(
      value: value,
      onChanged: isEnabled ? onChanged : null,
      activeColor: AppColors.primary,
      checkColor: AppColors.white,
      side: BorderSide(
        color: isEnabled ? AppColors.border : AppColors.borderLight,
        width: 2,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    );

    if (label == null) return checkbox;

    return InkWell(
      onTap: isEnabled ? () => onChanged?.call(!value) : null,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            checkbox,
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label!,
                style: AppTypography.bodyMedium.copyWith(
                  color: isEnabled ? AppColors.textPrimary : AppColors.textDisabled,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Design System Switch
/// 
/// A styled toggle switch with optional label.
class DSSwitch extends StatelessWidget {
  const DSSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.subtitle,
    this.isEnabled = true,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? subtitle;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final switchWidget = Switch(
      value: value,
      onChanged: isEnabled ? onChanged : null,
      activeColor: AppColors.primary,
      activeTrackColor: AppColors.primary.withOpacity(0.5),
      inactiveThumbColor: AppColors.grey,
      inactiveTrackColor: AppColors.border,
    );

    if (label == null) return switchWidget;

    return InkWell(
      onTap: isEnabled ? () => onChanged?.call(!value) : null,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label!,
                    style: AppTypography.bodyMedium.copyWith(
                      color: isEnabled ? AppColors.textPrimary : AppColors.textDisabled,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            switchWidget,
          ],
        ),
      ),
    );
  }
}
