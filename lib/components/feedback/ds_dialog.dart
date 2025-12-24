import 'package:flutter/material.dart';
import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../buttons/ds_button.dart';

/// Show a styled dialog
Future<T?> showDSDialog<T>({
  required BuildContext context,
  required String title,
  String? message,
  Widget? content,
  String? confirmLabel,
  String? cancelLabel,
  VoidCallback? onConfirm,
  VoidCallback? onCancel,
  bool isDismissible = true,
  bool isDestructive = false,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: isDismissible,
    builder: (context) => DSDialog(
      title: title,
      message: message,
      content: content,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      onConfirm: onConfirm,
      onCancel: onCancel,
      isDestructive: isDestructive,
    ),
  );
}

/// Design System Dialog Widget
class DSDialog extends StatelessWidget {
  const DSDialog({
    super.key,
    required this.title,
    this.message,
    this.content,
    this.confirmLabel,
    this.cancelLabel,
    this.onConfirm,
    this.onCancel,
    this.isDestructive = false,
  });

  final String title;
  final String? message;
  final Widget? content;
  final String? confirmLabel;
  final String? cancelLabel;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.modal),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            
            // Message or Content
            if (message != null || content != null) ...[
              const SizedBox(height: AppSpacing.md),
              if (message != null)
                Text(
                  message!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              if (content != null) content!,
            ],
            
            // Actions
            if (confirmLabel != null || cancelLabel != null) ...[
              const SizedBox(height: AppSpacing.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (cancelLabel != null) ...[
                    DSButton(
                      label: cancelLabel!,
                      variant: DSButtonVariant.text,
                      onPressed: () {
                        onCancel?.call();
                        Navigator.of(context).pop(false);
                      },
                    ),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  if (confirmLabel != null)
                    DSButton(
                      label: confirmLabel!,
                      variant: DSButtonVariant.filled,
                      color: isDestructive ? AppColors.error : null,
                      onPressed: () {
                        onConfirm?.call();
                        Navigator.of(context).pop(true);
                      },
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Show confirmation dialog
Future<bool> showDSConfirmDialog({
  required BuildContext context,
  required String title,
  String? message,
  String confirmLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  bool isDestructive = false,
}) async {
  final result = await showDSDialog<bool>(
    context: context,
    title: title,
    message: message,
    confirmLabel: confirmLabel,
    cancelLabel: cancelLabel,
    isDestructive: isDestructive,
  );
  return result ?? false;
}
