import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';

import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import 'forgot_verification_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ForgotVerificationPage extends GetView<ForgotVerificationController> {
  final ForgotVerificationController forgotVerificationController =
      Get.find<ForgotVerificationController>();

  ForgotVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: forgotVerificationController,
      builder: (logic) {
        return ScreenSafeArea(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: true,
          appBar: customAppBar(
            color: Colors.black,
            title: "Verification",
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
                      text: "Please enter the verification code sent",
                    ),
                    TextWidget(
                      bold: FontWeight.w400,
                      size: 12.sp,
                      color: HexColor("#989898"),
                      text: "to your Account",
                    ),
                    SizedBox(
                      height: 6.h,
                    ),
                    SvgPicture.asset("assets/images/verification.svg"),
                    SizedBox(
                      height: 6.h,
                    ),
                    PinCodeTextField(
                        keyboardType: TextInputType.number,
                        appContext: context,
                        length: 6,
                        obscureText: false,
                        dialogConfig: DialogConfig(
                          dialogContent: "Do you want to paste ",
                          dialogTitle: "Paste OTP",
                        ),
                        pastedTextStyle: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        pinTheme: PinTheme(
                          inactiveColor: Colors.black45,
                          borderWidth: 0.6,
                          activeBorderWidth: 0.6,
                          inactiveBorderWidth: 0.6,
                          selectedColor: Colors.black54,
                          activeColor: Colors.black54,
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(1.4.h),
                          inactiveFillColor: Colors.white,
                          fieldHeight: 6.4.h,
                          fieldWidth: 14.w,
                          selectedFillColor: Colors.white,
                          activeFillColor: Colors.white,
                        ),
                        onChanged: (value) {
                          forgotVerificationController.otpNumber = value;
                          print(
                              "numberon ::::${forgotVerificationController.otpNumber}");

                          forgotVerificationController.update();
                        },
                        onCompleted: (pin) {
                          forgotVerificationController.otpNumber = pin;
                          print(
                              "number ::::${forgotVerificationController.otpNumber}");
                          forgotVerificationController.update();
                        },
                        beforeTextPaste: (String? text) {
                          return true;
                        }),
                    SizedBox(
                      height: 0.4.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          text: "Didn't received code?",
                          size: 11.sp,
                          bold: FontWeight.w400,
                          color: HexColor("#AAADAD"),
                        ),
                        GestureDetector(
                            onTap: () {
                              forgotVerificationController.resendOtpApi();
                              forgotVerificationController.update();
                            },
                            child: TextWidget(
                              text: "Resend Code",
                              size: 11.sp,
                              bold: FontWeight.w400,
                              color: primaryBlueColor,
                              decoration: TextDecoration.underline,
                            ))
                      ],
                    ),
                    SizedBox(
                      height: 14.h,
                    ),
                    forgotVerificationController.isLoading == false
                        ? SubmitButtonHelper(
                            text: "Submit",
                            onTap: () {
                              if (forgotVerificationController
                                      .otpNumber.isEmpty ==
                                  true) {
                                DioClient.get().toast(
                                    "Please enter your verification code");
                                return;
                              } else {
                                forgotVerificationController.isLoading = true;
                                forgotVerificationController.otpVerifyApi();
                                forgotVerificationController.update();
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
