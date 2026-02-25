import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';
import 'driver_bonus_controller.dart';

class DriverBonusWidget extends GetView<DriverBonusController> {
  final DriverBonusController driverBonusController =
      Get.find<DriverBonusController>();

  DriverBonusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DriverBonusController>(
      init: driverBonusController,
      builder: (controller) {
        if (controller.isBonusClaimed) return SizedBox.shrink();

        return Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  text: "Bonus Available",
                  size: 14.sp,
                  bold: FontWeight.w600,
                  color: blackColor,
                ),
                SizedBox(height: 2.h),
                SubmitButtonHelper(
                  onTap: controller.isLoading.value
                      ? null
                      : () async => await controller.claimBonus(),
                  text: controller.isLoading.value
                      ? 'Claiming...'
                      : 'Claim Bonus',
                ),
              ],
            ));
      },
    );
  }
}
