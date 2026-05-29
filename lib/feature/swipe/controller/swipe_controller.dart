import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/data/mock_data.dart';

class SwipeController extends GetxController {
  final currentIndex = 0.obs;

  MatchProfile get currentProfile => MockData.matches[currentIndex.value];

  void swipe() {
    if (currentIndex.value < MockData.matches.length - 1) {
      currentIndex.value++;
    } else {
      Get.offNamed(AppRoutes.home);
    }
  }
}
