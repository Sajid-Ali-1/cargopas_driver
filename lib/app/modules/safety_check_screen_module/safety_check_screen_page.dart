import 'package:cargopas_driver_v1/app/helper_widgets/hex_color.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/submit_button_helper.dart';
import 'package:cargopas_driver_v1/app/modules/safety_check_screen_module/safety_check_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class SafetyCheckScreenPage extends GetView<SafetyCheckScreenController> {
  final SafetyCheckScreenController safetyCheckScreenController =
      Get.find<SafetyCheckScreenController>();

  SafetyCheckScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: safetyCheckScreenController,
        builder: (_) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: ScreenSafeArea(
              appBar: customAppBar(
                  color: Colors.black,
                  weight: FontWeight.w600,
                  title: "Safety Check",
                  onTap: () {
                    Get.back();
                  }),
              child: safetyCheckScreenController.getSafetyItemResponse.body ==
                      null
                  ? Center(
                      child: CircularProgressIndicator(
                        color: primaryBlueColor,
                      ),
                    )
                  : Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      child: ListView(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 2.h,
                          ),
                          TextFieldWidget(
                            labelTextFontWeight: FontWeight.w600,
                            hintText: "Enter here",
                            labelText: "Mileage",
                            controller:
                                safetyCheckScreenController.mileageController,
                            contentPadding:
                                EdgeInsets.only(top: 2.h, bottom: 2.h),
                            hintStyle: TextStyle(
                                color: hintTextColor, fontSize: 10.sp),
                            style:
                                TextStyle(color: blackColor, fontSize: 12.sp),
                            borderRadius: 2.w,
                            textInputAction: TextInputAction.next,
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          TextFieldWidget(
                            labelTextFontWeight: FontWeight.w600,
                            hintText: "Enter here",
                            labelText: "Vehicle make and model",
                            controller: safetyCheckScreenController
                                .vehicleModelController,
                            // textInputFormatter: [
                            //   LengthLimitingTextInputFormatter(30),
                            //   FilteringTextInputFormatter.deny(
                            //       (RegExp(r'[^a-zA-Z\s]')))
                            // ],
                            contentPadding:
                                EdgeInsets.only(top: 2.h, bottom: 2.h),
                            hintStyle: TextStyle(
                                color: hintTextColor, fontSize: 10.sp),
                            style:
                                TextStyle(color: blackColor, fontSize: 12.sp),
                            borderRadius: 2.w,
                            textInputAction: TextInputAction.next,
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          TextFieldWidget(
                            labelTextFontWeight: FontWeight.w600,
                            hintText: "MM/DD/YYYY",
                            labelText: "Date inspected",
                            controller: safetyCheckScreenController
                                .inspectDateController,
                            onTap: () {
                              safetyCheckScreenController.selectDate(context);
                              safetyCheckScreenController.update();
                            },
                            readonly: true,
                            // textInputFormatter: [
                            //   LengthLimitingTextInputFormatter(30),
                            //   FilteringTextInputFormatter.deny(
                            //       (RegExp(r'[^a-zA-Z\s]')))
                            // ],
                            contentPadding:
                                EdgeInsets.only(top: 2.h, bottom: 2.h),
                            hintStyle: TextStyle(
                                color: hintTextColor, fontSize: 10.sp),
                            style:
                                TextStyle(color: blackColor, fontSize: 12.sp),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(
                                  top: 1.6.h, bottom: 1.6.h, left: 6.w),
                              child: Image.asset(
                                "assets/images/calemderr.png",
                                height: 0.2.h,
                              ),
                            ),
                            borderRadius: 2.w,
                            textInputAction: TextInputAction.next,
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          TextFieldWidget(
                            labelTextFontWeight: FontWeight.w600,
                            hintText: "MM/DD/YYYY",
                            labelText: "Last date oil change",
                            controller:
                                safetyCheckScreenController.lastDateController,
                            // textInputFormatter: [
                            //   LengthLimitingTextInputFormatter(30),
                            //   FilteringTextInputFormatter.deny(
                            //       (RegExp(r'[^a-zA-Z\s]')))
                            // ],
                            onTap: () {
                              safetyCheckScreenController
                                  .selectLastDate(context);
                              safetyCheckScreenController.update();
                            },
                            readonly: true,
                            contentPadding:
                                EdgeInsets.only(top: 2.h, bottom: 2.h),
                            hintStyle: TextStyle(
                                color: hintTextColor, fontSize: 10.sp),
                            style:
                                TextStyle(color: blackColor, fontSize: 12.sp),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(
                                  top: 1.6.h, bottom: 1.6.h, left: 6.w),
                              child: Image.asset(
                                "assets/images/calemderr.png",
                                height: 0.2.h,
                              ),
                            ),
                            borderRadius: 2.w,
                            textInputAction: TextInputAction.next,
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          TextWidget(
                            text: "Item Checklist",
                            size: 12.sp,
                            bold: FontWeight.w600,
                            color: Colors.black,
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          ListView.builder(
                            itemCount: safetyCheckScreenController
                                    .getSafetyItemResponse.body?.length ??
                                0,
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextWidget(
                                    text: safetyCheckScreenController
                                            .getSafetyItemResponse
                                            .body?[index]
                                            .name ??
                                        "",
                                    size: 12.sp,
                                    bold: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                  SizedBox(
                                    height: 2.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      for (int i = 0; i < 3; i++)
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.only(
                                                left: 2.w,
                                                top: 1.h,
                                                bottom: 1.h),
                                            margin: EdgeInsets.only(right: 2.w),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(1.w),
                                                color: i == 0
                                                    ? HexColor("#FF6801")
                                                        .withOpacity(0.10)
                                                    : i == 1
                                                        ? primaryBlueColor
                                                            .withOpacity(0.10)
                                                        : Colors.white,
                                                border: Border.all(
                                                    color: i == 0
                                                        ? HexColor("#FF6801")
                                                        : i == 1
                                                            ? primaryBlueColor
                                                            : Colors.black)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                TextWidget(
                                                  text: i == 0
                                                      ? "No"
                                                      : i == 1
                                                          ? "Yes"
                                                          : "N/A",
                                                  size: 10.sp,
                                                  bold: FontWeight.normal,
                                                  color: i == 0
                                                      ? HexColor("#FF6801")
                                                      : i == 1
                                                          ? primaryBlueColor
                                                          : Colors.black,
                                                ),
                                                SizedBox(
                                                  height: 1.h,
                                                  child: Radio(
                                                    value: i,
                                                    splashRadius: 1.w,
                                                    activeColor: i == 0
                                                        ? HexColor("#FF6801")
                                                        : i == 1
                                                            ? primaryBlueColor
                                                            : Colors.black,
                                                    focusColor: i == 0
                                                        ? HexColor("#FF6801")
                                                        : i == 1
                                                            ? primaryBlueColor
                                                            : Colors.black,
                                                    hoverColor: i == 0
                                                        ? HexColor("#FF6801")
                                                        : i == 1
                                                            ? primaryBlueColor
                                                            : Colors.black,
                                                    groupValue:
                                                        safetyCheckScreenController
                                                                .selectedValues[
                                                            index],
                                                    onChanged: (value) {
                                                      safetyCheckScreenController
                                                              .selectedValues[
                                                          index] = value!;
                                                      safetyCheckScreenController
                                                          .update();
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 2.8.h,
                                  ),
                                  InputDecorator(
                                    decoration: InputDecoration(
                                      labelText: "Action Required",
                                      labelStyle: TextStyle(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                      floatingLabelAlignment:
                                          FloatingLabelAlignment.start,
                                      contentPadding: EdgeInsets.symmetric(
                                          vertical: 0.2.h, horizontal: 6.w),
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(2.w),
                                          borderSide: BorderSide(
                                              color: Colors.black,
                                              width: 0.2.w)),
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(2.w),
                                          borderSide: BorderSide(
                                              color: Colors.black,
                                              width: 0.2.w)),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(2.w),
                                          borderSide: BorderSide(
                                              color: Colors.black,
                                              width: 0.2.w)),
                                    ),
                                    child: TextFormField(
                                        controller: safetyCheckScreenController
                                            .actionRequiredController[index],
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.name,
                                        decoration: InputDecoration(
                                          errorMaxLines: 2,
                                          floatingLabelBehavior:
                                              FloatingLabelBehavior.always,
                                          contentPadding: EdgeInsets.only(
                                              top: 2.h, bottom: 2.h),
                                          hintStyle: TextStyle(
                                              color: hintTextColor,
                                              fontSize: 10.sp),
                                          labelStyle: TextStyle(
                                              color: blackColor,
                                              fontSize: 12.sp),
                                          hintText: "Enter here",
                                          border: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          focusedBorder: InputBorder.none,
                                        )),
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Divider(
                                    thickness: 0.02.h,
                                    color: HexColor("#989898"),
                                  ),
                                ],
                              );
                            },
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          safetyCheckScreenController.isLoading == false
                              ? SubmitButtonHelper(
                                  text: "Submit",
                                  onTap: () {
                                    safetyCheckScreenController.isLoading ==
                                        true;
                                    safetyCheckScreenController
                                        .safetyCheckApi();
                                    safetyCheckScreenController.update();
                                    print(
                                        "values::::${safetyCheckScreenController.safetyCheckRequest.itemChecklist}");
                                  })
                              : Center(
                                  child: CircularProgressIndicator(
                                      color: primaryBlueColor),
                                )
                        ],
                      ),
                    ),
            ),
          );
        });
  }
}
