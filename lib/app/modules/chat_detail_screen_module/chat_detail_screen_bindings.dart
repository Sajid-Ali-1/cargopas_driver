import 'package:get/get.dart';

import 'chat_detail_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ChatDetailScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatDetailScreenController());
  }
}
