import 'package:cargopas_driver_v1/app/modules/security_screen_module/security_screen_controller.dart';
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
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/validators.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class SecurityScreenPage extends GetView<SecurityScreenController> {
  final SecurityScreenController securityScreenController =
      Get.find<SecurityScreenController>();

  SecurityScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: securityScreenController,
        builder: (_) {
          return ScreenSafeArea(
              appBar: customAppBar(
                  color: Colors.black,
                  title: "Security",
                  weight: FontWeight.w600,
                  onTap: () {
                    Get.back();
                  }),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: SingleChildScrollView(
                  child: Column(children: [
                    SvgPicture.asset('assets/images/security_pass.svg'),
                    TextFieldWidget(
                        labelTextFontWeight: FontWeight.w600,
                        hintText: "Enter here",
                        labelText: "Old Password",
                        controller:
                            securityScreenController.oldPasswordController,
                        obscureText: securityScreenController.isOldPassObscure,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            securityScreenController.isOldPassObscure =
                                !securityScreenController.isOldPassObscure;
                            securityScreenController.update();
                          },
                          child: securityScreenController.isOldPassObscure
                              ? Padding(
                                  padding: EdgeInsets.only(left: 10.w),
                                  child: SvgPicture.asset(
                                      "assets/images/closeEye.svg"))
                              : Padding(
                                  padding: EdgeInsets.only(left: 10.w),
                                  child: SvgPicture.asset(
                                      "assets/images/openEye.svg")),
                        ),
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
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
                    SizedBox(
                      height: 4.h,
                    ),
                    TextFieldWidget(
                        labelTextFontWeight: FontWeight.w600,
                        hintText: "Enter here",
                        labelText: "Password",
                        textInputFormatter: [
                          LengthLimitingTextInputFormatter(30),
                          NoSpaceFormatter(),
                          // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                        ],
                        controller: securityScreenController.passwordController,
                        obscureText: securityScreenController.isObscure,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            securityScreenController.isObscure =
                                !securityScreenController.isObscure;
                            securityScreenController.update();
                          },
                          child: securityScreenController.isObscure
                              ? Padding(
                                  padding: EdgeInsets.only(left: 10.w),
                                  child: SvgPicture.asset(
                                      "assets/images/closeEye.svg"))
                              : Padding(
                                  padding: EdgeInsets.only(left: 10.w),
                                  child: SvgPicture.asset(
                                      "assets/images/openEye.svg")),
                        ),
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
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
                    SizedBox(
                      height: 4.h,
                    ),
                    TextFieldWidget(
                        labelTextFontWeight: FontWeight.w600,
                        hintText: "Enter here",
                        labelText: "Confirm Password",
                        textInputFormatter: [
                          LengthLimitingTextInputFormatter(30),
                          NoSpaceFormatter(),
                          // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                        ],
                        controller:
                            securityScreenController.confirmPasswordController,
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
                        hintStyle:
                            TextStyle(color: hintTextColor, fontSize: 10.sp),
                        obscureText: securityScreenController.isConfirmObscure,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            securityScreenController.isConfirmObscure =
                                !securityScreenController.isConfirmObscure;
                            securityScreenController.update();
                          },
                          child: securityScreenController.isConfirmObscure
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
                    SizedBox(
                      height: 4.h,
                    ),
                    securityScreenController.isPassLoading == false
                        ? SubmitButtonHelper(
                            text: "Update",
                            onTap: () {
                              if (Validators().validateOldPassword(
                                      securityScreenController
                                          .oldPasswordController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateOldPassword(
                                        securityScreenController
                                            .oldPasswordController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validatePassword(
                                      securityScreenController
                                          .passwordController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validatePassword(securityScreenController
                                        .passwordController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validateConfirmPassword(
                                      securityScreenController
                                          .confirmPasswordController.text,
                                      securityScreenController
                                          .passwordController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateConfirmPassword(
                                        securityScreenController
                                            .confirmPasswordController.text,
                                        securityScreenController
                                            .passwordController.text)
                                    .toString());
                                return;
                              }
                              securityScreenController.isPassLoading = true;
                              securityScreenController.changePasswordApi();
                              securityScreenController.update();
                            })
                        : Center(
                            child: CircularProgressIndicator(
                                color: primaryBlueColor)),
                    SizedBox(
                      height: 2.h,
                    )
                  ]),
                ),
              ));
        });
  }
}
