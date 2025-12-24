import 'package:flutter/material.dart';
import '../../tokens/colors.dart';
import '../../tokens/shadows.dart';

/// Design System App Bar
/// 
/// A styled app bar with consistent design.
class DSAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DSAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor,
    this.elevation,
    this.showShadow = false,
    this.automaticallyImplyLeading = true,
  });

  final String? title;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final Color? backgroundColor;
  final double? elevation;
  final bool showShadow;
  final bool automaticallyImplyLeading;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        boxShadow: showShadow ? AppShadows.appBar : null,
      ),
      child: AppBar(
        title: titleWidget ?? (title != null ? Text(title!) : null),
        leading: leading,
        actions: actions,
        centerTitle: centerTitle,
        backgroundColor: Colors.transparent,
        elevation: elevation ?? 0,
        automaticallyImplyLeading: automaticallyImplyLeading,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}

/// Design System SliverAppBar for scrollable content
class DSSliverAppBar extends StatelessWidget {
  const DSSliverAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.expandedHeight = 120,
    this.flexibleSpace,
    this.pinned = true,
    this.floating = false,
    this.snap = false,
  });

  final String? title;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget>? actions;
  final double expandedHeight;
  final Widget? flexibleSpace;
  final bool pinned;
  final bool floating;
  final bool snap;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      title: titleWidget ?? (title != null ? Text(title!) : null),
      leading: leading,
      actions: actions,
      expandedHeight: expandedHeight,
      flexibleSpace: flexibleSpace,
      pinned: pinned,
      floating: floating,
      snap: snap,
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
    );
  }
}
