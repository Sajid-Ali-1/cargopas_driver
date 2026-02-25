import 'package:cargopas_driver_v1/app/modules/sign_up_form_module/sign_up_form_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class SignUpFormBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpFormController());
  }
}
