import 'package:flutter/material.dart';
import '../../tokens/colors.dart';
import '../../tokens/shadows.dart';

/// Design System Bottom Navigation Bar
/// 
/// A styled bottom navigation with consistent design.
class DSBottomNav extends StatelessWidget {
  const DSBottomNav({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
    this.showLabels = true,
    this.showShadow = true,
  });

  final int currentIndex;
  final List<DSBottomNavItem> items;
  final ValueChanged<int> onTap;
  final bool showLabels;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: showShadow ? AppShadows.bottomNav : null,
      ),
      child: SafeArea(
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textTertiary,
          showSelectedLabels: showLabels,
          showUnselectedLabels: showLabels,
          items: items.map((item) => BottomNavigationBarItem(
            icon: Icon(item.icon),
            activeIcon: Icon(item.activeIcon ?? item.icon),
            label: item.label,
          )).toList(),
        ),
      ),
    );
  }
}

/// Bottom navigation item data
class DSBottomNavItem {
  const DSBottomNavItem({
    required this.icon,
    required this.label,
    this.activeIcon,
  });

  final IconData icon;
  final IconData? activeIcon;
  final String label;
}

/// Design System Tab Bar
class DSTabBar extends StatelessWidget {
  const DSTabBar({
    super.key,
    required this.tabs,
    this.controller,
    this.isScrollable = false,
  });

  final List<String> tabs;
  final TabController? controller;
  final bool isScrollable;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      isScrollable: isScrollable,
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.textSecondary,
      indicatorColor: AppColors.primary,
      indicatorWeight: 3,
      dividerColor: AppColors.border,
      tabs: tabs.map((label) => Tab(text: label)).toList(),
    );
  }
}
