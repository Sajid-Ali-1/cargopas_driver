import 'package:get/get.dart';

import 'load_detail_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class LoadDetailScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoadDetailScreenController());
  }
}
