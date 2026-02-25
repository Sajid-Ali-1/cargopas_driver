import 'package:cargopas_driver_v1/app/modules/assign_driver_module/assign_driver_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class AssignDriverBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AssignDriverController());
  }
}
