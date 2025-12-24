import 'package:flutter/material.dart';
import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/typography.dart';

/// Design System Snackbar Variants
enum DSSnackbarVariant { info, success, warning, error }

/// Show a styled snackbar
void showDSSnackbar(
  BuildContext context, {
  required String message,
  DSSnackbarVariant variant = DSSnackbarVariant.info,
  String? actionLabel,
  VoidCallback? onAction,
  Duration duration = const Duration(seconds: 4),
}) {
  final Color backgroundColor;
  final Color textColor;
  final IconData icon;

  switch (variant) {
    case DSSnackbarVariant.success:
      backgroundColor = AppColors.success;
      textColor = AppColors.white;
      icon = Icons.check_circle_outline;
      break;
    case DSSnackbarVariant.warning:
      backgroundColor = AppColors.warning;
      textColor = AppColors.dark;
      icon = Icons.warning_amber_outlined;
      break;
    case DSSnackbarVariant.error:
      backgroundColor = AppColors.error;
      textColor = AppColors.white;
      icon = Icons.error_outline;
      break;
    case DSSnackbarVariant.info:
    default:
      backgroundColor = AppColors.dark;
      textColor = AppColors.white;
      icon = Icons.info_outline;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(icon, color: textColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: AppTypography.bodyMedium.copyWith(color: textColor),
            ),
          ),
        ],
      ),
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      duration: duration,
      action: actionLabel != null
          ? SnackBarAction(
              label: actionLabel,
              textColor: textColor,
              onPressed: onAction ?? () {},
            )
          : null,
    ),
  );
}

/// Toast-style notification (simpler than snackbar)
void showDSToast(
  BuildContext context, {
  required String message,
  Duration duration = const Duration(seconds: 2),
}) {
  final overlay = Overlay.of(context);
  final overlayEntry = OverlayEntry(
    builder: (context) => _ToastWidget(message: message),
  );

  overlay.insert(overlayEntry);
  Future.delayed(duration, () => overlayEntry.remove());
}

class _ToastWidget extends StatefulWidget {
  const _ToastWidget({required this.message});
  final String message;

  @override
  State<_ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<_ToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 100,
      left: 0,
      right: 0,
      child: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.dark.withOpacity(0.9),
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Text(
                widget.message,
                style: AppTypography.bodyMedium.copyWith(color: AppColors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
