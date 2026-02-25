import 'package:cargopas_driver_v1/app/modules/onboarding_screen_module/onboarding_screen_controller.dart';
import 'package:get/get.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class OnboardingScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OnboardingScreenController());
  }
}
