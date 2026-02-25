import 'package:dotted_border/dotted_border.dart';
import 'package:get/get.dart';
import '../../routes/app_pages.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import '../../helper_widgets/validators.dart';
import '../../helper_widgets/countryListPick.dart';
import '../../../api_collection/dio_api_method.dart';
import 'package:country_list_pick/country_selection_theme.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/no_leading_whitespace.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/safe_area_wrapper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/submit_button_helper.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/appbar_helper.dart';
import 'package:cargopas_driver_v1/app/modules/company_sign_up_module/company_sign_up_controller.dart';

class CompanySignUpPage extends GetView<CompanySignUpController> {
  final CompanySignUpController companySignUpController =
      Get.find<CompanySignUpController>();

  CompanySignUpPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: companySignUpController,
        builder: (_) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: ScreenSafeArea(
              appBar: customAppBar(
                  color: primaryBlueColor,
                  title: "Sign Up",
                  onTap: () {
                    Get.back();
                  }),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: ListView(
                  children: [
                    SizedBox(height: 2.h),
                    Column(
                      children: [
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Company Name",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(30),
                            FilteringTextInputFormatter.deny(RegExp(
                                '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'))
                          ],
                          controller:
                              companySignUpController.companyNameController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/name_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Register License",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(16),
                            FilteringTextInputFormatter.deny(RegExp(r'[^\w\s]'))
                          ],
                          controller: companySignUpController.licenseController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/register_license.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Email",
                          onChanged: (value) {
                            companySignUpController.emailController.value =
                                TextEditingValue(
                                    text: value.toLowerCase(),
                                    selection: companySignUpController
                                        .emailController.selection);
                          },
                          textInputFormatter: [
                            NoSpaceFormatter(),
                            FilteringTextInputFormatter.deny(RegExp(
                                '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])')),
                          ],
                          controller: companySignUpController.emailController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/mail_outline.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Phone",
                          controller: companySignUpController.phoneController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/phone_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              ),
                              CountryListPick(
                                appBar: AppBar(
                                    backgroundColor: Colors.white,
                                    elevation: 0,
                                    centerTitle: true,
                                    actions: [
                                      GestureDetector(
                                        onTap: () {
                                          Get.back();
                                        },
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                              top: 2.h, right: 4.w),
                                          child: TextWidget(
                                            text: "Done",
                                            size: 12.sp,
                                            bold: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ],
                                    title: TextWidget(
                                      text: "Country code",
                                      size: 12.sp,
                                      bold: FontWeight.w600,
                                      color: primaryBlueColor,
                                    )),
                                theme: CountryTheme(
                                  isShowFlag: true,
                                  isShowTitle: false,
                                  isShowCode: true,
                                  isDownIcon: true,
                                  showEnglishName: true,
                                ),
                                initialSelection: companySignUpController
                                    .selectedCountryCode
                                    .toString(),
                                onChanged:
                                    companySignUpController.onCountryChange,
                              ),
                            ],
                          ),
                          textInputType: TextInputType.phone,
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        Obx(
                          () => TextFieldWidget(
                            labelTextFontWeight: FontWeight.w600,
                            hintText: "Enter here",
                            labelText: "Password",
                            obscureText:
                                companySignUpController.isObscure.value,
                            textInputFormatter: [
                              LengthLimitingTextInputFormatter(30),
                              NoSpaceFormatter(),
                              // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                            ],
                            suffixIcon: GestureDetector(
                              onTap: () {
                                companySignUpController.isObscure.value =
                                    !companySignUpController.isObscure.value;
                              },
                              child: companySignUpController.isObscure.value
                                  ? Padding(
                                      padding: EdgeInsets.only(left: 10.w),
                                      child: SvgPicture.asset(
                                          "assets/images/closeEye.svg"))
                                  : Padding(
                                      padding: EdgeInsets.only(left: 10.w),
                                      child: SvgPicture.asset(
                                          "assets/images/openEye.svg")),
                            ),
                            controller:
                                companySignUpController.passwordController,
                            contentPadding:
                                EdgeInsets.only(top: 2.h, bottom: 2.h),
                            hintStyle: TextStyle(
                                color: hintTextColor, fontSize: 10.sp),
                            style:
                                TextStyle(color: blackColor, fontSize: 12.sp),
                            prefixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                    "assets/images/confirm_password_textfield.svg"),
                                SizedBox(width: 4.w),
                                Container(
                                  height: 2.8.h,
                                  width: 0.2.w,
                                  color: HexColor("#45648B"),
                                )
                              ],
                            ),
                            borderRadius: 2.w,
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        Obx(
                          () => TextFieldWidget(
                            labelTextFontWeight: FontWeight.w600,
                            hintText: "Enter here",
                            labelText: "Confirm Password",
                            obscureText: companySignUpController
                                .isComfirmPassObscure.value,
                            textInputFormatter: [
                              LengthLimitingTextInputFormatter(30),
                              NoSpaceFormatter(),
                              // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                            ],
                            suffixIcon: GestureDetector(
                              onTap: () {
                                companySignUpController
                                        .isComfirmPassObscure.value =
                                    !companySignUpController
                                        .isComfirmPassObscure.value;
                              },
                              child: companySignUpController
                                      .isComfirmPassObscure.value
                                  ? Padding(
                                      padding: EdgeInsets.only(left: 10.w),
                                      child: SvgPicture.asset(
                                          "assets/images/closeEye.svg"))
                                  : Padding(
                                      padding: EdgeInsets.only(left: 10.w),
                                      child: SvgPicture.asset(
                                          "assets/images/openEye.svg")),
                            ),
                            controller:
                                companySignUpController.confirmPassController,
                            contentPadding:
                                EdgeInsets.only(top: 2.h, bottom: 2.h),
                            hintStyle: TextStyle(
                                color: hintTextColor, fontSize: 10.sp),
                            style:
                                TextStyle(color: blackColor, fontSize: 12.sp),
                            prefixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                    "assets/images/confirm_password_textfield.svg"),
                                SizedBox(width: 4.w),
                                Container(
                                  height: 2.8.h,
                                  width: 0.2.w,
                                  color: HexColor("#45648B"),
                                )
                              ],
                            ),
                            borderRadius: 2.w,
                            textInputAction: TextInputAction.next,
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    GestureDetector(
                      onTap: () {
                        companySignUpController.showPicker(context);
                        companySignUpController.update();
                      },
                      child: DottedBorder(
                          options: RectDottedBorderOptions(
                            dashPattern: const [6, 4],
                            color: hintTextColor,
                            strokeWidth: 0.2.w,
                          ),
                          child: SizedBox(
                            height: 7.h,
                            width: double.infinity,
                            child: Row(
                              children: [
                                SizedBox(width: 5.w),
                                SvgPicture.asset("assets/images/add_icon.svg"),
                                SizedBox(width: 4.w),
                                SizedBox(
                                  width: 70.w,
                                  child: TextWidget(
                                      text: companySignUpController
                                              .selectedImagePath ??
                                          "Business Registration Document",
                                      overflow: TextOverflow.ellipsis,
                                      size: 10.sp,
                                      alignment: TextAlign.start,
                                      color: subTextColor,
                                      bold: FontWeight.w400),
                                ),
                              ],
                            ),
                          )),
                    ),
                    TextWidget(
                        text: "Note : Please upload jpg, jpeg",
                        size: 8.sp,
                        alignment: TextAlign.start,
                        style: FontStyle.italic,
                        color: subTextColor,
                        bold: FontWeight.w400),
                    SizedBox(
                      height: 2.h,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0.4.h),
                          ),
                          visualDensity:
                              const VisualDensity(vertical: -4, horizontal: -4),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          checkColor: whiteColor,
                          activeColor: primaryBlueColor,
                          value: companySignUpController.checkBoxValue,
                          onChanged: (value) {
                            companySignUpController.checkBoxValue = value!;
                            companySignUpController.update();
                          },
                        ),
                        SizedBox(width: 2.w),
                        SizedBox(
                          width: 60.w,
                          child: RichText(
                              maxLines: 2,
                              text: TextSpan(
                                  text: "I Accept all ",
                                  style: TextStyle(
                                      height: 1.5,
                                      color: blackColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 10.sp),
                                  children: [
                                    TextSpan(
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Get.toNamed(
                                              Routes.TERMS_AND_CONDITIONS);
                                        },
                                      text: "Terms & Conditions",
                                      style: TextStyle(
                                        color: blackColor,
                                        fontWeight: FontWeight.w700,
                                        decoration: TextDecoration.underline,
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                    TextSpan(
                                      text: " and ",
                                      style: TextStyle(
                                        color: blackColor,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                    TextSpan(
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Get.toNamed(Routes.PRIVACY_POLICY);
                                        },
                                      text: "Privacy Policies",
                                      style: TextStyle(
                                        color: blackColor,
                                        fontWeight: FontWeight.w700,
                                        decoration: TextDecoration.underline,
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                  ])),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    companySignUpController.isLoading == false
                        ? SubmitButtonHelper(
                            text: "Sign Up",
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              if (Validators().validateCompanyName(
                                      companySignUpController
                                          .companyNameController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateCompanyName(companySignUpController
                                        .companyNameController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validateLicense(
                                      companySignUpController
                                          .licenseController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateLicense(companySignUpController
                                        .licenseController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validateEmailForm(
                                      companySignUpController
                                          .emailController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateEmailForm(companySignUpController
                                        .emailController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validatePhone(
                                      companySignUpController
                                          .phoneController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validatePhone(companySignUpController
                                        .phoneController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validatePassword(
                                      companySignUpController
                                          .passwordController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validatePassword(companySignUpController
                                        .passwordController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validateConfirmPassword(
                                      companySignUpController
                                          .confirmPassController.text,
                                      companySignUpController
                                          .passwordController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateConfirmPassword(
                                        companySignUpController
                                            .confirmPassController.text,
                                        companySignUpController
                                            .passwordController.text)
                                    .toString());
                                return;
                              } else if (companySignUpController
                                      .isbusinessRegistrationApiHit ==
                                  true) {
                                DioClient.get().toast("Loading...");
                                return;
                              }
                              if (companySignUpController.checkBoxValue ==
                                  false) {
                                DioClient.get().toast(
                                    "Please accept Terms & Conditions and Privacy Policies");
                              } else {
                                companySignUpController.isLoading = true;
                                companySignUpController.companySignUpApi();
                                companySignUpController.update();
                              }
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
                            text: "Already have any account? ",
                            size: 12.sp,
                            alignment: TextAlign.center,
                            color: subTextColor,
                            bold: FontWeight.w400),
                        GestureDetector(
                          onTap: () {},
                          child: TextWidget(
                              text: "Login",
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
            ),
          );
        });
  }
}
