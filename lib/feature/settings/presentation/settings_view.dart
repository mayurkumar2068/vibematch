import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/feature/settings/controller/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(8, 48, 24, 16),
            decoration: BoxDecoration(
              color: AppColors.card.withValues(alpha: 0.9),
              border: const Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
                const Text('Settings', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _ProfileSummary(),
                const SizedBox(height: 32),
                _Section(
                  title: 'Account',
                  items: [
                    _SettingItem(icon: Icons.person_outline, label: 'Edit Profile', onTap: () => Get.toNamed('${AppRoutes.profile}/me')),
                    _SettingItem(icon: Icons.workspace_premium, label: 'Upgrade to Premium', highlight: true, onTap: () => Get.toNamed(AppRoutes.premium)),
                    _SettingItem(icon: Icons.visibility_outlined, label: 'Privacy Settings', onTap: () {}),
                  ],
                ),
                _Section(
                  title: 'Preferences',
                  items: [
                    _SettingItem(icon: Icons.tune, label: 'Match Preferences', onTap: () {}),
                    _SettingItem(icon: Icons.location_on_outlined, label: 'Location Settings', onTap: () {}),
                    Obx(() => _SettingSwitch(
                          icon: Icons.notifications_outlined,
                          label: 'Notifications',
                          value: controller.notificationsEnabled.value,
                          onChanged: controller.toggleNotifications,
                        )),
                  ],
                ),
                _Section(
                  title: 'Safety & Privacy',
                  items: [
                    _SettingItem(icon: Icons.shield_outlined, label: 'Blocked Users', onTap: () {}),
                    _SettingItem(icon: Icons.lock_outline, label: 'Account Security', onTap: () {}),
                    _SettingItem(icon: Icons.favorite_border, label: 'Data & Privacy', onTap: () {}),
                  ],
                ),
                _Section(
                  title: 'Support',
                  items: [
                    _SettingItem(icon: Icons.help_outline, label: 'Help & Support', onTap: () {}),
                    _SettingItem(icon: Icons.logout, label: 'Log Out', danger: true, onTap: () => Get.offAllNamed(AppRoutes.login)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed('${AppRoutes.profile}/me'),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.1), AppColors.secondary.withValues(alpha: 0.1)]),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Row(
          children: [
            Text('💝', style: TextStyle(fontSize: 40)),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('You', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text('View and edit your profile', style: TextStyle(color: AppColors.mutedForeground, fontSize: 14)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.mutedForeground),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.items});
  final String title;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 12),
          child: Text(title, style: const TextStyle(fontSize: 13, color: AppColors.mutedForeground, fontWeight: FontWeight.w600)),
        ),
        ...items,
        const SizedBox(height: 24),
      ],
    );
  }
}

class _SettingItem extends StatelessWidget {
  const _SettingItem({required this.icon, required this.label, required this.onTap, this.highlight = false, this.danger = false});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool highlight;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: highlight
            ? AppColors.primary.withValues(alpha: 0.05)
            : AppColors.card,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(
                color: highlight ? AppColors.primary.withValues(alpha: 0.2) : AppColors.border,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: highlight ? AppColors.primaryGradient : null,
                    color: highlight ? null : (danger ? AppColors.destructive.withValues(alpha: 0.1) : AppColors.muted),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: highlight ? Colors.white : (danger ? AppColors.destructive : AppColors.foreground), size: 22),
                ),
                const SizedBox(width: 16),
                Expanded(child: Text(label, style: TextStyle(color: danger ? AppColors.destructive : AppColors.foreground, fontWeight: FontWeight.w500))),
                const Icon(Icons.chevron_right, color: AppColors.mutedForeground),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingSwitch extends StatelessWidget {
  const _SettingSwitch({required this.icon, required this.label, required this.value, required this.onChanged});
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: AppColors.muted, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500))),
          Switch(value: value, onChanged: onChanged, activeColor: AppColors.primary),
        ],
      ),
    );
  }
}
