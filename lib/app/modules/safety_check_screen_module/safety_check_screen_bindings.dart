import 'package:get/get.dart';

import 'safety_check_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class SafetyCheckScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SafetyCheckScreenController());
  }
}
