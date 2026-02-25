import 'package:cargopas_driver_v1/app/modules/my_upcoming_loads_module/my_upcoming_loads_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyUpcomingLoadsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyUpcomingLoadsController());
  }
}
