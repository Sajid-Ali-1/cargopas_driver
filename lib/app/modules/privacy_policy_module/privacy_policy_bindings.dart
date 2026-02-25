import 'package:cargopas_driver_v1/app/modules/privacy_policy_module/privacy_policy_controller.dart';
import 'package:get/get.dart';

class PrivacyPolicyBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PrivacyPolicyController());
  }
}
