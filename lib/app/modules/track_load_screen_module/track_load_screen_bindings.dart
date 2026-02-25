import 'package:cargopas_driver_v1/app/modules/track_load_screen_module/track_load_screen_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class TrackLoadScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TrackLoadScreenController());
  }
}
