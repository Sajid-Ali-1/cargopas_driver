import 'package:cargopas_driver_v1/app/modules/my_app_module/my_app_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyAppBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyAppController());
  }
}
