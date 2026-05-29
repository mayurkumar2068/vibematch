import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/feature/stories/controller/stories_controller.dart';

class StoriesView extends GetView<StoriesController> {
  const StoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.6), AppColors.secondary.withValues(alpha: 0.6), AppColors.accent.withValues(alpha: 0.6)]),
            ),
            child: const Center(child: Text('🌟', style: TextStyle(fontSize: 96))),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: List.generate(3, (i) {
                      return Expanded(
                        child: Container(
                          height: 3,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(color: Colors.white30, borderRadius: BorderRadius.circular(2)),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: i == 0 ? 0.45 : i < 1 ? 1 : 0,
                            child: Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(2))),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.4), AppColors.secondary.withValues(alpha: 0.4)]),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white24),
                            ),
                            child: const Center(child: Text('💝', style: TextStyle(fontSize: 20))),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Emma', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                              Text('2 hours ago', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Obx(() => IconButton(
                                onPressed: controller.togglePause,
                                icon: Icon(controller.paused.value ? Icons.play_arrow : Icons.pause, color: Colors.white),
                                style: IconButton.styleFrom(backgroundColor: Colors.white10),
                              )),
                          IconButton(
                            onPressed: Get.back,
                            icon: const Icon(Icons.close, color: Colors.white),
                            style: IconButton.styleFrom(backgroundColor: Colors.white10),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Positioned(bottom: 120, left: 0, right: 0, child: Text('Exploring new adventures ✨', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 18))),
          Positioned(
            bottom: 32,
            left: 16,
            right: 16,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Reply to Emma...',
                      hintStyle: const TextStyle(color: Colors.white60),
                      filled: true,
                      fillColor: Colors.white10,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: const BorderSide(color: Colors.white24)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border, color: Colors.white), style: IconButton.styleFrom(backgroundColor: Colors.white10)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.send, color: Colors.white), style: IconButton.styleFrom(backgroundColor: Colors.white10)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
