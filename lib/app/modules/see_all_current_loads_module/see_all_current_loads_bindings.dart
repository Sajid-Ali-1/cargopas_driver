import 'package:cargopas_driver_v1/app/modules/see_all_current_loads_module/see_all_current_loads_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class SeeAllCurrentLoadsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SeeAllCurrentLoadsController());
  }
}
