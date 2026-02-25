import 'package:get/get.dart';

import 'invite_friends_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class InviteFriendsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InviteFriendsController());
  }
}
