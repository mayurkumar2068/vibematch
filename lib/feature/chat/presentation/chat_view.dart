import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/feature/chat/controller/chat_controller.dart';

class ChatView extends GetView<ChatController> {
  const ChatView({super.key});

  static const _messages = [
    (text: "Hey! I loved your travel photos 📸", me: false, time: '10:30 AM'),
    (text: "Thanks! Have you been to Bali?", me: true, time: '10:32 AM'),
    (text: "Not yet, but it's on my bucket list! 🏝️", me: false, time: '10:33 AM'),
    (text: "You should definitely go! The sunsets are incredible", me: true, time: '10:35 AM'),
    (text: "I'm planning a trip next month actually!", me: false, time: '10:36 AM'),
  ];

  static const _aiSuggestions = [
    "That sounds amazing! What's your favorite travel destination?",
    "I'd love to hear more about your photography!",
    "We should grab coffee and chat about travel stories ☕",
  ];

  @override
  Widget build(BuildContext context) {
    final chatId = Get.parameters['chatId'] ?? '1';
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(8, 48, 16, 16),
            decoration: const BoxDecoration(color: AppColors.card, border: Border(bottom: BorderSide(color: AppColors.border))),
            child: Row(
              children: [
                IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
                GestureDetector(
                  onTap: () => Get.toNamed('${AppRoutes.profile}/$chatId'),
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.2), AppColors.secondary.withValues(alpha: 0.2)]),
                              shape: BoxShape.circle,
                            ),
                            child: const Center(child: Text('💝', style: TextStyle(fontSize: 22))),
                          ),
                          Positioned(bottom: 0, right: 0, child: Container(width: 12, height: 12, decoration: BoxDecoration(color: AppColors.success, shape: BoxShape.circle, border: Border.all(color: AppColors.card, width: 2)))),
                        ],
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Emma', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('Online', style: TextStyle(fontSize: 12, color: AppColors.success)),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.phone_outlined)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.videocam_outlined)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Center(child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: AppColors.muted, borderRadius: BorderRadius.circular(20)),
                  child: const Text('Today', style: TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
                )),
                const SizedBox(height: 16),
                ..._messages.map((m) => _Bubble(text: m.text, isMe: m.me, time: m.time)),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20), bottomRight: Radius.circular(20), bottomLeft: Radius.circular(4))),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(3, (i) => Container(
                        margin: EdgeInsets.only(right: i < 2 ? 4 : 0),
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(color: AppColors.mutedForeground, shape: BoxShape.circle),
                      )),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Obx(() {
            if (!controller.showAi.value) return const SizedBox.shrink();
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.1), AppColors.secondary.withValues(alpha: 0.1)]),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [Icon(Icons.auto_awesome, color: AppColors.primary, size: 18), SizedBox(width: 8), Text('AI Suggestions', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600))]),
                  const SizedBox(height: 12),
                  ..._aiSuggestions.map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () => controller.applySuggestion(s),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(12)),
                        child: Text(s, style: const TextStyle(fontSize: 14)),
                      ),
                    ),
                  )),
                ],
              ),
            );
          }),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(color: AppColors.card, border: Border(top: BorderSide(color: AppColors.border))),
            child: Row(
              children: [
                Obx(() => IconButton(
                      onPressed: controller.toggleAi,
                      icon: Icon(Icons.auto_awesome, color: controller.showAi.value ? AppColors.primary : AppColors.mutedForeground),
                      style: IconButton.styleFrom(backgroundColor: controller.showAi.value ? AppColors.primary.withValues(alpha: 0.2) : null),
                    )),
                Expanded(
                  child: TextField(
                    controller: controller.messageController,
                    onChanged: controller.onMessageChanged,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      filled: true,
                      fillColor: AppColors.background,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.border)),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.emoji_emotions_outlined), onPressed: () {}),
                          IconButton(icon: const Icon(Icons.image_outlined), onPressed: () {}),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Obx(() => controller.hasMessage.value
                    ? Container(
                        decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)),
                        child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: controller.sendMessage),
                      )
                    : IconButton(onPressed: () {}, icon: const Icon(Icons.mic_none))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.text, required this.isMe, required this.time});
  final String text;
  final bool isMe;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                gradient: isMe ? AppColors.primaryGradient : null,
                color: isMe ? null : AppColors.card,
                border: isMe ? null : Border.all(color: AppColors.border),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isMe ? 20 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 20),
                ),
              ),
              child: Text(text, style: TextStyle(color: isMe ? Colors.white : AppColors.foreground)),
            ),
            const SizedBox(height: 4),
            Text(time, style: const TextStyle(fontSize: 11, color: AppColors.mutedForeground)),
          ],
        ),
      ),
    );
  }
}
