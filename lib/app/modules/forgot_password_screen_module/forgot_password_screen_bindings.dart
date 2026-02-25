import 'package:get/get.dart';

import 'forgot_password_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ForgotPasswordScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ForgotPasswordScreenController());
  }
}
