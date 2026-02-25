import 'package:get/get.dart';

import 'add_documents_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class AddDocumentsScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddDocumentsScreenController());
  }
}
