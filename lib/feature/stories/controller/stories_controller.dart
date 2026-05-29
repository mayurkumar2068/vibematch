import 'package:get/get.dart';

class StoriesController extends GetxController {
  final paused = false.obs;

  void togglePause() => paused.toggle();
}
