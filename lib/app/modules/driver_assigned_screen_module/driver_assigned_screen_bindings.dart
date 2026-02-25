import 'package:get/get.dart';

import 'driver_assigned_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class DriverAssignedScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DriverAssignedScreenController());
  }
}
