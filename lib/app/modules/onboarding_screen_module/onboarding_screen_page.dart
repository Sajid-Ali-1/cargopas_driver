import 'dart:async';
import 'package:cargopas_driver_v1/app/helper_widgets/text_widget.dart';
import 'package:cargopas_driver_v1/app/routes/app_pages.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:cargopas_driver_v1/app/modules/onboarding_screen_module/onboarding_screen_controller.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../helper_widgets/custom_circlular_indicator.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class OnboardingScreenPage extends GetView<OnboardingScreenController> {
  final OnboardingScreenController onboardingScreenController =
      Get.find<OnboardingScreenController>();

  OnboardingScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: onboardingScreenController,
      builder: (logic) {
        return FullScreenSafeArea(
            backgroundColor: primaryBlueColor,
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 4.h),
                  CircleAvatar(
                    radius: 16.h,
                    backgroundColor: Colors.transparent,
                    child: Image.asset(onboardingScreenController
                                .onboardList[0] &&
                            onboardingScreenController.onboardList[1] ==
                                false &&
                            onboardingScreenController.onboardList[2] == false
                        ? "assets/gif/ Load - Onboarding 1.gif"
                        : onboardingScreenController.onboardList[0] &&
                                onboardingScreenController.onboardList[1] &&
                                onboardingScreenController.onboardList[2] ==
                                    false
                            ? "assets/gif/ Deliver - Onboarding 1.gif"
                            : onboardingScreenController.onboardList[0] &&
                                    onboardingScreenController.onboardList[1] &&
                                    onboardingScreenController.onboardList[2]
                                ? "assets/gif/ Pay - Onboarding 1.gif"
                                : ""),
                  ),
                  SizedBox(height: 6.h),
                  SizedBox(
                    height: 0.6.h,
                    child: ListView.builder(
                        itemCount:
                            onboardingScreenController.onboardList.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, i) {
                          return Container(
                            width: 8.w,
                            margin: EdgeInsets.symmetric(horizontal: 1.w),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(0.4.h),
                                color: onboardingScreenController.onboardList[i]
                                    ? offWhiteColor
                                    : lightBlueColor),
                          );
                        }),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                      onboardingScreenController.onboardList[0] &&
                              onboardingScreenController.onboardList[1] ==
                                  false &&
                              onboardingScreenController.onboardList[2] == false
                          ? "Load your truck"
                          : onboardingScreenController.onboardList[0] &&
                                  onboardingScreenController.onboardList[1] &&
                                  onboardingScreenController.onboardList[2] ==
                                      false
                              ? "Deliver cargo"
                              : onboardingScreenController.onboardList[0] &&
                                      onboardingScreenController
                                          .onboardList[1] &&
                                      onboardingScreenController.onboardList[2]
                                  ? "Get paid"
                                  : "",
                      style: TextStyle(
                          color: whiteColor,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Poppins-Bold",
                          fontSize: 20.sp)),
                  SizedBox(height: 0.6.h),
                  TextWidget(
                      text: onboardingScreenController.onboardList[0] &&
                              onboardingScreenController.onboardList[1] ==
                                  false &&
                              onboardingScreenController.onboardList[2] == false
                          ? "Find & haul freight loads with ease"
                          : onboardingScreenController.onboardList[0] &&
                                  onboardingScreenController.onboardList[1] &&
                                  onboardingScreenController.onboardList[2] ==
                                      false
                              ? "Map delivery routes to meet schedule"
                              : onboardingScreenController.onboardList[0] &&
                                      onboardingScreenController
                                          .onboardList[1] &&
                                      onboardingScreenController.onboardList[2]
                                  ? "Verify delivery and earn your pay"
                                  : "",
                      size: 12.sp,
                      alignment: TextAlign.center,
                      color: whiteColor,
                      bold: FontWeight.w400),
                  SizedBox(height: 3.h),
                  CircularPercentIndicator(
                    radius: 5.h,
                    animation: true,
                    animationDuration: 1200,
                    animateFromLastPercent: true,
                    lineWidth: 2,
                    percent: onboardingScreenController.percentValue,
                    widgetIndicator: Padding(
                      padding: EdgeInsets.all(1.w),
                      child: SvgPicture.asset("assets/images/smallCircle.svg"),
                    ),
                    circularStrokeCap: CircularStrokeCap.round,
                    backgroundColor: lightBlueColor,
                    progressColor: whiteColor,
                    center: GestureDetector(
                      onTap: () async {
                        if (onboardingScreenController.onboardList[1] ==
                            false) {
                          onboardingScreenController.onboardList[1] = true;
                          onboardingScreenController.percentValue = 0.66;
                        } else if (onboardingScreenController.onboardList[2] ==
                                false &&
                            onboardingScreenController.onboardList[1] == true) {
                          onboardingScreenController.onboardList[2] = true;
                          onboardingScreenController.percentValue = 1.0;
                          Timer(const Duration(milliseconds: 1200), () {
                            Get.offAllNamed(Routes.LOGIN_SCREEN);
                          });
                        }
                        await PreferenceManager.get().setMainOnBoardValue(true);
                        onboardingScreenController.update();
                      },
                      child: Container(
                        height: 8.h,
                        width: 30.w,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: whiteColor,
                        ),
                        alignment: Alignment.center,
                        child: SvgPicture.asset("assets/images/next_icon.svg",
                            height: 2.h),
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  GestureDetector(
                    onTap: () async {
                      await PreferenceManager.get().setMainOnBoardValue(true);
                      Get.offAllNamed(Routes.LOGIN_SCREEN);
                    },
                    child: TextWidget(
                        text: "Skip",
                        size: 14.sp,
                        alignment: TextAlign.center,
                        decoration: TextDecoration.underline,
                        color: whiteColor,
                        bold: FontWeight.w400),
                  ),
                ],
              ),
            ));
      },
    );
  }
}
