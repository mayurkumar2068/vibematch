import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final showAi = false.obs;
  final hasMessage = false.obs;
  final messageController = TextEditingController();

  void toggleAi() => showAi.toggle();

  void applySuggestion(String text) {
    messageController.text = text;
    hasMessage.value = true;
    showAi.value = false;
  }

  void onMessageChanged(String value) => hasMessage.value = value.trim().isNotEmpty;

  void sendMessage() {
    messageController.clear();
    hasMessage.value = false;
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
