import 'package:cargopas_driver_v1/app/helper_widgets/submit_button_helper.dart';
import 'package:cargopas_driver_v1/app/modules/preferences_screen_module/preferences_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class PreferencesScreenPage extends GetView<PreferencesScreenController> {
  final PreferencesScreenController preferencesScreenController =
      Get.find<PreferencesScreenController>();

  PreferencesScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: preferencesScreenController,
        builder: (_) {
          return ScreenSafeArea(
              backgroundColor: Colors.white,
              appBar: customAppBar(
                color: Colors.black,
                title: "Preferences",
                weight: FontWeight.w600,
                onTap: () {
                  Get.back();
                },
              ),
              child: preferencesScreenController
                          .individualProfileResponse.body ==
                      null
                  ? Center(
                      child: CircularProgressIndicator(
                        color: primaryBlueColor,
                      ),
                    )
                  : Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                      child: ListView(
                        physics: const ClampingScrollPhysics(),
                        children: [
                          /*Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "Location display",
                        size: 12.sp,
                        bold: FontWeight.normal,
                        color:Colors.black,
                      ),
                      FlutterSwitch(
                        height: 3.2.h,
                        width: 12.w,
                        toggleSize: 1.8.h,
                        padding: 1.2.w,
                        valueFontSize: 10.sp,
                        activeColor: primaryBlueColor,
                        inactiveColor: HexColor("BFBFBF"),
                        activeToggleColor: whiteColor,
                        inactiveToggleColor: whiteColor,
                        inactiveTextColor: whiteColor,
                        activeTextColor:whiteColor,
                        showOnOff: false,
                        // value: preferencesScreenController.getMyDetailsResponse.body?.interest_matching == 0 ? false : true,
                        value:   preferencesScreenController.locationToggleValue,
                        onToggle: (value) {
                          preferencesScreenController.locationToggleValue = value;
                          // if(value == false){
                          //   preferencesScreenController.getMyDetailsResponse.body?.interest_matching = 0;
                          // }else{
                          //   preferencesScreenController.getMyDetailsResponse.body?.interest_matching = 1;
                          // }
                          // preferencesScreenController.setProfileApi();
                          preferencesScreenController.update();
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 1.h,),
                  Divider(
                    color: HexColor("#EDEFEF"),
                    thickness: 0.1.h,
                  ),
                  SizedBox(height: 1.h,),*/
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                text: "Online",
                                size: 12.sp,
                                bold: FontWeight.w600,
                                color: Colors.black,
                              ),
                              FlutterSwitch(
                                height: 3.2.h,
                                width: 12.w,
                                toggleSize: 1.8.h,
                                padding: 1.2.w,
                                valueFontSize: 10.sp,
                                activeColor: primaryBlueColor,
                                inactiveColor: HexColor("BFBFBF"),
                                activeToggleColor: whiteColor,
                                inactiveToggleColor: whiteColor,
                                inactiveTextColor: whiteColor,
                                activeTextColor: whiteColor,
                                showOnOff: false,
                                value: preferencesScreenController
                                            .individualProfileResponse
                                            .body
                                            ?.driving_status ==
                                        0
                                    ? false
                                    : true,
                                onToggle: (value) {
                                  preferencesScreenController
                                      .onlineToggleValue = value;
                                  if (value == false) {
                                    preferencesScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.driving_status = 0;
                                  } else {
                                    preferencesScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.driving_status = 1;
                                  }
                                  preferencesScreenController.update();
                                },
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Divider(
                            color: HexColor("#EDEFEF"),
                            thickness: 0.1.h,
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                text: "Set Driving Time",
                                size: 12.sp,
                                bold: FontWeight.w600,
                                color: Colors.black,
                              ),
                              FlutterSwitch(
                                height: 3.2.h,
                                width: 12.w,
                                toggleSize: 1.8.h,
                                padding: 1.2.w,
                                valueFontSize: 10.sp,
                                activeColor: primaryBlueColor,
                                inactiveColor: HexColor("BFBFBF"),
                                activeToggleColor: whiteColor,
                                inactiveToggleColor: whiteColor,
                                inactiveTextColor: whiteColor,
                                activeTextColor: whiteColor,
                                showOnOff: false,
                                value: preferencesScreenController
                                            .individualProfileResponse
                                            .body
                                            ?.is_driving_time ==
                                        0
                                    ? false
                                    : true,
                                onToggle: (value) {
                                  preferencesScreenController
                                      .drivingTimeToggleValue = value;
                                  if (value == false) {
                                    preferencesScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.is_driving_time = 0;
                                  } else {
                                    preferencesScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.is_driving_time = 1;
                                  }
                                  preferencesScreenController.update();
                                },
                              ),
                            ],
                          ),
                          preferencesScreenController.drivingTimeToggleValue ==
                                      true ||
                                  preferencesScreenController
                                          .individualProfileResponse
                                          .body
                                          ?.is_driving_time ==
                                      "1"
                              ? Column(
                                  children: [
                                    SizedBox(
                                      height: 2.8.h,
                                    ),
                                    TextFieldWidget(
                                        labelTextFontWeight: FontWeight.w600,
                                        hintText: "Select time",
                                        labelText: "Start time",
                                        inputContentPadding:
                                            EdgeInsets.only(left: 4.w),
                                        textInputFormatter: const [],
                                        onTap: () {
                                          preferencesScreenController
                                              .selectStartTime(context);
                                          preferencesScreenController.update();
                                        },
                                        controller: preferencesScreenController
                                            .startTimeController,
                                        contentPadding: EdgeInsets.only(
                                            top: 2.h, bottom: 2.h),
                                        hintStyle: TextStyle(
                                          color: hintTextColor,
                                          fontSize: 10.sp,
                                        ),
                                        style: TextStyle(
                                            color: blackColor, fontSize: 12.sp),
                                        suffixIcon: Image.asset(
                                          "assets/images/time.png",
                                        ),
                                        borderRadius: 2.w,
                                        readonly: true,
                                        textInputType: TextInputType.text,
                                        textInputAction: TextInputAction.next),
                                    SizedBox(
                                      height: 2.8.h,
                                    ),
                                    TextFieldWidget(
                                        labelTextFontWeight: FontWeight.w600,
                                        hintText: "Select time",
                                        labelText: "End time",
                                        inputContentPadding:
                                            EdgeInsets.only(left: 4.w),
                                        textInputFormatter: const [
                                          // FilteringTextInputFormatter.deny(RegExp('(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'))
                                        ],
                                        onTap: () {
                                          preferencesScreenController
                                              .selectEndTime(context);
                                          preferencesScreenController.update();
                                        },
                                        readonly: true,
                                        suffixIcon: Image.asset(
                                          "assets/images/time.png",
                                        ),
                                        controller: preferencesScreenController
                                            .endTimeController,
                                        contentPadding: EdgeInsets.only(
                                            top: 2.h, bottom: 2.h),
                                        hintStyle: TextStyle(
                                          color: hintTextColor,
                                          fontSize: 10.sp,
                                        ),
                                        style: TextStyle(
                                            color: blackColor, fontSize: 12.sp),
                                        borderRadius: 2.w,
                                        textInputType:
                                            TextInputType.emailAddress,
                                        textInputAction: TextInputAction.next),
                                  ],
                                )
                              : const SizedBox(),
                          SizedBox(
                            height: 1.h,
                          ),
                          SizedBox(
                            height: 2.8.h,
                          ),
                          preferencesScreenController.isLoading == false
                              ? Padding(
                                  padding: EdgeInsets.only(bottom: 2.h),
                                  child: SubmitButtonHelper(
                                      text: "Save",
                                      onTap: () {
                                        print(preferencesScreenController
                                            .onlineToggleValue);
                                        if (preferencesScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.is_driving_time ==
                                                1 &&
                                            (preferencesScreenController
                                                        .startTimeController
                                                        .text
                                                        .isEmpty ==
                                                    true ||
                                                preferencesScreenController
                                                        .endTimeController
                                                        .text
                                                        .isEmpty ==
                                                    true)) {
                                          DioClient.get()
                                              .toast("Please choose time");
                                        } else {
                                          preferencesScreenController
                                              .preferencesApi();
                                          preferencesScreenController
                                              .isLoading = true;
                                          preferencesScreenController.update();
                                        }
                                      }),
                                )
                              : Padding(
                                  padding: EdgeInsets.only(bottom: 2.h),
                                  child: Center(
                                    child: CircularProgressIndicator(
                                        color: primaryBlueColor),
                                  ),
                                ),
                        ],
                      ),
                    ));
        });
  }
}
