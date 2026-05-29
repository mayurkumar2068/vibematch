import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/data/mock_data.dart';

class OnboardingController extends GetxController {
  final currentSlide = 0.obs;

  bool get isLast => currentSlide.value == MockData.onboardingSlides.length - 1;

  void next() {
    if (!isLast) {
      currentSlide.value++;
    } else {
      Get.offNamed(AppRoutes.login);
    }
  }

  void prev() {
    if (currentSlide.value > 0) currentSlide.value--;
  }

  void skip() => Get.offNamed(AppRoutes.login);
}
