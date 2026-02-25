import 'package:cargopas_driver_v1/app/modules/company_sign_up_module/company_sign_up_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class CompanySignUpBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CompanySignUpController());
  }
}
