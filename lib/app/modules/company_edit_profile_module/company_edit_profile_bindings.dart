import 'package:get/get.dart';

import 'company_edit_profile_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class CompanyEditProfileBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CompanyEditProfileController());
  }
}
