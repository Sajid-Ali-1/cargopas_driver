import 'package:get/get.dart';

import 'edit_truck_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class EditTruckBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditTruckController());
  }
}
