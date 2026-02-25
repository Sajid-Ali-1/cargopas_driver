import 'package:cargopas_driver_v1/app/modules/security_screen_module/security_screen_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class SecurityScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SecurityScreenController());
  }
}
