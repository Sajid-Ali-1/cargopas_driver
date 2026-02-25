import 'package:cargopas_driver_v1/app/modules/preferences_screen_module/preferences_screen_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class PreferencesScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PreferencesScreenController());
  }
}
