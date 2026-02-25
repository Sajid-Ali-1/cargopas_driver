import 'package:get/get.dart';

import 'chat_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ChatScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatScreenController());
  }
}
