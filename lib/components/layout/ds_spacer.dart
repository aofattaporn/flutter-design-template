import 'package:flutter/material.dart';
import '../../tokens/spacing.dart';

/// Design System Spacer
/// 
/// Convenient spacing widgets using design tokens.
class DSGap extends StatelessWidget {
  const DSGap.xxs({super.key}) : size = AppSpacing.xxs, axis = null;
  const DSGap.xs({super.key}) : size = AppSpacing.xs, axis = null;
  const DSGap.sm({super.key}) : size = AppSpacing.sm, axis = null;
  const DSGap.md({super.key}) : size = AppSpacing.md, axis = null;
  const DSGap.lg({super.key}) : size = AppSpacing.lg, axis = null;
  const DSGap.xl({super.key}) : size = AppSpacing.xl, axis = null;
  const DSGap.xxl({super.key}) : size = AppSpacing.xxl, axis = null;
  
  const DSGap({super.key, required this.size}) : axis = null;
  const DSGap.vertical({super.key, required this.size}) : axis = Axis.vertical;
  const DSGap.horizontal({super.key, required this.size}) : axis = Axis.horizontal;

  final double size;
  final Axis? axis;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: axis == Axis.vertical ? 0 : size,
      height: axis == Axis.horizontal ? 0 : size,
    );
  }
}

/// Flexible gap that expands in a Flex container
class DSExpandedGap extends StatelessWidget {
  const DSExpandedGap({super.key, this.flex = 1});
  
  final int flex;

  @override
  Widget build(BuildContext context) {
    return Spacer(flex: flex);
  }
}

/// Padding wrapper using design tokens
class DSPadding extends StatelessWidget {
  const DSPadding({
    super.key,
    required this.child,
    this.all,
    this.horizontal,
    this.vertical,
    this.left,
    this.top,
    this.right,
    this.bottom,
  });

  final Widget child;
  final double? all;
  final double? horizontal;
  final double? vertical;
  final double? left;
  final double? top;
  final double? right;
  final double? bottom;

  /// Screen padding preset
  const DSPadding.screen({super.key, required this.child})
      : all = null,
        horizontal = AppSpacing.screenPadding,
        vertical = AppSpacing.md,
        left = null,
        top = null,
        right = null,
        bottom = null;

  /// Card padding preset
  const DSPadding.card({super.key, required this.child})
      : all = AppSpacing.cardPadding,
        horizontal = null,
        vertical = null,
        left = null,
        top = null,
        right = null,
        bottom = null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: left ?? horizontal ?? all ?? 0,
        top: top ?? vertical ?? all ?? 0,
        right: right ?? horizontal ?? all ?? 0,
        bottom: bottom ?? vertical ?? all ?? 0,
      ),
      child: child,
    );
  }
}
