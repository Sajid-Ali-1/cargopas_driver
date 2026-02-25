import 'dart:io';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/validators.dart';
import '../../helper_widgets/text_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import '../../helper_widgets/countryListPick.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../routes/app_pages.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/no_leading_whitespace.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:country_list_pick/country_selection_theme.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/appbar_helper.dart';
import 'package:cargopas_driver_v1/app/modules/sign_up_form_module/sign_up_form_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class SignUpFormPage extends GetView<SignUpFormController> {
  final SignUpFormController signUpFormController =
      Get.find<SignUpFormController>();

  SignUpFormPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: signUpFormController,
      builder: (logic) {
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: ScreenSafeArea(
              backgroundColor: Colors.white,
              appBar: customAppBar(
                  onTap: () {
                    if (signUpFormController.currentStep <= 0) {
                      Get.back();
                    } else {
                      signUpFormController.currentStep =
                          signUpFormController.currentStep - 1;
                    }
                    print(
                        "signUpFormController.currentStep-->${signUpFormController.currentStep}");
                    signUpFormController.update();
                  },
                  color: primaryBlueColor,
                  bottom: PreferredSize(
                    preferredSize: Size(double.maxFinite, 10.h),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  signUpFormController.currentStep == 0
                                      ? SvgPicture.asset(
                                          "assets/images/orange_personal_info.svg")
                                      : SvgPicture.asset(
                                          "assets/images/personal_info.svg"),
                                  SizedBox(
                                    width: 2.w,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextWidget(
                                        text: "Personal",
                                        size: 8.sp,
                                        bold: FontWeight.w400,
                                        color:
                                            signUpFormController.currentStep ==
                                                    0
                                                ? orangeLabelColor
                                                : subTextColor,
                                        alignment: TextAlign.center,
                                      ),
                                      TextWidget(
                                        text: "Information",
                                        size: 8.sp,
                                        bold: FontWeight.w400,
                                        color:
                                            signUpFormController.currentStep ==
                                                    0
                                                ? orangeLabelColor
                                                : subTextColor,
                                        alignment: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  signUpFormController.currentStep == 1
                                      ? SvgPicture.asset(
                                          "assets/images/orange_vehicle_info.svg")
                                      : SvgPicture.asset(
                                          "assets/images/upload_documents.svg"),
                                  SizedBox(
                                    width: 2.w,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextWidget(
                                        text: "Vehicle",
                                        size: 8.sp,
                                        bold: FontWeight.w400,
                                        color:
                                            signUpFormController.currentStep ==
                                                    1
                                                ? orangeLabelColor
                                                : subTextColor,
                                        alignment: TextAlign.center,
                                      ),
                                      TextWidget(
                                        text: "Information",
                                        size: 8.sp,
                                        bold: FontWeight.w400,
                                        color:
                                            signUpFormController.currentStep ==
                                                    1
                                                ? orangeLabelColor
                                                : subTextColor,
                                        alignment: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  signUpFormController.currentStep == 2
                                      ? SvgPicture.asset(
                                          "assets/images/orange_upload_documents.svg")
                                      : SvgPicture.asset(
                                          "assets/images/vehicle_info.svg"),
                                  SizedBox(
                                    width: 2.w,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextWidget(
                                        text: "Upload",
                                        size: 8.sp,
                                        bold: FontWeight.w400,
                                        color:
                                            signUpFormController.currentStep ==
                                                    2
                                                ? orangeLabelColor
                                                : subTextColor,
                                        alignment: TextAlign.center,
                                      ),
                                      TextWidget(
                                        text: "Documents",
                                        size: 8.sp,
                                        bold: FontWeight.w400,
                                        color:
                                            signUpFormController.currentStep ==
                                                    2
                                                ? orangeLabelColor
                                                : subTextColor,
                                        alignment: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Row(
                            children: List.generate(
                              signUpFormController.steps.length,
                              (index) => Row(
                                children: [
                                  Container(
                                    width: 1.5.h,
                                    height: 4.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: index ==
                                              signUpFormController.currentStep
                                          ? HexColor("#FF6801")
                                          : HexColor("#00B4C3"),
                                    ),
                                  ),
                                  if (index <
                                      signUpFormController.steps.length - 1)
                                    Container(
                                      height: 0.2.h,
                                      width: 38.w,
                                      color: HexColor("#00B4C3"),
                                    ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  title: "Sign Up"),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(4.h),
                      topRight: Radius.circular(4.h)),
                  color: whiteColor,
                  boxShadow: [
                    BoxShadow(
                      color: blackColor.withOpacity(0.05),
                      spreadRadius: 10,
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ListView(
                  children: [
                    SizedBox(height: 6.h),
                    signUpFormController.currentStep == 0
                        ? Column(
                            children: [
                              TextFieldWidget(
                                labelTextFontWeight: FontWeight.w600,
                                hintText: "Enter here",
                                labelText: "First name",
                                textInputFormatter: [
                                  LengthLimitingTextInputFormatter(30),
                                  FilteringTextInputFormatter.deny(
                                      (RegExp(r'[^a-zA-Z\s]')))
                                ],
                                controller:
                                    signUpFormController.firstNameController,
                                contentPadding:
                                    EdgeInsets.only(top: 2.h, bottom: 2.h),
                                hintStyle: TextStyle(
                                    color: hintTextColor, fontSize: 10.sp),
                                style: TextStyle(
                                    color: blackColor, fontSize: 12.sp),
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
                                labelText: "Last name",
                                textInputFormatter: [
                                  LengthLimitingTextInputFormatter(30),
                                  FilteringTextInputFormatter.deny(
                                      (RegExp(r'[^a-zA-Z]')))
                                ],
                                controller:
                                    signUpFormController.lastNameController,
                                contentPadding:
                                    EdgeInsets.only(top: 2.h, bottom: 2.h),
                                hintStyle: TextStyle(
                                    color: hintTextColor, fontSize: 10.sp),
                                style: TextStyle(
                                    color: blackColor, fontSize: 12.sp),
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
                                labelText: "Email",
                                controller:
                                    signUpFormController.emailController,
                                textInputFormatter: [
                                  FilteringTextInputFormatter.deny(RegExp(
                                      '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'))
                                ],
                                contentPadding:
                                    EdgeInsets.only(top: 2.h, bottom: 2.h),
                                hintStyle: TextStyle(
                                    color: hintTextColor, fontSize: 10.sp),
                                style: TextStyle(
                                    color: blackColor, fontSize: 12.sp),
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
                                hintText: "",
                                labelText: "Phone",
                                textInputFormatter: [
                                  LengthLimitingTextInputFormatter(15)
                                ],
                                controller:
                                    signUpFormController.phoneController,
                                contentPadding:
                                    EdgeInsets.only(top: 2.h, bottom: 2.h),
                                hintStyle: TextStyle(
                                    color: hintTextColor, fontSize: 10.sp),
                                style: TextStyle(
                                    color: blackColor, fontSize: 12.sp),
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
                                      initialSelection: signUpFormController
                                          .selectedCountryCode
                                          .toString(),
                                      onChanged:
                                          signUpFormController.onCountryChange,
                                    ),
                                  ],
                                ),
                                borderRadius: 2.w,
                                textInputType: TextInputType.phone,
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
                                  textInputFormatter: [
                                    LengthLimitingTextInputFormatter(30),
                                    NoSpaceFormatter(),
                                    // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                                  ],
                                  obscureText:
                                      signUpFormController.isObscure.value,
                                  suffixIcon: GestureDetector(
                                    onTap: () {
                                      signUpFormController.isObscure.value =
                                          !signUpFormController.isObscure.value;
                                    },
                                    child: signUpFormController.isObscure.value
                                        ? Padding(
                                            padding:
                                                EdgeInsets.only(left: 10.w),
                                            child: SvgPicture.asset(
                                                "assets/images/closeEye.svg"))
                                        : Padding(
                                            padding:
                                                EdgeInsets.only(left: 10.w),
                                            child: SvgPicture.asset(
                                                "assets/images/openEye.svg")),
                                  ),
                                  controller:
                                      signUpFormController.passwordController,
                                  contentPadding:
                                      EdgeInsets.only(top: 2.h, bottom: 2.h),
                                  hintStyle: TextStyle(
                                      color: hintTextColor, fontSize: 10.sp),
                                  style: TextStyle(
                                      color: blackColor, fontSize: 12.sp),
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
                                  textInputFormatter: [
                                    LengthLimitingTextInputFormatter(30),
                                    NoSpaceFormatter(),
                                    // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                                  ],
                                  obscureText: signUpFormController
                                      .isConfirmObscure.value,
                                  suffixIcon: GestureDetector(
                                    onTap: () {
                                      signUpFormController
                                              .isConfirmObscure.value =
                                          !signUpFormController
                                              .isConfirmObscure.value;
                                    },
                                    child: signUpFormController
                                            .isConfirmObscure.value
                                        ? Padding(
                                            padding:
                                                EdgeInsets.only(left: 10.w),
                                            child: SvgPicture.asset(
                                                "assets/images/closeEye.svg"))
                                        : Padding(
                                            padding:
                                                EdgeInsets.only(left: 10.w),
                                            child: SvgPicture.asset(
                                                "assets/images/openEye.svg")),
                                  ),
                                  controller: signUpFormController
                                      .confirmPasswordController,
                                  contentPadding:
                                      EdgeInsets.only(top: 2.h, bottom: 2.h),
                                  hintStyle: TextStyle(
                                      color: hintTextColor, fontSize: 10.sp),
                                  style: TextStyle(
                                      color: blackColor, fontSize: 12.sp),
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
                          )
                        : signUpFormController.currentStep == 1
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 14.h,
                                    width: double.infinity,
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: 4.w, top: 1.h, left: 2.w),
                                          child: GestureDetector(
                                            onTap: () {
                                              signUpFormController
                                                  .showPickerTruck(context);
                                            },
                                            child: DottedBorder(
                                                options:
                                                    RectDottedBorderOptions(
                                                  dashPattern: const [6, 4],
                                                  color: hintTextColor,
                                                  strokeWidth: 0.2.w,
                                                ),
                                                child: SizedBox(
                                                  width: 26.w,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      SvgPicture.asset(
                                                          "assets/images/camera_icon.svg"),
                                                      SizedBox(height: 1.h),
                                                      TextWidget(
                                                          text:
                                                              "Add truck images",
                                                          size: 8.sp,
                                                          alignment:
                                                              TextAlign.center,
                                                          color: subTextColor,
                                                          bold:
                                                              FontWeight.w400),
                                                    ],
                                                  ),
                                                )),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 58.w,
                                          child: ListView.builder(
                                              itemCount: signUpFormController
                                                      .imageFileList?.length ??
                                                  0,
                                              scrollDirection: Axis.horizontal,
                                              shrinkWrap: true,
                                              physics:
                                                  const AlwaysScrollableScrollPhysics(),
                                              itemBuilder: (context, i) {
                                                return Padding(
                                                  padding: EdgeInsets.only(
                                                      right: 1.4.w),
                                                  child: Stack(
                                                    alignment:
                                                        Alignment.topRight,
                                                    children: [
                                                      Container(
                                                        width: 26.w,
                                                        margin: EdgeInsets.only(
                                                            right: 2.w,
                                                            top: 1.h),
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        1.h),
                                                            image: DecorationImage(
                                                                image: FileImage(File(
                                                                    signUpFormController
                                                                            .imageFileList?[
                                                                                i]
                                                                            .path ??
                                                                        "")),
                                                                fit: BoxFit
                                                                    .fill)),
                                                      ),
                                                      GestureDetector(
                                                          onTap: () {
                                                            signUpFormController
                                                                .imageFileList
                                                                ?.removeAt(i);
                                                            signUpFormController
                                                                .update();
                                                          },
                                                          child: SvgPicture.asset(
                                                              "assets/images/cross_icon.svg"))
                                                    ],
                                                  ),
                                                );
                                              }),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  TextFieldWidget(
                                    labelTextFontWeight: FontWeight.w600,
                                    hintText: "Enter here",
                                    labelText: "Truck No.",
                                    controller: signUpFormController
                                        .truckNumberController,
                                    textInputFormatter: [
                                      LengthLimitingTextInputFormatter(15),
                                      FilteringTextInputFormatter.deny(RegExp(
                                          r'[^\w\s]')), // Deny special characters and emoji
                                    ],
                                    contentPadding:
                                        EdgeInsets.only(top: 2.h, bottom: 2.h),
                                    hintStyle: TextStyle(
                                        color: hintTextColor, fontSize: 10.sp),
                                    style: TextStyle(
                                        color: blackColor, fontSize: 12.sp),
                                    prefixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/images/truck_textfield.svg"),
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
                                  SizedBox(
                                    width: double.infinity,
                                    child: DropdownButton<String>(
                                        icon: const SizedBox.shrink(),
                                        isExpanded: true,
                                        underline: const SizedBox.shrink(),
                                        items: signUpFormController
                                            .getTruckTypeResponse.body
                                            ?.map((value) {
                                          return DropdownMenuItem(
                                            value: value.name,
                                            child: Text(value.name.toString(),
                                                style: TextStyle(
                                                    color: HexColor("464651"),
                                                    fontSize: 12.sp,
                                                    overflow:
                                                        TextOverflow.ellipsis)),
                                          );
                                        }).toList(),
                                        hint: TextFieldWidget(
                                          labelTextFontWeight: FontWeight.w600,
                                          hintText: "Select",
                                          labelText: "Type",
                                          controller: signUpFormController
                                              .typeController,
                                          contentPadding: EdgeInsets.only(
                                              top: 2.h, bottom: 2.h),
                                          hintStyle: TextStyle(
                                              color: hintTextColor,
                                              fontSize: 10.sp),
                                          style: TextStyle(
                                              color: blackColor,
                                              fontSize: 12.sp),
                                          readonly: true,
                                          suffixIcon: Padding(
                                            padding:
                                                EdgeInsets.only(left: 20.w),
                                            child: Icon(
                                              Icons
                                                  .keyboard_arrow_down_outlined,
                                              color: Colors.black,
                                              size: 3.h,
                                            ),
                                          ),
                                          prefixIcon: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SvgPicture.asset(
                                                  "assets/images/truck_textfield.svg"),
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
                                        itemHeight: 8.h,
                                        menuMaxHeight: 30.h,
                                        onChanged: (value) {
                                          signUpFormController.typeController
                                              .text = value ?? "";
                                          signUpFormController.isTruckType =
                                              false;
                                          signUpFormController.update();
                                        }),
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  TextFieldWidget(
                                    labelTextFontWeight: FontWeight.w600,
                                    hintText: "Enter here",
                                    labelText: "Length(inches)",
                                    textInputType: TextInputType.number,
                                    textInputFormatter: [
                                      LengthLimitingTextInputFormatter(5),
                                    ],
                                    controller:
                                        signUpFormController.lengthController,
                                    contentPadding:
                                        EdgeInsets.only(top: 2.h, bottom: 2.h),
                                    hintStyle: TextStyle(
                                        color: hintTextColor, fontSize: 10.sp),
                                    style: TextStyle(
                                        color: blackColor, fontSize: 12.sp),
                                    prefixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/images/dimens_textfield.svg"),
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
                                    labelText: "Width(inches)",
                                    textInputType: TextInputType.number,
                                    textInputFormatter: [
                                      LengthLimitingTextInputFormatter(4),
                                    ],
                                    controller:
                                        signUpFormController.widthController,
                                    contentPadding:
                                        EdgeInsets.only(top: 2.h, bottom: 2.h),
                                    hintStyle: TextStyle(
                                        color: hintTextColor, fontSize: 10.sp),
                                    style: TextStyle(
                                        color: blackColor, fontSize: 12.sp),
                                    prefixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/images/dimens_textfield.svg"),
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
                                    labelText: "Height(inches)",
                                    textInputType: TextInputType.number,
                                    textInputFormatter: [
                                      LengthLimitingTextInputFormatter(4),
                                    ],
                                    controller:
                                        signUpFormController.heightController,
                                    contentPadding:
                                        EdgeInsets.only(top: 2.h, bottom: 2.h),
                                    hintStyle: TextStyle(
                                        color: hintTextColor, fontSize: 10.sp),
                                    style: TextStyle(
                                        color: blackColor, fontSize: 12.sp),
                                    prefixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/images/dimens_textfield.svg"),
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
                                    labelText: "Weight Capacity(kg)",
                                    textInputFormatter: [
                                      LengthLimitingTextInputFormatter(6),
                                    ],
                                    controller:
                                        signUpFormController.weightController,
                                    contentPadding:
                                        EdgeInsets.only(top: 2.h, bottom: 2.h),
                                    hintStyle: TextStyle(
                                        color: hintTextColor, fontSize: 10.sp),
                                    style: TextStyle(
                                        color: blackColor, fontSize: 12.sp),
                                    textInputType: TextInputType.number,
                                    prefixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/images/weight_textfield.svg"),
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
                                    labelText: "Price/Km(₦)",
                                    controller:
                                        signUpFormController.priceController,
                                    contentPadding:
                                        EdgeInsets.only(top: 2.h, bottom: 2.h),
                                    hintStyle: TextStyle(
                                        color: hintTextColor, fontSize: 10.sp),
                                    style: TextStyle(
                                        color: blackColor, fontSize: 12.sp),
                                    textInputFormatter: [
                                      LengthLimitingTextInputFormatter(9),
                                    ],
                                    textInputType: TextInputType.number,
                                    prefixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/images/price_textfield.svg"),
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
                                    height: 2.8.h,
                                  ),
                                ],
                              )
                            : signUpFormController.currentStep == 2
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextFieldWidget(
                                        labelTextFontWeight: FontWeight.w600,
                                        hintText: "Enter here",
                                        labelText: "DL Number",
                                        controller: signUpFormController
                                            .dlNumberController,
                                        contentPadding: EdgeInsets.only(
                                            top: 2.h, bottom: 2.h),
                                        textInputFormatter: [
                                          LengthLimitingTextInputFormatter(15),
                                          FilteringTextInputFormatter.deny(RegExp(
                                              r'[^\w\s]')), // Deny special characters and emoji
                                        ],
                                        hintStyle: TextStyle(
                                            color: hintTextColor,
                                            fontSize: 10.sp),
                                        style: TextStyle(
                                            color: blackColor, fontSize: 12.sp),
                                        prefixIcon: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SvgPicture.asset(
                                                "assets/images/dl_textfield.svg"),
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
                                        height: 1.h,
                                      ),
                                      TextWidget(
                                          text: "Eg: KA1234567899029",
                                          size: 8.sp,
                                          alignment: TextAlign.start,
                                          style: FontStyle.italic,
                                          color: subTextColor,
                                          bold: FontWeight.w400),
                                      SizedBox(
                                        height: 2.h,
                                      ),
                                      TextWidget(
                                          text: "Drivers License",
                                          size: 12.sp,
                                          bold: FontWeight.w500,
                                          color: blackColor,
                                          alignment: TextAlign.start),
                                      SizedBox(
                                        height: 2.h,
                                      ),
                                      Row(
                                        children: [
                                          signUpFormController.frontImage !=
                                                  null
                                              ? GestureDetector(
                                                  onTap: () {
                                                    signUpFormController
                                                        .frontImgSelectionPicker(
                                                            context);
                                                    signUpFormController
                                                        .update();
                                                  },
                                                  child: DottedBorder(
                                                      options:
                                                          RectDottedBorderOptions(
                                                        dashPattern: const [
                                                          6,
                                                          4
                                                        ],
                                                        color: hintTextColor,
                                                        strokeWidth: 0.2.w,
                                                      ),
                                                      child: Container(
                                                        height: 20.h,
                                                        width: 42.w,
                                                        decoration:
                                                            BoxDecoration(
                                                                image:
                                                                    DecorationImage(
                                                          image: Image.file(
                                                            signUpFormController
                                                                .frontImage!,
                                                            fit: BoxFit.cover,
                                                          ).image,
                                                        )),
                                                      )),
                                                )
                                              : GestureDetector(
                                                  onTap: () {
                                                    signUpFormController
                                                        .frontImgSelectionPicker(
                                                            context);
                                                    signUpFormController
                                                        .update();
                                                  },
                                                  child: DottedBorder(
                                                      options:
                                                          RectDottedBorderOptions(
                                                        dashPattern: const [
                                                          6,
                                                          4
                                                        ],
                                                        color: hintTextColor,
                                                        strokeWidth: 0.2.w,
                                                      ),
                                                      child: SizedBox(
                                                        height: 20.h,
                                                        width: 42.w,
                                                        child: Center(
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              SvgPicture.asset(
                                                                "assets/images/add_icon.svg",
                                                                height: 4.h,
                                                              ),
                                                              SizedBox(
                                                                  width: 4.w),
                                                              TextWidget(
                                                                  text:
                                                                      "Front DL Image",
                                                                  size: 10.sp,
                                                                  alignment:
                                                                      TextAlign
                                                                          .center,
                                                                  color:
                                                                      subTextColor,
                                                                  bold:
                                                                      FontWeight
                                                                          .w400),
                                                            ],
                                                          ),
                                                        ),
                                                      )),
                                                ),
                                          SizedBox(
                                            width: 4.w,
                                          ),
                                          signUpFormController.backImage != null
                                              ? GestureDetector(
                                                  onTap: () {
                                                    signUpFormController
                                                        .backImgSelectionPicker(
                                                            context);
                                                    signUpFormController
                                                        .update();
                                                  },
                                                  child: DottedBorder(
                                                      options:
                                                          RectDottedBorderOptions(
                                                        dashPattern: const [
                                                          6,
                                                          4
                                                        ],
                                                        color: hintTextColor,
                                                        strokeWidth: 0.2.w,
                                                      ),
                                                      child: Container(
                                                        height: 20.h,
                                                        width: 42.w,
                                                        decoration:
                                                            BoxDecoration(
                                                                image:
                                                                    DecorationImage(
                                                          image: Image.file(
                                                            signUpFormController
                                                                .backImage!,
                                                            fit: BoxFit.cover,
                                                          ).image,
                                                        )),
                                                      )),
                                                )
                                              : GestureDetector(
                                                  onTap: () {
                                                    signUpFormController
                                                        .backImgSelectionPicker(
                                                            context);
                                                    signUpFormController
                                                        .update();
                                                  },
                                                  child: DottedBorder(
                                                      options:
                                                          RectDottedBorderOptions(
                                                        dashPattern: const [
                                                          6,
                                                          4
                                                        ],
                                                        color: hintTextColor,
                                                        strokeWidth: 0.2.w,
                                                      ),
                                                      child: SizedBox(
                                                        height: 20.h,
                                                        width: 42.w,
                                                        child: Center(
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              SvgPicture.asset(
                                                                  "assets/images/add_icon.svg",
                                                                  height: 4.h),
                                                              SizedBox(
                                                                  height: 2.h),
                                                              TextWidget(
                                                                  text:
                                                                      "Back DL Image",
                                                                  size: 10.sp,
                                                                  alignment:
                                                                      TextAlign
                                                                          .center,
                                                                  color:
                                                                      subTextColor,
                                                                  bold:
                                                                      FontWeight
                                                                          .w400),
                                                            ],
                                                          ),
                                                        ),
                                                      )),
                                                ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 2.h,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Checkbox(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(0.4.h),
                                            ),
                                            visualDensity: const VisualDensity(
                                                vertical: -4, horizontal: -4),
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            checkColor: whiteColor,
                                            activeColor: primaryBlueColor,
                                            value: signUpFormController
                                                .checkBoxValue,
                                            onChanged: (value) {
                                              signUpFormController
                                                  .checkBoxValue = value!;
                                              signUpFormController.update();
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
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 10.sp),
                                                    children: [
                                                      TextSpan(
                                                        recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap = () {
                                                                Get.toNamed(Routes
                                                                    .TERMS_AND_CONDITIONS);
                                                              },
                                                        text:
                                                            "Terms & Conditions",
                                                        style: TextStyle(
                                                          color: blackColor,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                          fontSize: 10.sp,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: " and ",
                                                        style: TextStyle(
                                                          color: blackColor,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          fontSize: 10.sp,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap = () {
                                                                Get.toNamed(Routes
                                                                    .PRIVACY_POLICY);
                                                              },
                                                        text:
                                                            "Privacy Policies",
                                                        style: TextStyle(
                                                          color: blackColor,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                          fontSize: 10.sp,
                                                        ),
                                                      ),
                                                    ])),
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                    SizedBox(
                      height: 6.h,
                    ),
                    signUpFormController.isLoading == false
                        ? SubmitButtonHelper(
                            text: signUpFormController.currentStep == 2
                                ? "Sign Up"
                                : "Next",
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              if (signUpFormController.currentStep == 0) {
                                if (Validators().validateFirstName(
                                        signUpFormController
                                            .firstNameController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateFirstName(signUpFormController
                                          .firstNameController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validateLastName(
                                        signUpFormController
                                            .lastNameController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateLastName(signUpFormController
                                          .lastNameController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validateEmailForm(
                                        signUpFormController
                                            .emailController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateEmailForm(signUpFormController
                                          .emailController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validatePhone(
                                        signUpFormController
                                            .phoneController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validatePhone(signUpFormController
                                          .phoneController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validatePassword(
                                        signUpFormController
                                            .passwordController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validatePassword(signUpFormController
                                          .passwordController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validateConfirmPassword(
                                        signUpFormController
                                            .confirmPasswordController.text,
                                        signUpFormController
                                            .passwordController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateConfirmPassword(
                                          signUpFormController
                                              .confirmPasswordController.text,
                                          signUpFormController
                                              .passwordController.text)
                                      .toString());
                                  return;
                                }
                                signUpFormController.currentStep =
                                    signUpFormController.currentStep + 1;
                                signUpFormController.update();
                              } else if (signUpFormController.currentStep ==
                                  1) {
                                if (signUpFormController.imageFileList?.isEmpty ==
                                    true) {
                                  DioClient.get().toast(
                                      "Please upload at least one image");
                                } else if (signUpFormController
                                    .imageFileList!.length
                                    .isGreaterThan(10)) {
                                  DioClient.get()
                                      .toast("You can only upload 10 images");
                                } else if (Validators().validateTruckNo(
                                        signUpFormController
                                            .truckNumberController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateTruckNo(signUpFormController
                                          .truckNumberController.text)
                                      .toString());
                                  return;
                                } else if (Validators().validateType(signUpFormController.typeController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateType(signUpFormController
                                          .typeController.text)
                                      .toString());
                                  return;
                                } else if (Validators().validateLength(
                                        signUpFormController
                                            .lengthController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateLength(signUpFormController
                                          .lengthController.text)
                                      .toString());
                                  return;
                                } else if (Validators().validateWidth(signUpFormController.widthController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateWidth(signUpFormController
                                          .widthController.text)
                                      .toString());
                                  return;
                                } else if (Validators().validateHeight(
                                        signUpFormController.heightController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateHeight(signUpFormController
                                          .heightController.text)
                                      .toString());
                                  return;
                                } else if (Validators().validateWeight(signUpFormController.weightController.text) != null) {
                                  DioClient.get().toast(Validators()
                                      .validateWeight(signUpFormController
                                          .weightController.text)
                                      .toString());
                                  return;
                                } else if (Validators().validatePrice(signUpFormController.priceController.text) != null) {
                                  DioClient.get().toast(Validators()
                                      .validatePrice(signUpFormController
                                          .priceController.text)
                                      .toString());
                                  return;
                                } else if (signUpFormController.isImageApiHit == true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else {
                                  signUpFormController.currentStep =
                                      signUpFormController.currentStep + 1;
                                  signUpFormController.update();
                                }
                              } else if (signUpFormController.currentStep ==
                                  2) {
                                if (Validators().validateDlNumber(
                                        signUpFormController
                                            .dlNumberController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateDlNumber(signUpFormController
                                          .dlNumberController.text)
                                      .toString());
                                  return;
                                } else if (signUpFormController.frontImage ==
                                    null) {
                                  DioClient.get()
                                      .toast("Please upload front image");
                                } else if (signUpFormController.backImage ==
                                    null) {
                                  DioClient.get()
                                      .toast("Please upload back image");
                                } else if (signUpFormController.checkBoxValue ==
                                    false) {
                                  DioClient.get().toast(
                                      "Please accept Terms & Conditions and Privacy Policies");
                                  return;
                                } else if (signUpFormController.isImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else if (signUpFormController
                                        .isBackImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else {
                                  signUpFormController.isLoading = true;
                                  signUpFormController.individualSignUpApi();
                                  signUpFormController.update();
                                }
                              } else {
                                Get.offAllNamed(Routes.HOME_SCREEN);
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
                          onTap: () {
                            Get.offAllNamed(Routes.LOGIN_SCREEN);
                          },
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
              )),
        );
      },
    );
  }
}
