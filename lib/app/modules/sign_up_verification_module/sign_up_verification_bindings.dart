import 'package:cargopas_driver_v1/app/modules/sign_up_verification_module/sign_up_verification_controller.dart';
import 'package:get/get.dart';

class SignUpVerificationBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpVerificationController());
  }
}
