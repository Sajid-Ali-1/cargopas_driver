import 'package:cargopas_driver_v1/app/modules/reset_password_screen_module/reset_password_screen_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ResetPasswordScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ResetPasswordScreenController());
  }
}
