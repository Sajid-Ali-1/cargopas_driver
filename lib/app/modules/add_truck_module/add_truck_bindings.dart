import 'package:cargopas_driver_v1/app/modules/add_truck_module/add_truck_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class AddTruckBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddTruckController());
  }
}
