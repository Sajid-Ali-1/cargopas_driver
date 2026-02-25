import 'package:cargopas_driver_v1/app/modules/withdraw_screen_module/withdraw_screen_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class WithdrawScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WithdrawScreenController());
  }
}
