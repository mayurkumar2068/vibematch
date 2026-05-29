import 'package:get/get.dart';

class PremiumController extends GetxController {
  final selectedPlan = 1.obs;

  void selectPlan(int index) => selectedPlan.value = index;
}
