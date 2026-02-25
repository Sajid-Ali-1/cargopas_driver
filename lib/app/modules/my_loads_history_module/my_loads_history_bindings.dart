import 'package:cargopas_driver_v1/app/modules/my_loads_history_module/my_loads_history_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyLoadsHistoryBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyLoadsHistoryController());
  }
}
