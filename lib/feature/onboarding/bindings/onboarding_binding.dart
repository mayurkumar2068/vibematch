import 'package:get/get.dart';
import 'package:vibematch/feature/onboarding/controller/onboarding_controller.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<OnboardingController>()) {
      Get.put(OnboardingController());
    }
  }
}
