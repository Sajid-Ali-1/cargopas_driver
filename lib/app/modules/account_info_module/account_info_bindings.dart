import 'package:get/get.dart';

import 'account_info_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class AccountInfoBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AccountInfoController());
  }
}
