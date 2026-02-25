import 'package:cargopas_driver_v1/app/modules/requested_load_detail_module/requested_load_detail_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class RequestedLoadDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RequestedLoadDetailController());
  }
}
