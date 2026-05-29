import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';

class ProfileSetupController extends GetxController {
  final step = 1.obs;
  final photos = <int>[].obs;
  final selectedInterests = <String>[].obs;
  final bioController = TextEditingController();

  bool get canContinue {
    if (step.value == 1) return photos.length >= 2;
    if (step.value == 2) return selectedInterests.length >= 5;
    return true;
  }

  void addPhoto() {
    if (photos.length < 6) photos.add(photos.length + 1);
  }

  void removePhoto(int index) => photos.removeAt(index);

  void toggleInterest(String interest) {
    if (selectedInterests.contains(interest)) {
      selectedInterests.remove(interest);
    } else if (selectedInterests.length < 10) {
      selectedInterests.add(interest);
    }
  }

  void continueSetup() {
    if (step.value < 3) {
      step.value++;
    } else {
      Get.offAllNamed(AppRoutes.home);
    }
  }

  @override
  void onClose() {
    bioController.dispose();
    super.onClose();
  }
}
