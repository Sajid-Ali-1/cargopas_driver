import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../helper_widgets/text_widget.dart';
import 'driver_assigned_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class DriverAssignedScreenPage extends GetView<DriverAssignedScreenController> {
  final DriverAssignedScreenController driverAssignedScreenController =
      Get.find<DriverAssignedScreenController>();

  DriverAssignedScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: driverAssignedScreenController,
        builder: (_) {
          return FullScreenSafeArea(
            backgroundColor: primaryBlueColor,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                    child: SvgPicture.asset(
                  "assets/images/SuccessfullyAssigmed.svg",
                  height: 18.h,
                )),
                SizedBox(
                  height: 2.h,
                ),
                TextWidget(
                  text: "Your Driver Assigned Successfully",
                  size: 13.sp,
                  bold: FontWeight.w500,
                  color: Colors.white,
                ),
                SizedBox(
                  height: 10.h,
                ),
                GestureDetector(
                  onTap: () {
                    print("Back");
                    Get.back();
                  },
                  child: Container(
                    width: 40.w,
                    padding:
                        EdgeInsets.symmetric(vertical: 1.4.h, horizontal: 2.w),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2.w)),
                    child: Center(
                      child: TextWidget(
                        text: "Go to My Load",
                        size: 10.sp,
                        bold: FontWeight.w500,
                        color: primaryBlueColor,
                      ),
                    ),
                  ),
                )
              ],
            ),
          );
        });
  }
}
