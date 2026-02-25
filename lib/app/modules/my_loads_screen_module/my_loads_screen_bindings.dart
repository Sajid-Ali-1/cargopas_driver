import 'package:get/get.dart';

import 'my_loads_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyLoadsScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyLoadsScreenController());
  }
}
