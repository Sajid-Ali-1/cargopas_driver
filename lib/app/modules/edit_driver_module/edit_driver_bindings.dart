import 'package:get/get.dart';

import 'edit_driver_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class EditDriverBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditDriverController());
  }
}
