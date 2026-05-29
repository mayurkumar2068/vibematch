import 'package:get/get.dart';

class AiAssistantController extends GetxController {
  final activeTab = 0.obs;

  void selectTab(int index) => activeTab.value = index;
}
