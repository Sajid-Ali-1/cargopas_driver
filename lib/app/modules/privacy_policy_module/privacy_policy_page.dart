import 'package:cargopas_driver_v1/app/modules/privacy_policy_module/privacy_policy_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class PrivacyPolicyPage extends GetView<PrivacyPolicyController> {
  final PrivacyPolicyController privacyPolicyController =
      Get.find<PrivacyPolicyController>();

  PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: privacyPolicyController,
        builder: (_) {
          return ScreenSafeArea(
            appBar: customAppBar(
                color: Colors.black,
                title: "Privacy Policy",
                weight: FontWeight.w600,
                onTap: () {
                  Get.back();
                }),
            child: Stack(
              children: [
                WebViewWidget(controller: controller.controller),
                if (controller.loading < 50)
                  Center(
                      child:
                          CircularProgressIndicator(color: primaryBlueColor)),
              ],
            ),
          );
        });
  }
}
