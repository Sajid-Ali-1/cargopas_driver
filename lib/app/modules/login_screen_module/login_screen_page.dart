import 'package:cargopas_driver_v1/api_collection/dio_api_method.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/submit_button_helper.dart';
import 'package:cargopas_driver_v1/app/routes/app_pages.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/no_leading_whitespace.dart';
import '../../helper_widgets/safe_area_wrapper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/validators.dart';
import '../../theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../helper_widgets/hex_color.dart';
import 'package:cargopas_driver_v1/app/modules/login_screen_module/login_screen_controller.dart';

class LoginScreenPage extends GetView<LoginScreenController> {
  final LoginScreenController loginScreenController =
      Get.find<LoginScreenController>();

  LoginScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: loginScreenController,
      builder: (logic) {
        return ScreenSafeArea(
          backgroundColor: Colors.white,
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Stack(
              children: [
                Container(
                  padding: EdgeInsets.only(top: 10.h, left: 5.w),
                  height: 60.h,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                      color: HexColor("#00BDCD"),
                      image: const DecorationImage(
                          image: AssetImage("assets/gif/Car animate 1.gif"),
                          fit: BoxFit.contain)),
                ),
                Container(
                  padding: EdgeInsets.only(top: 4.h, left: 4.w, right: 4.w),
                  margin: EdgeInsets.only(top: 46.h),
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(2.h),
                        topRight: Radius.circular(2.h)),
                    color: whiteColor,
                  ),
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      Text("Welcome back !",
                          style: TextStyle(
                              color: darkGreenColor,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Poppins-Bold",
                              fontSize: 20.sp)),
                      SizedBox(
                        height: 4.h,
                      ),
                      TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Email",
                          textInputFormatter: [
                            FilteringTextInputFormatter.deny(RegExp(
                                '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'))
                          ],
                          controller: loginScreenController.emailController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle: TextStyle(
                            color: hintTextColor,
                            fontSize: 10.sp,
                          ),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/mail_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next),
                      SizedBox(
                        height: 4.h,
                      ),
                      Obx(() => TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Password",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(30),
                            NoSpaceFormatter(),
                          ],
                          obscureText: loginScreenController.isObscure.value,
                          suffixIcon: GestureDetector(
                            onTap: () {
                              loginScreenController.isObscure.value =
                                  !loginScreenController.isObscure.value;
                            },
                            child: loginScreenController.isObscure.value
                                ? Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: SvgPicture.asset(
                                        "assets/images/closeEye.svg"))
                                : Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: SvgPicture.asset(
                                        "assets/images/openEye.svg")),
                          ),
                          controller: loginScreenController.passwordController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/password_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.done)),
                      SizedBox(
                        height: 2.h,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(Routes.FORGOT_PASSWORD_SCREEN);
                        },
                        child: Text("Forgot password?",
                            textAlign: TextAlign.end,
                            style: TextStyle(
                                color: darkGreenColor,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Bold",
                                fontSize: 10.sp)),
                      ),
                      SizedBox(
                        height: 6.h,
                      ),
                      loginScreenController.isLoading == false
                          ? SubmitButtonHelper(
                              text: "Login",
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                if (Validators().validateEmailForm(
                                        loginScreenController
                                            .emailController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateEmailForm(loginScreenController
                                          .emailController.text)
                                      .toString());
                                  return;
                                } else if (loginScreenController
                                        .passwordController.text.isEmpty ==
                                    true) {
                                  DioClient.get()
                                      .toast("Password can't be empty");
                                }
                                loginScreenController.isLoading = true;
                                loginScreenController.loginApi();
                                loginScreenController.update();
                              })
                          : Center(
                              child: CircularProgressIndicator(
                              color: primaryBlueColor,
                            )),
                      SizedBox(
                        height: 4.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextWidget(
                              text: "Don't have any account? ",
                              size: 12.sp,
                              alignment: TextAlign.center,
                              color: subTextColor,
                              bold: FontWeight.w400),
                          GestureDetector(
                            onTap: () {
                              Get.offAllNamed(Routes.SELECT_VEHICLE_TYPE);
                            },
                            child: TextWidget(
                                text: "Sign Up",
                                size: 12.sp,
                                alignment: TextAlign.center,
                                color: primaryBlueColor,
                                bold: FontWeight.bold),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 4.h,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
