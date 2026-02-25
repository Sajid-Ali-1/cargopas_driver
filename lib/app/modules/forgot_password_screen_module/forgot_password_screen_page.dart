import 'package:cargopas_driver_v1/app/helper_widgets/submit_button_helper.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/validators.dart';
import 'forgot_password_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ForgotPasswordScreenPage extends GetView<ForgotPasswordScreenController> {
  final ForgotPasswordScreenController forgotPasswordScreenController =
      Get.find<ForgotPasswordScreenController>();

  ForgotPasswordScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: forgotPasswordScreenController,
      builder: (logic) {
        return ScreenSafeArea(
          resizeToAvoidBottomInset: true,
          backgroundColor: Colors.white,
          appBar: customAppBar(
            color: Colors.black,
            title: "Forgot password",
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
                      text: "Please enter your email to forgot",
                    ),
                    TextWidget(
                      bold: FontWeight.w400,
                      size: 12.sp,
                      color: HexColor("#989898"),
                      text: "your passowrd",
                    ),
                    SizedBox(
                      height: 6.h,
                    ),
                    SvgPicture.asset("assets/images/forogot.svg"),
                    SizedBox(
                      height: 6.h,
                    ),
                    TextFieldWidget(
                        labelTextFontWeight: FontWeight.w600,
                        hintText: "Enter here",
                        labelText: "Email",
                        textInputFormatter: [
                          FilteringTextInputFormatter.deny(RegExp(
                              '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'))
                        ],
                        controller:
                            forgotPasswordScreenController.emailController,
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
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
                      height: 14.h,
                    ),
                    forgotPasswordScreenController.isLoading == false
                        ? SubmitButtonHelper(
                            text: "Submit",
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              if (Validators().validateEmailForm(
                                      forgotPasswordScreenController
                                          .emailController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateEmailForm(
                                        forgotPasswordScreenController
                                            .emailController.text)
                                    .toString());
                                return;
                              } else {
                                forgotPasswordScreenController.isLoading = true;
                                forgotPasswordScreenController
                                    .forgotPasswordApi();
                                forgotPasswordScreenController.update();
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
