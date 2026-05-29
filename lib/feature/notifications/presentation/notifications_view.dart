import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/theme/app_colors.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  static const _notifications = [
    (type: 'like', user: 'Emma', message: 'liked your profile', time: '2m ago', unread: true),
    (type: 'match', user: 'Sophia', message: "It's a match! Start chatting", time: '1h ago', unread: true),
    (type: 'message', user: 'Olivia', message: 'sent you a message', time: '3h ago', unread: false),
    (type: 'ai', user: 'AI Assistant', message: 'has new tips for you', time: '5h ago', unread: false),
    (type: 'like', user: 'Ava', message: 'liked your profile', time: '1d ago', unread: false),
  ];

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
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
                    const Expanded(child: Text('Notifications', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
                    TextButton(onPressed: () {}, child: const Text('Mark all read')),
                  ],
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(label: 'All', active: true),
                      _FilterChip(label: 'Likes'),
                      _FilterChip(label: 'Messages'),
                      _FilterChip(label: 'Matches'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: _notifications.length,
              itemBuilder: (context, i) {
                final n = _notifications[i];
                return _NotificationTile(
                  type: n.type,
                  user: n.user,
                  message: n.message,
                  time: n.time,
                  unread: n.unread,
                  onTap: () {
                    if (n.type == 'message' || n.type == 'match') {
                      Get.toNamed('${AppRoutes.chat}/1');
                    } else if (n.type == 'like') {
                      Get.toNamed('${AppRoutes.profile}/1');
                    } else if (n.type == 'ai') {
                      Get.toNamed(AppRoutes.aiAssistant);
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.active = false});
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: active ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: TextStyle(color: active ? Colors.white : AppColors.mutedForeground, fontSize: 14)),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.type, required this.user, required this.message, required this.time, required this.unread, required this.onTap});
  final String type;
  final String user;
  final String message;
  final String time;
  final bool unread;
  final VoidCallback onTap;

  IconData get _icon {
    switch (type) {
      case 'like': return Icons.favorite;
      case 'match': return Icons.auto_awesome;
      case 'message': return Icons.chat_bubble_outline;
      default: return Icons.star;
    }
  }

  Color get _iconColor {
    switch (type) {
      case 'like': return AppColors.secondary;
      case 'message': return AppColors.accent;
      default: return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: unread ? AppColors.primary.withValues(alpha: 0.05) : AppColors.card,
          border: Border.all(color: unread ? AppColors.primary.withValues(alpha: 0.2) : AppColors.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: _iconColor.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(_icon, color: _iconColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(TextSpan(children: [
                    TextSpan(text: user, style: TextStyle(fontWeight: unread ? FontWeight.bold : FontWeight.normal)),
                    TextSpan(text: ' $message'),
                  ])),
                  const SizedBox(height: 4),
                  Text(time, style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
                ],
              ),
            ),
            if (unread) Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
          ],
        ),
      ),
    );
  }
}
