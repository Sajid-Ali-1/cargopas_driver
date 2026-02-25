import 'package:get/get.dart';

import 'notification_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class NotificationScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationScreenController());
  }
}
