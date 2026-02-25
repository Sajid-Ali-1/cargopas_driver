import 'package:get/get.dart';

import 'my_trucks_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyTrucksScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyTrucksScreenController());
  }
}
