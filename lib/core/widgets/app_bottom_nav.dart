import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/theme/app_colors.dart';

enum BottomNavTab { discover, matches, reels, chats, profile }

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.current});

  final BottomNavTab current;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card.withValues(alpha: 0.9),
        border: const Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(icon: Icons.local_fire_department, label: 'Discover', active: current == BottomNavTab.discover, onTap: () => Get.offNamed(AppRoutes.home)),
              _NavItem(icon: Icons.favorite_border, label: 'Matches', active: current == BottomNavTab.matches, onTap: () => Get.toNamed(AppRoutes.swipe)),
              _NavItem(icon: Icons.auto_awesome, label: 'Reels', active: current == BottomNavTab.reels, onTap: () => Get.toNamed(AppRoutes.reels)),
              _NavItem(icon: Icons.chat_bubble_outline, label: 'Chats', active: current == BottomNavTab.chats, badge: true, onTap: () => Get.toNamed('${AppRoutes.chat}/1')),
              _NavItem(icon: Icons.person_outline, label: 'Profile', active: current == BottomNavTab.profile, onTap: () => Get.toNamed('${AppRoutes.profile}/me')),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.icon, required this.label, required this.active, required this.onTap, this.badge = false});
  final IconData icon;
  final String label;
  final bool active;
  final bool badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.primary : AppColors.mutedForeground;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color, size: 26),
                const SizedBox(height: 4),
                Text(label, style: TextStyle(fontSize: 11, color: color)),
              ],
            ),
            if (badge)
              Positioned(
                top: 0,
                right: 0,
                child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle)),
              ),
          ],
        ),
      ),
    );
  }
}
