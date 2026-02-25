import 'package:cargopas_driver_v1/app/modules/terms_and_conditions_module/terms_and_conditions_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class TermsAndConditionsPage extends GetView<TermsAndConditionsController> {
  final TermsAndConditionsController termsAndConditionsController =
      Get.find<TermsAndConditionsController>();

  TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: termsAndConditionsController,
        builder: (_) {
          return ScreenSafeArea(
            appBar: customAppBar(
                color: Colors.black,
                title: "Terms & Conditions",
                weight: FontWeight.w600,
                onTap: () {
                  Get.back();
                }),
            child: Stack(
              children: [
                WebViewWidget(
                  controller: termsAndConditionsController.controller,
                ),
                if (termsAndConditionsController.loading < 50)
                  Center(
                    child: CircularProgressIndicator(color: primaryBlueColor),
                  ),
              ],
            ),
          );
        });
  }
}
