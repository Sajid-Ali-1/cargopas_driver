import 'package:cargopas_driver_v1/app/modules/terms_and_conditions_module/terms_and_conditions_controller.dart';
import 'package:get/get.dart';

class TermsAndConditionsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TermsAndConditionsController());
  }
}
