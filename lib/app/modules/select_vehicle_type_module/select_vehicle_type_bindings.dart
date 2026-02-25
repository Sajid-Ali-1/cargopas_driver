import 'package:cargopas_driver_v1/app/modules/select_vehicle_type_module/select_vehicle_type_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class SelectVehicleTypeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SelectVehicleTypeController());
  }
}
