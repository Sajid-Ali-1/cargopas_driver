import 'package:cargopas_driver_v1/app/modules/add_driver_module/add_driver_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class AddDriverBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddDriverController());
  }
}
