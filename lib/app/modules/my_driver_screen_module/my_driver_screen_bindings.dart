import 'package:get/get.dart';

import 'my_driver_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyDriverScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyDriverScreenController());
  }
}
