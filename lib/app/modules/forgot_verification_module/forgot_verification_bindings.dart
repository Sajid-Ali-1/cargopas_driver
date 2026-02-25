import 'package:get/get.dart';

import 'forgot_verification_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ForgotVerificationBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ForgotVerificationController());
  }
}
