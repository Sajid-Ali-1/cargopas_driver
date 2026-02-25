import 'package:cargopas_driver_v1/app/modules/help_center_screen_module/help_center_screen_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class HelpCenterScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HelpCenterScreenController());
  }
}
