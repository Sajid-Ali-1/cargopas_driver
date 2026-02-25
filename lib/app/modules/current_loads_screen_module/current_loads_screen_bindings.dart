import 'package:get/get.dart';

import 'current_loads_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class CurrentLoadsScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CurrentLoadsScreenController());
  }
}
