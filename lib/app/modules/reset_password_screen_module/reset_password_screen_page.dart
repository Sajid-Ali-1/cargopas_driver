import 'package:cargopas_driver_v1/app/modules/reset_password_screen_module/reset_password_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/no_leading_whitespace.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/validators.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ResetPasswordScreenPage extends GetView<ResetPasswordScreenController> {
  final ResetPasswordScreenController resetPasswordScreenController =
      Get.find<ResetPasswordScreenController>();

  ResetPasswordScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: resetPasswordScreenController,
      builder: (logic) {
        return ScreenSafeArea(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: true,
          appBar: customAppBar(
            color: Colors.black,
            title: "Reset Password",
            weight: FontWeight.w500,
            onTap: () {
              Get.back();
            },
          ),
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Container(
              padding: EdgeInsets.only(top: 12.h, left: 4.w, right: 4.w),
              height: double.maxFinite,
              width: double.maxFinite,
              decoration: BoxDecoration(
                  color: HexColor("#00BDCD"),
                  image: const DecorationImage(
                      image: AssetImage("assets/images/forgotBg.png"),
                      fit: BoxFit.cover)),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 4.h,
                    ),
                    TextWidget(
                      bold: FontWeight.w400,
                      size: 12.sp,
                      color: HexColor("#989898"),
                      text: "Please enter your New Password",
                    ),
                    // TextWidget(
                    //   bold: FontWeight.w400,
                    //   size: 12.sp,
                    //   color: HexColor("#989898"),
                    //   text: "to your Account",
                    // ),
                    SizedBox(
                      height: 6.h,
                    ),
                    SvgPicture.asset("assets/images/reset_password.svg"),
                    SizedBox(
                      height: 6.h,
                    ),
                    Obx(
                      () => TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Password",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(30),
                            NoSpaceFormatter(),
                            // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                          ],
                          controller:
                              resetPasswordScreenController.passwordController,
                          obscureText:
                              resetPasswordScreenController.isObscure.value,
                          suffixIcon: GestureDetector(
                            onTap: () {
                              resetPasswordScreenController.isObscure.value =
                                  !resetPasswordScreenController
                                      .isObscure.value;
                            },
                            child: resetPasswordScreenController.isObscure.value
                                ? Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: SvgPicture.asset(
                                        "assets/images/closeEye.svg"))
                                : Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: SvgPicture.asset(
                                        "assets/images/openEye.svg")),
                          ),
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                "assets/images/password_textfield.svg",
                                color: primaryBlueColor,
                              ),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next),
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    Obx(
                      () => TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Confirm Password",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(30),
                            NoSpaceFormatter(),
                            // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                          ],
                          controller: resetPasswordScreenController
                              .confirmPasswordController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          obscureText: resetPasswordScreenController
                              .isConfirmObscure.value,
                          suffixIcon: GestureDetector(
                            onTap: () {
                              resetPasswordScreenController
                                      .isConfirmObscure.value =
                                  !resetPasswordScreenController
                                      .isConfirmObscure.value;
                            },
                            child: resetPasswordScreenController
                                    .isConfirmObscure.value
                                ? Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: SvgPicture.asset(
                                        "assets/images/closeEye.svg"))
                                : Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: SvgPicture.asset(
                                        "assets/images/openEye.svg")),
                          ),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                "assets/images/password_textfield.svg",
                                color: primaryBlueColor,
                              ),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.done),
                    ),
                    SizedBox(
                      height: 0.4.h,
                    ),
                    SizedBox(
                      height: 14.h,
                    ),
                    resetPasswordScreenController.isLoading == false
                        ? SubmitButtonHelper(
                            text: "Submit",
                            onTap: () {
                              if (Validators().validatePassword(
                                      resetPasswordScreenController
                                          .passwordController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validatePassword(
                                        resetPasswordScreenController
                                            .passwordController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validateConfirmPassword(
                                      resetPasswordScreenController
                                          .confirmPasswordController.text,
                                      resetPasswordScreenController
                                          .passwordController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateConfirmPassword(
                                        resetPasswordScreenController
                                            .confirmPasswordController.text,
                                        resetPasswordScreenController
                                            .passwordController.text)
                                    .toString());
                                return;
                              } else {
                                resetPasswordScreenController.isLoading = true;
                                resetPasswordScreenController
                                    .resetPasswordApi();
                                resetPasswordScreenController.update();
                              }
                            })
                        : Center(
                            child: CircularProgressIndicator(
                              color: primaryBlueColor,
                            ),
                          )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
