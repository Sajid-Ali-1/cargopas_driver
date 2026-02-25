import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:country_list_pick/country_selection_theme.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/countryListPick.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/validators.dart';
import '../../theme/app_colors.dart';
import 'company_edit_profile_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class CompanyEditProfilePage extends GetView<CompanyEditProfileController> {
  final CompanyEditProfileController companyEditProfileController =
      Get.find<CompanyEditProfileController>();

  CompanyEditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: companyEditProfileController,
        builder: (_) {
          return InitialTypeHelper.type == 1
              ? GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                  },
                  child: ScreenSafeArea(
                      appBar: customAppBar(
                          color: primaryBlueColor,
                          weight: FontWeight.w600,
                          title: "Edit Profile",
                          onTap: () {
                            Get.back();
                          }),
                      child: companyEditProfileController
                                  .companyProfileResponse.body ==
                              null
                          ? Center(
                              child: CircularProgressIndicator(
                                  color: primaryBlueColor))
                          : Padding(
                              padding: EdgeInsets.only(
                                  left: 4.w,
                                  right: 4.w,
                                  bottom: 2.h,
                                  top: 0.6.h),
                              child: ListView(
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
                                    controller: companyEditProfileController
                                        .companyNameController,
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
                                    labelText: "Register License",
                                    textInputFormatter: [
                                      LengthLimitingTextInputFormatter(16),
                                      FilteringTextInputFormatter.deny(
                                          RegExp(r'[^\w\s]'))
                                    ],
                                    controller: companyEditProfileController
                                        .registerLicenseController,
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
                                    textInputFormatter: [
                                      FilteringTextInputFormatter.deny(RegExp(
                                          '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'))
                                    ],
                                    readonly: true,
                                    controller: companyEditProfileController
                                        .emailController,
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
                                    hintText: "Enter here",
                                    labelText: "Phone",
                                    readonly: true,
                                    controller: companyEditProfileController
                                        .phoneController,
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
                                          // initialSelection: companyEditProfileController.selectedCountryCode.toString(),
                                          initialSelection:
                                              companyEditProfileController
                                                  .companyProfileResponse
                                                  .body
                                                  ?.country_code
                                                  .toString(),

                                          onChanged:
                                              companyEditProfileController
                                                  .onCountryChange,
                                        ),
                                      ],
                                    ),
                                    borderRadius: 2.w,
                                    textInputAction: TextInputAction.done,
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      companyEditProfileController
                                          .showPicker(context);
                                      companyEditProfileController.update();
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
                                              SvgPicture.asset(
                                                  "assets/images/add_icon.svg"),
                                              SizedBox(width: 4.w),
                                              SizedBox(
                                                width: 70.w,
                                                child: TextWidget(
                                                    text: companyEditProfileController
                                                            .selectedImagePath ??
                                                        "Business Registration Document",
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    size: 10.sp,
                                                    alignment: TextAlign.start,
                                                    color: subTextColor,
                                                    bold: FontWeight.w400),
                                              ),
                                            ],
                                          ),
                                        )),
                                  ),
                                  SizedBox(
                                    height: 22.h,
                                  ),
                                  companyEditProfileController.isLoading == true
                                      ? Center(
                                          child: CircularProgressIndicator(
                                            color: primaryBlueColor,
                                          ),
                                        )
                                      : SubmitButtonHelper(
                                          text: "Submit",
                                          onTap: () {
                                            if (Validators().validateFirstName(
                                                    companyEditProfileController
                                                        .companyNameController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateFirstName(
                                                      companyEditProfileController
                                                          .companyNameController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validateLastName(
                                                    companyEditProfileController
                                                        .registerLicenseController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateLastName(
                                                      companyEditProfileController
                                                          .registerLicenseController
                                                          .text)
                                                  .toString());
                                              return;
                                            } else if (companyEditProfileController
                                                    .isbusinessRegistrationApiHit ==
                                                true) {
                                              DioClient.get()
                                                  .toast("Loading...");
                                              return;
                                            } else {
                                              companyEditProfileController
                                                  .isLoading = true;
                                              companyEditProfileController
                                                  .editProfileApi();
                                              companyEditProfileController
                                                  .update();
                                            }
                                          })
                                ],
                              ),
                            )),
                )
              : InitialTypeHelper.type == 2
                  ? GestureDetector(
                      onTap: () {
                        FocusScope.of(context).unfocus();
                      },
                      child: ScreenSafeArea(
                          backgroundColor: Colors.white,
                          appBar: customAppBar(
                              onTap: () {
                                if (companyEditProfileController.currentStep <=
                                    0) {
                                  Get.back();
                                } else {
                                  companyEditProfileController.currentStep =
                                      companyEditProfileController.currentStep -
                                          1;
                                }
                                print(
                                    "companyEditProfileController.currentStep-->${companyEditProfileController.currentStep}");
                                companyEditProfileController.update();
                              },
                              color: primaryBlueColor,
                              actions: [
                                GestureDetector(
                                  onTap: () {
                                    if (companyEditProfileController
                                            .currentStep ==
                                        0) {
                                      companyEditProfileController.isSave =
                                          true;
                                      if (Validators().validateFirstName(
                                              companyEditProfileController
                                                  .firstNameController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateFirstName(
                                                companyEditProfileController
                                                    .firstNameController.text)
                                            .toString());
                                        return;
                                      }
                                      if (Validators().validateLastName(
                                              companyEditProfileController
                                                  .lastNameController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateLastName(
                                                companyEditProfileController
                                                    .lastNameController.text)
                                            .toString());
                                        return;
                                      }
                                      companyEditProfileController
                                          .editProfileApi();
                                      companyEditProfileController.update();
                                    } else if (companyEditProfileController
                                            .currentStep ==
                                        1) {
                                      if (Validators().validateTruckNo(
                                              companyEditProfileController
                                                  .truckNumberController
                                                  .text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateTruckNo(
                                                companyEditProfileController
                                                    .truckNumberController.text)
                                            .toString());
                                        return;
                                      }

                                      if (Validators().validateType(
                                              companyEditProfileController
                                                  .typeController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateType(
                                                companyEditProfileController
                                                    .typeController.text)
                                            .toString());
                                        return;
                                      }
                                      if (Validators().validateLength(
                                              companyEditProfileController
                                                  .lengthController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateLength(
                                                companyEditProfileController
                                                    .lengthController.text)
                                            .toString());
                                        return;
                                      }
                                      if (Validators().validateWidth(
                                              companyEditProfileController
                                                  .widthController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateWidth(
                                                companyEditProfileController
                                                    .widthController.text)
                                            .toString());
                                        return;
                                      }
                                      if (Validators().validateHeight(
                                              companyEditProfileController
                                                  .heightController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateHeight(
                                                companyEditProfileController
                                                    .heightController.text)
                                            .toString());
                                        return;
                                      }
                                      if (Validators().validateWeight(
                                              companyEditProfileController
                                                  .weightController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateWeight(
                                                companyEditProfileController
                                                    .weightController.text)
                                            .toString());
                                        return;
                                      }
                                      if (Validators().validatePrice(
                                              companyEditProfileController
                                                  .priceController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validatePrice(
                                                companyEditProfileController
                                                    .priceController.text)
                                            .toString());
                                        return;
                                      } else if (companyEditProfileController
                                          .imageFileList!.length
                                          .isGreaterThan(10)) {
                                        DioClient.get().toast(
                                            "You can only upload 10 images");
                                      } else if (companyEditProfileController
                                              .isImageApiHit ==
                                          true) {
                                        DioClient.get().toast("Loading...");
                                        return;
                                      } else {
                                        companyEditProfileController
                                            .isVehicleSave = true;
                                        companyEditProfileController
                                            .editTruckApi();
                                        companyEditProfileController.update();
                                      }
                                    } else if (companyEditProfileController
                                            .currentStep ==
                                        2) {
                                      if (Validators().validateDlNumber(
                                              companyEditProfileController
                                                  .dlNumberController.text) !=
                                          null) {
                                        DioClient.get().toast(Validators()
                                            .validateDlNumber(
                                                companyEditProfileController
                                                    .dlNumberController.text)
                                            .toString());
                                        return;
                                      } else if (companyEditProfileController
                                              .isImageApiHit ==
                                          true) {
                                        DioClient.get().toast("Loading...");
                                        return;
                                      } else {
                                        companyEditProfileController
                                            .isDriverSave = true;
                                        companyEditProfileController
                                            .editDriverApi();
                                        companyEditProfileController.update();
                                      }
                                    } else {
                                      print("Navigation not working");
                                    }
                                  },
                                  child: Container(
                                    width: 22.w,
                                    height: 3.8.h,
                                    margin: EdgeInsets.only(
                                        right: 4.w,
                                        top: 1.h,
                                        bottom: 1.h,
                                        left: 2.w),
                                    decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                            colors: [
                                              HexColor("#FF8551"),
                                              HexColor("#D64610")
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight),
                                        borderRadius:
                                            BorderRadius.circular(6.w)),
                                    child: Center(
                                        child: TextWidget(
                                      text: "Save",
                                      size: 9.sp,
                                      bold: FontWeight.w500,
                                      color: Colors.white,
                                    )),
                                  ),
                                ),
                              ],
                              bottom: PreferredSize(
                                preferredSize: Size(double.maxFinite, 10.h),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 6.w, vertical: 3.h),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              companyEditProfileController
                                                          .currentStep ==
                                                      0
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
                                                    color: companyEditProfileController
                                                                .currentStep ==
                                                            0
                                                        ? orangeLabelColor
                                                        : subTextColor,
                                                    alignment: TextAlign.center,
                                                  ),
                                                  TextWidget(
                                                    text: "Information",
                                                    size: 8.sp,
                                                    bold: FontWeight.w400,
                                                    color: companyEditProfileController
                                                                .currentStep ==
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
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              companyEditProfileController
                                                          .currentStep ==
                                                      1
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
                                                    color: companyEditProfileController
                                                                .currentStep ==
                                                            1
                                                        ? orangeLabelColor
                                                        : subTextColor,
                                                    alignment: TextAlign.center,
                                                  ),
                                                  TextWidget(
                                                    text: "Information",
                                                    size: 8.sp,
                                                    bold: FontWeight.w400,
                                                    color: companyEditProfileController
                                                                .currentStep ==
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
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              companyEditProfileController
                                                          .currentStep ==
                                                      2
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
                                                    color: companyEditProfileController
                                                                .currentStep ==
                                                            2
                                                        ? orangeLabelColor
                                                        : subTextColor,
                                                    alignment: TextAlign.center,
                                                  ),
                                                  TextWidget(
                                                    text: "Documents",
                                                    size: 8.sp,
                                                    bold: FontWeight.w400,
                                                    color: companyEditProfileController
                                                                .currentStep ==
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
                                          companyEditProfileController
                                              .steps.length,
                                          (index) => Row(
                                            children: [
                                              Container(
                                                width: 1.5.h,
                                                height: 4.w,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: index ==
                                                          companyEditProfileController
                                                              .currentStep
                                                      ? HexColor("#FF6801")
                                                      : HexColor("#00B4C3"),
                                                ),
                                              ),
                                              if (index <
                                                  companyEditProfileController
                                                          .steps.length -
                                                      1)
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
                              title: "Edit Profile"),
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
                                companyEditProfileController.currentStep == 0
                                    ? Column(
                                        children: [
                                          TextFieldWidget(
                                            labelTextFontWeight:
                                                FontWeight.w600,
                                            hintText: "Enter here",
                                            labelText: "First name",
                                            textInputFormatter: [
                                              FilteringTextInputFormatter.deny(
                                                  (RegExp(r'[^a-zA-Z]')))
                                            ],
                                            controller:
                                                companyEditProfileController
                                                    .firstNameController,
                                            contentPadding: EdgeInsets.only(
                                                top: 2.h, bottom: 2.h),
                                            hintStyle: TextStyle(
                                                color: hintTextColor,
                                                fontSize: 10.sp),
                                            style: TextStyle(
                                                color: blackColor,
                                                fontSize: 12.sp),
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
                                            textInputAction:
                                                TextInputAction.next,
                                          ),
                                          SizedBox(
                                            height: 4.h,
                                          ),
                                          TextFieldWidget(
                                            labelTextFontWeight:
                                                FontWeight.w600,
                                            hintText: "Enter here",
                                            labelText: "Last name",
                                            textInputFormatter: [
                                              FilteringTextInputFormatter.deny(
                                                  (RegExp(r'[^a-zA-Z]')))
                                            ],
                                            controller:
                                                companyEditProfileController
                                                    .lastNameController,
                                            contentPadding: EdgeInsets.only(
                                                top: 2.h, bottom: 2.h),
                                            hintStyle: TextStyle(
                                                color: hintTextColor,
                                                fontSize: 10.sp),
                                            style: TextStyle(
                                                color: blackColor,
                                                fontSize: 12.sp),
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
                                            textInputAction:
                                                TextInputAction.next,
                                          ),
                                          SizedBox(
                                            height: 4.h,
                                          ),
                                          TextFieldWidget(
                                            labelTextFontWeight:
                                                FontWeight.w600,
                                            hintText: "Enter here",
                                            labelText: "Email",
                                            textInputFormatter: [
                                              FilteringTextInputFormatter.deny(
                                                  RegExp(
                                                      '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'))
                                            ],
                                            readonly: true,
                                            controller:
                                                companyEditProfileController
                                                    .emailController,
                                            contentPadding: EdgeInsets.only(
                                                top: 2.h, bottom: 2.h),
                                            hintStyle: TextStyle(
                                                color: hintTextColor,
                                                fontSize: 10.sp),
                                            style: TextStyle(
                                                color: blackColor,
                                                fontSize: 12.sp),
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
                                            textInputAction:
                                                TextInputAction.next,
                                          ),
                                          SizedBox(
                                            height: 4.h,
                                          ),
                                          TextFieldWidget(
                                            labelTextFontWeight:
                                                FontWeight.w600,
                                            hintText: "Enter here",
                                            labelText: "Phone",
                                            // readonly: true,
                                            controller:
                                                companyEditProfileController
                                                    .phoneController,
                                            contentPadding: EdgeInsets.only(
                                                top: 2.h, bottom: 2.h),
                                            hintStyle: TextStyle(
                                                color: hintTextColor,
                                                fontSize: 10.sp),
                                            style: TextStyle(
                                                color: blackColor,
                                                fontSize: 12.sp),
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
                                                companyEditProfileController
                                                            .companyProfileResponse
                                                            .body ==
                                                        null
                                                    ? const SizedBox()
                                                    : CountryListPick(
                                                        appBar: AppBar(
                                                            backgroundColor:
                                                                Colors.white,
                                                            elevation: 0,
                                                            centerTitle: true,
                                                            actions: [
                                                              GestureDetector(
                                                                onTap: () {
                                                                  Get.back();
                                                                },
                                                                child: Padding(
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          top: 2
                                                                              .h,
                                                                          right:
                                                                              4.w),
                                                                  child:
                                                                      TextWidget(
                                                                    text:
                                                                        "Done",
                                                                    size: 12.sp,
                                                                    bold: FontWeight
                                                                        .w500,
                                                                    color: Colors
                                                                        .black,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                            title: TextWidget(
                                                              text:
                                                                  "Country code",
                                                              size: 12.sp,
                                                              bold: FontWeight
                                                                  .w600,
                                                              color:
                                                                  primaryBlueColor,
                                                            )),
                                                        theme: CountryTheme(
                                                          isShowFlag: true,
                                                          isShowTitle: false,
                                                          isShowCode: true,
                                                          isDownIcon: true,
                                                          showEnglishName: true,
                                                        ),
                                                        // initialSelection: companyEditProfileController.selectedCountryCode.toString(),
                                                        initialSelection:
                                                            companyEditProfileController
                                                                .individualProfileResponse
                                                                .body
                                                                ?.country_code
                                                                .toString(),

                                                        onChanged:
                                                            companyEditProfileController
                                                                .onCountryChange,
                                                      ),
                                              ],
                                            ),
                                            borderRadius: 2.w,
                                            textInputAction:
                                                TextInputAction.done,
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                        ],
                                      )
                                    : companyEditProfileController
                                                .currentStep ==
                                            1
                                        ? Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                height: 14.h,
                                                width: double.infinity,
                                                child: Row(
                                                  children: [
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          right: 4.w,
                                                          top: 1.h,
                                                          left: 2.w),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          companyEditProfileController
                                                              .showPickerTruck(
                                                                  context);
                                                        },
                                                        child: DottedBorder(
                                                            options:
                                                                RectDottedBorderOptions(
                                                              dashPattern: const [
                                                                6,
                                                                4
                                                              ],
                                                              color:
                                                                  hintTextColor,
                                                              strokeWidth:
                                                                  0.2.w,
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
                                                                  SizedBox(
                                                                      height:
                                                                          1.h),
                                                                  TextWidget(
                                                                      text:
                                                                          "Add truck images",
                                                                      size:
                                                                          8.sp,
                                                                      alignment:
                                                                          TextAlign
                                                                              .center,
                                                                      color:
                                                                          subTextColor,
                                                                      bold: FontWeight
                                                                          .w400),
                                                                ],
                                                              ),
                                                            )),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 58.w,
                                                      child: ListView.builder(
                                                        itemCount:
                                                            companyEditProfileController
                                                                .truckImagesUrl
                                                                .length,
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        shrinkWrap: true,
                                                        itemBuilder:
                                                            (context, i) {
                                                          final truckImage =
                                                              companyEditProfileController
                                                                  .truckImagesUrl[i];
                                                          return Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    right:
                                                                        1.4.w),
                                                            child: Stack(
                                                              alignment:
                                                                  Alignment
                                                                      .topRight,
                                                              children: [
                                                                Container(
                                                                  width: 26.w,
                                                                  height: 16.h,
                                                                  margin: EdgeInsets
                                                                      .only(
                                                                          right: 2
                                                                              .w,
                                                                          top: 1
                                                                              .h),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            1.h),
                                                                    // image: DecorationImage(image: NetworkImage(truckImage?.truckImage ?? ""), fit: BoxFit.fill),
                                                                  ),
                                                                  child:
                                                                      ClipRRect(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            1.h),
                                                                    child: Image
                                                                        .network(
                                                                      truckImage,
                                                                      fit: BoxFit
                                                                          .fill,
                                                                      loadingBuilder: (BuildContext context,
                                                                          Widget
                                                                              child,
                                                                          ImageChunkEvent?
                                                                              loadingProgress) {
                                                                        if (loadingProgress ==
                                                                            null) {
                                                                          return child; // If the image is fully loaded, display it
                                                                        } else {
                                                                          return Shimmer
                                                                              .fromColors(
                                                                            baseColor:
                                                                                Colors.grey.shade400.withOpacity(0.5),
                                                                            highlightColor:
                                                                                Colors.grey.shade100,
                                                                            child:
                                                                                Container(
                                                                              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.rectangle),
                                                                            ),
                                                                          );
                                                                        }
                                                                      },
                                                                    ),
                                                                  ),
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    companyEditProfileController
                                                                        .truckImagesUrl
                                                                        .removeAt(
                                                                            i);
                                                                    companyEditProfileController
                                                                        .update();
                                                                  },
                                                                  child: SvgPicture
                                                                      .asset(
                                                                          "assets/images/cross_icon.svg"),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: 4.h,
                                              ),
                                              TextFieldWidget(
                                                labelTextFontWeight:
                                                    FontWeight.w600,
                                                hintText: "Enter here",
                                                labelText: "Truck No.",
                                                textInputFormatter: [
                                                  LengthLimitingTextInputFormatter(
                                                      15),
                                                  FilteringTextInputFormatter
                                                      .deny(RegExp(
                                                          r'[^\w\s]')), // Deny special characters and emoji
                                                ],
                                                controller:
                                                    companyEditProfileController
                                                        .truckNumberController,
                                                contentPadding: EdgeInsets.only(
                                                    top: 2.h, bottom: 2.h),
                                                hintStyle: TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 10.sp),
                                                style: TextStyle(
                                                    color: blackColor,
                                                    fontSize: 12.sp),
                                                prefixIcon: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    SvgPicture.asset(
                                                        "assets/images/truck_textfield.svg"),
                                                    SizedBox(width: 4.w),
                                                    Container(
                                                      height: 2.8.h,
                                                      width: 0.2.w,
                                                      color:
                                                          HexColor("#45648B"),
                                                    )
                                                  ],
                                                ),
                                                borderRadius: 2.w,
                                                textInputAction:
                                                    TextInputAction.next,
                                              ),
                                              SizedBox(
                                                height: 4.h,
                                              ),
                                              SizedBox(
                                                width: double.infinity,
                                                child: DropdownButton<String>(
                                                    icon:
                                                        const SizedBox.shrink(),
                                                    isExpanded: true,
                                                    underline:
                                                        const SizedBox.shrink(),
                                                    items:
                                                        companyEditProfileController
                                                            .getTruckTypeResponse
                                                            .body
                                                            ?.map((value) {
                                                      return DropdownMenuItem(
                                                        value: value.name,
                                                        child: Text(
                                                            value
                                                                .name
                                                                .toString(),
                                                            style: TextStyle(
                                                                color: HexColor(
                                                                    "464651"),
                                                                fontSize: 12.sp,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis)),
                                                      );
                                                    }).toList(),
                                                    hint: TextFieldWidget(
                                                      labelTextFontWeight:
                                                          FontWeight.w600,
                                                      hintText: "Select",
                                                      labelText: "Type",
                                                      controller:
                                                          companyEditProfileController
                                                              .typeController,
                                                      contentPadding:
                                                          EdgeInsets.only(
                                                              top: 2.h,
                                                              bottom: 2.h),
                                                      hintStyle: TextStyle(
                                                          color: hintTextColor,
                                                          fontSize: 10.sp),
                                                      readonly: true,
                                                      suffixIcon:
                                                          companyEditProfileController
                                                                  .isTruckType
                                                              ? Padding(
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          left:
                                                                              20.w),
                                                                  child: Icon(
                                                                    Icons
                                                                        .keyboard_arrow_up_outlined,
                                                                    color: Colors
                                                                        .black,
                                                                    size: 3.h,
                                                                  ),
                                                                )
                                                              : Padding(
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          left:
                                                                              20.w),
                                                                  child: Icon(
                                                                    Icons
                                                                        .keyboard_arrow_down_outlined,
                                                                    color: Colors
                                                                        .black,
                                                                    size: 3.h,
                                                                  ),
                                                                ),
                                                      style: TextStyle(
                                                          color: blackColor,
                                                          fontSize: 12.sp),
                                                      prefixIcon: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          SvgPicture.asset(
                                                              "assets/images/truck_textfield.svg"),
                                                          SizedBox(width: 4.w),
                                                          Container(
                                                            height: 2.8.h,
                                                            width: 0.2.w,
                                                            color: HexColor(
                                                                "#45648B"),
                                                          )
                                                        ],
                                                      ),
                                                      borderRadius: 2.w,
                                                      textInputAction:
                                                          TextInputAction.next,
                                                    ),
                                                    itemHeight: 8.h,
                                                    menuMaxHeight: 30.h,
                                                    onChanged: (value) {
                                                      companyEditProfileController
                                                          .typeController
                                                          .text = value ?? "";
                                                      companyEditProfileController
                                                          .isTruckType = false;
                                                      companyEditProfileController
                                                          .update();
                                                    }),
                                              ),
                                              SizedBox(
                                                height: 4.h,
                                              ),
                                              TextFieldWidget(
                                                labelTextFontWeight:
                                                    FontWeight.w600,
                                                hintText: "Enter here",
                                                labelText: "Length(inches)",
                                                textInputFormatter: [
                                                  LengthLimitingTextInputFormatter(
                                                      5),
                                                ],
                                                textInputType:
                                                    TextInputType.number,
                                                controller:
                                                    companyEditProfileController
                                                        .lengthController,
                                                contentPadding: EdgeInsets.only(
                                                    top: 2.h, bottom: 2.h),
                                                hintStyle: TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 10.sp),
                                                style: TextStyle(
                                                    color: blackColor,
                                                    fontSize: 12.sp),
                                                prefixIcon: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    SvgPicture.asset(
                                                        "assets/images/dimens_textfield.svg"),
                                                    SizedBox(width: 4.w),
                                                    Container(
                                                      height: 2.8.h,
                                                      width: 0.2.w,
                                                      color:
                                                          HexColor("#45648B"),
                                                    )
                                                  ],
                                                ),
                                                borderRadius: 2.w,
                                                textInputAction:
                                                    TextInputAction.next,
                                              ),
                                              SizedBox(
                                                height: 4.h,
                                              ),
                                              TextFieldWidget(
                                                labelTextFontWeight:
                                                    FontWeight.w600,
                                                hintText: "Enter here",
                                                labelText: "Width(inches)",
                                                textInputFormatter: [
                                                  LengthLimitingTextInputFormatter(
                                                      4),
                                                ],
                                                textInputType:
                                                    TextInputType.number,
                                                controller:
                                                    companyEditProfileController
                                                        .widthController,
                                                contentPadding: EdgeInsets.only(
                                                    top: 2.h, bottom: 2.h),
                                                hintStyle: TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 10.sp),
                                                style: TextStyle(
                                                    color: blackColor,
                                                    fontSize: 12.sp),
                                                prefixIcon: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    SvgPicture.asset(
                                                        "assets/images/dimens_textfield.svg"),
                                                    SizedBox(width: 4.w),
                                                    Container(
                                                      height: 2.8.h,
                                                      width: 0.2.w,
                                                      color:
                                                          HexColor("#45648B"),
                                                    )
                                                  ],
                                                ),
                                                borderRadius: 2.w,
                                                textInputAction:
                                                    TextInputAction.next,
                                              ),
                                              SizedBox(
                                                height: 4.h,
                                              ),
                                              TextFieldWidget(
                                                labelTextFontWeight:
                                                    FontWeight.w600,
                                                hintText: "Enter here",
                                                labelText: "Height(inches)",
                                                textInputFormatter: [
                                                  LengthLimitingTextInputFormatter(
                                                      4),
                                                ],
                                                textInputType:
                                                    TextInputType.number,
                                                controller:
                                                    companyEditProfileController
                                                        .heightController,
                                                contentPadding: EdgeInsets.only(
                                                    top: 2.h, bottom: 2.h),
                                                hintStyle: TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 10.sp),
                                                style: TextStyle(
                                                    color: blackColor,
                                                    fontSize: 12.sp),
                                                prefixIcon: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    SvgPicture.asset(
                                                        "assets/images/dimens_textfield.svg"),
                                                    SizedBox(width: 4.w),
                                                    Container(
                                                      height: 2.8.h,
                                                      width: 0.2.w,
                                                      color:
                                                          HexColor("#45648B"),
                                                    )
                                                  ],
                                                ),
                                                borderRadius: 2.w,
                                                textInputAction:
                                                    TextInputAction.next,
                                              ),
                                              SizedBox(
                                                height: 4.h,
                                              ),
                                              TextFieldWidget(
                                                labelTextFontWeight:
                                                    FontWeight.w600,
                                                hintText: "Enter here",
                                                labelText:
                                                    "Weight Capacity(kg)",
                                                textInputFormatter: [
                                                  LengthLimitingTextInputFormatter(
                                                      6),
                                                ],
                                                textInputType:
                                                    TextInputType.number,
                                                controller:
                                                    companyEditProfileController
                                                        .weightController,
                                                contentPadding: EdgeInsets.only(
                                                    top: 2.h, bottom: 2.h),
                                                hintStyle: TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 10.sp),
                                                style: TextStyle(
                                                    color: blackColor,
                                                    fontSize: 12.sp),
                                                prefixIcon: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    SvgPicture.asset(
                                                        "assets/images/weight_textfield.svg"),
                                                    SizedBox(width: 4.w),
                                                    Container(
                                                      height: 2.8.h,
                                                      width: 0.2.w,
                                                      color:
                                                          HexColor("#45648B"),
                                                    )
                                                  ],
                                                ),
                                                borderRadius: 2.w,
                                                textInputAction:
                                                    TextInputAction.next,
                                              ),
                                              SizedBox(
                                                height: 4.h,
                                              ),
                                              TextFieldWidget(
                                                labelTextFontWeight:
                                                    FontWeight.w600,
                                                hintText: "Enter here",
                                                labelText: "Price/Km(₦)",
                                                textInputFormatter: [
                                                  LengthLimitingTextInputFormatter(
                                                      9),
                                                ],
                                                textInputType:
                                                    TextInputType.number,
                                                controller:
                                                    companyEditProfileController
                                                        .priceController,
                                                contentPadding: EdgeInsets.only(
                                                    top: 2.h, bottom: 2.h),
                                                hintStyle: TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 10.sp),
                                                style: TextStyle(
                                                    color: blackColor,
                                                    fontSize: 12.sp),
                                                prefixIcon: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    SvgPicture.asset(
                                                        "assets/images/price_textfield.svg"),
                                                    SizedBox(width: 4.w),
                                                    Container(
                                                      height: 2.8.h,
                                                      width: 0.2.w,
                                                      color:
                                                          HexColor("#45648B"),
                                                    )
                                                  ],
                                                ),
                                                borderRadius: 2.w,
                                                textInputAction:
                                                    TextInputAction.next,
                                              ),
                                              SizedBox(
                                                height: 2.8.h,
                                              ),
                                            ],
                                          )
                                        : companyEditProfileController
                                                    .currentStep ==
                                                2
                                            ? Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  // TextWidget(
                                                  //     text: "DL Images",
                                                  //     size: 14.sp,
                                                  //     bold: FontWeight.w600,
                                                  //     color: blackColor,
                                                  //     alignment: TextAlign.center),
                                                  // SizedBox(
                                                  //   height: 4.h,
                                                  // ),
                                                  TextFieldWidget(
                                                    labelTextFontWeight:
                                                        FontWeight.w600,
                                                    hintText: "Enter here",
                                                    labelText: "DL Number",
                                                    controller:
                                                        companyEditProfileController
                                                            .dlNumberController,
                                                    textInputFormatter: [
                                                      LengthLimitingTextInputFormatter(
                                                          15),
                                                      FilteringTextInputFormatter
                                                          .deny(RegExp(
                                                              r'[^\w\s]')), // Deny special characters and emoji
                                                    ],
                                                    contentPadding:
                                                        EdgeInsets.only(
                                                            top: 2.h,
                                                            bottom: 2.h),
                                                    hintStyle: TextStyle(
                                                        color: hintTextColor,
                                                        fontSize: 10.sp),
                                                    style: TextStyle(
                                                        color: blackColor,
                                                        fontSize: 12.sp),
                                                    prefixIcon: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        SvgPicture.asset(
                                                            "assets/images/dl_textfield.svg"),
                                                        SizedBox(width: 4.w),
                                                        Container(
                                                          height: 2.8.h,
                                                          width: 0.2.w,
                                                          color: HexColor(
                                                              "#45648B"),
                                                        )
                                                      ],
                                                    ),
                                                    borderRadius: 2.w,
                                                    textInputAction:
                                                        TextInputAction.next,
                                                  ),
                                                  SizedBox(
                                                    height: 1.h,
                                                  ),
                                                  TextWidget(
                                                      text:
                                                          "Eg: KA1234567899029",
                                                      size: 8.sp,
                                                      alignment:
                                                          TextAlign.start,
                                                      style: FontStyle.italic,
                                                      color: subTextColor,
                                                      bold: FontWeight.w400),
                                                  SizedBox(
                                                    height: 2.h,
                                                  ),
                                                  TextWidget(
                                                      text: "Upload Document",
                                                      size: 12.sp,
                                                      bold: FontWeight.w500,
                                                      color: blackColor,
                                                      alignment:
                                                          TextAlign.start),
                                                  SizedBox(
                                                    height: 2.h,
                                                  ),
                                                  Row(
                                                    children: [
                                                      companyEditProfileController
                                                                      .individualProfileResponse
                                                                      .body
                                                                      ?.driverDetails
                                                                      ?.driverDlFrontImage !=
                                                                  null &&
                                                              companyEditProfileController
                                                                      .frontImage ==
                                                                  null
                                                          ? GestureDetector(
                                                              onTap: () {
                                                                companyEditProfileController
                                                                    .frontImgSelectionPicker(
                                                                        context);
                                                                companyEditProfileController
                                                                    .update();
                                                              },
                                                              child:
                                                                  DottedBorder(
                                                                      options:
                                                                          RectDottedBorderOptions(
                                                                        dashPattern: const [
                                                                          6,
                                                                          4
                                                                        ],
                                                                        color:
                                                                            hintTextColor,
                                                                        strokeWidth:
                                                                            0.2.w,
                                                                      ),
                                                                      child:
                                                                          Container(
                                                                        height:
                                                                            20.h,
                                                                        width:
                                                                            42.w,
                                                                        decoration: const BoxDecoration(
                                                                            // image: DecorationImage(image: NetworkImage(companyEditProfileController.individualProfileResponse.body?.driverDetails?.driverDlFrontImage??""))
                                                                            ),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(1.h),
                                                                          child:
                                                                              Image.network(
                                                                            companyEditProfileController.individualProfileResponse.body?.driverDetails?.driverDlFrontImage ??
                                                                                "",
                                                                            fit:
                                                                                BoxFit.contain,
                                                                            loadingBuilder: (BuildContext context,
                                                                                Widget child,
                                                                                ImageChunkEvent? loadingProgress) {
                                                                              if (loadingProgress == null) {
                                                                                return child; // If the image is fully loaded, display it
                                                                              } else {
                                                                                return Shimmer.fromColors(
                                                                                  baseColor: Colors.grey.shade400.withOpacity(0.5),
                                                                                  highlightColor: Colors.grey.shade100,
                                                                                  child: Container(
                                                                                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.rectangle),
                                                                                  ),
                                                                                );
                                                                              }
                                                                            },
                                                                          ),
                                                                        ),
                                                                      )),
                                                            )
                                                          : companyEditProfileController
                                                                      .frontImage !=
                                                                  null
                                                              ? GestureDetector(
                                                                  onTap: () {
                                                                    companyEditProfileController
                                                                        .frontImgSelectionPicker(
                                                                            context);
                                                                    companyEditProfileController
                                                                        .update();
                                                                  },
                                                                  child:
                                                                      DottedBorder(
                                                                          options:
                                                                              RectDottedBorderOptions(
                                                                            dashPattern: const [
                                                                              6,
                                                                              4
                                                                            ],
                                                                            color:
                                                                                hintTextColor,
                                                                            strokeWidth:
                                                                                0.2.w,
                                                                          ),
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                20.h,
                                                                            width:
                                                                                42.w,
                                                                            decoration: BoxDecoration(
                                                                                image: DecorationImage(
                                                                              image: Image.file(
                                                                                companyEditProfileController.frontImage!,
                                                                                fit: BoxFit.cover,
                                                                              ).image,
                                                                            )),
                                                                          )),
                                                                )
                                                              : GestureDetector(
                                                                  onTap: () {
                                                                    companyEditProfileController
                                                                        .frontImgSelectionPicker(
                                                                            context);
                                                                    companyEditProfileController
                                                                        .update();
                                                                  },
                                                                  child:
                                                                      DottedBorder(
                                                                          options:
                                                                              RectDottedBorderOptions(
                                                                            dashPattern: const [
                                                                              6,
                                                                              4
                                                                            ],
                                                                            color:
                                                                                hintTextColor,
                                                                            strokeWidth:
                                                                                0.2.w,
                                                                          ),
                                                                          child:
                                                                              SizedBox(
                                                                            height:
                                                                                20.h,
                                                                            width:
                                                                                42.w,
                                                                            child:
                                                                                Center(
                                                                              child: Column(
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                children: [
                                                                                  SvgPicture.asset(
                                                                                    "assets/images/add_icon.svg",
                                                                                    height: 4.h,
                                                                                  ),
                                                                                  SizedBox(width: 4.w),
                                                                                  TextWidget(text: "Front DL Image", size: 10.sp, alignment: TextAlign.center, color: subTextColor, bold: FontWeight.w400),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          )),
                                                                ),
                                                      SizedBox(
                                                        width: 4.w,
                                                      ),
                                                      companyEditProfileController
                                                                      .individualProfileResponse
                                                                      .body
                                                                      ?.driverDetails
                                                                      ?.driverDlBackImage !=
                                                                  null &&
                                                              companyEditProfileController
                                                                      .backImage ==
                                                                  null
                                                          ? GestureDetector(
                                                              onTap: () {
                                                                companyEditProfileController
                                                                    .backImgSelectionPicker(
                                                                        context);
                                                                companyEditProfileController
                                                                    .update();
                                                              },
                                                              child:
                                                                  DottedBorder(
                                                                      options:
                                                                          RectDottedBorderOptions(
                                                                        dashPattern: const [
                                                                          6,
                                                                          4
                                                                        ],
                                                                        color:
                                                                            hintTextColor,
                                                                        strokeWidth:
                                                                            0.2.w,
                                                                      ),
                                                                      child:
                                                                          Container(
                                                                        height:
                                                                            20.h,
                                                                        width:
                                                                            42.w,
                                                                        decoration: const BoxDecoration(
                                                                            // image: DecorationImage(image: NetworkImage(companyEditProfileController.individualProfileResponse.body?.driverDetails?.driverDlBackImage??""))
                                                                            ),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(1.h),
                                                                          child:
                                                                              Image.network(
                                                                            companyEditProfileController.individualProfileResponse.body?.driverDetails?.driverDlBackImage ??
                                                                                "",
                                                                            fit:
                                                                                BoxFit.contain,
                                                                            loadingBuilder: (BuildContext context,
                                                                                Widget child,
                                                                                ImageChunkEvent? loadingProgress) {
                                                                              if (loadingProgress == null) {
                                                                                return child; // If the image is fully loaded, display it
                                                                              } else {
                                                                                return Shimmer.fromColors(
                                                                                  baseColor: Colors.grey.shade400.withOpacity(0.5),
                                                                                  highlightColor: Colors.grey.shade100,
                                                                                  child: Container(
                                                                                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.rectangle),
                                                                                  ),
                                                                                );
                                                                              }
                                                                            },
                                                                          ),
                                                                        ),
                                                                      )),
                                                            )
                                                          : companyEditProfileController
                                                                      .backImage !=
                                                                  null
                                                              ? GestureDetector(
                                                                  onTap: () {
                                                                    companyEditProfileController
                                                                        .backImgSelectionPicker(
                                                                            context);
                                                                    companyEditProfileController
                                                                        .update();
                                                                  },
                                                                  child:
                                                                      DottedBorder(
                                                                          options:
                                                                              RectDottedBorderOptions(
                                                                            dashPattern: const [
                                                                              6,
                                                                              4
                                                                            ],
                                                                            color:
                                                                                hintTextColor,
                                                                            strokeWidth:
                                                                                0.2.w,
                                                                          ),
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                20.h,
                                                                            width:
                                                                                42.w,
                                                                            decoration: BoxDecoration(
                                                                                image: DecorationImage(
                                                                              image: Image.file(
                                                                                companyEditProfileController.backImage!,
                                                                                fit: BoxFit.cover,
                                                                              ).image,
                                                                            )),
                                                                          )),
                                                                )
                                                              : GestureDetector(
                                                                  onTap: () {
                                                                    companyEditProfileController
                                                                        .backImgSelectionPicker(
                                                                            context);
                                                                    companyEditProfileController
                                                                        .update();
                                                                  },
                                                                  child:
                                                                      DottedBorder(
                                                                          options:
                                                                              RectDottedBorderOptions(
                                                                            dashPattern: const [
                                                                              6,
                                                                              4
                                                                            ],
                                                                            color:
                                                                                hintTextColor,
                                                                            strokeWidth:
                                                                                0.2.w,
                                                                          ),
                                                                          child:
                                                                              SizedBox(
                                                                            height:
                                                                                20.h,
                                                                            width:
                                                                                42.w,
                                                                            child:
                                                                                Center(
                                                                              child: Column(
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                children: [
                                                                                  SvgPicture.asset("assets/images/add_icon.svg", height: 4.h),
                                                                                  SizedBox(height: 2.h),
                                                                                  TextWidget(text: "Back DL Image", size: 10.sp, alignment: TextAlign.center, color: subTextColor, bold: FontWeight.w400),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          )),
                                                                ),
                                                    ],
                                                  )
                                                ],
                                              )
                                            : const SizedBox.shrink(),
                                SizedBox(
                                  height: 6.h,
                                ),
                                companyEditProfileController.isLoading == false
                                    ? SubmitButtonHelper(
                                        text: companyEditProfileController
                                                    .currentStep ==
                                                2
                                            ? "Submit"
                                            : "Next",
                                        onTap: () {
                                          FocusScope.of(context).unfocus();
                                          if (companyEditProfileController
                                                  .currentStep ==
                                              0) {
                                            companyEditProfileController
                                                .isSave = false;
                                            if (Validators().validateFirstName(
                                                    companyEditProfileController
                                                        .firstNameController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateFirstName(
                                                      companyEditProfileController
                                                          .firstNameController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validateLastName(
                                                    companyEditProfileController
                                                        .lastNameController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateLastName(
                                                      companyEditProfileController
                                                          .lastNameController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            companyEditProfileController
                                                .editProfileApi();
                                            companyEditProfileController
                                                .update();
                                          } else if (companyEditProfileController
                                                  .currentStep ==
                                              1) {
                                            if (Validators().validateTruckNo(
                                                    companyEditProfileController
                                                        .truckNumberController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateTruckNo(
                                                      companyEditProfileController
                                                          .truckNumberController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validateType(
                                                    companyEditProfileController
                                                        .typeController.text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateType(
                                                      companyEditProfileController
                                                          .typeController.text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validateLength(
                                                    companyEditProfileController
                                                        .lengthController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateLength(
                                                      companyEditProfileController
                                                          .lengthController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validateWidth(
                                                    companyEditProfileController
                                                        .widthController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateWidth(
                                                      companyEditProfileController
                                                          .widthController.text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validateHeight(
                                                    companyEditProfileController
                                                        .heightController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateHeight(
                                                      companyEditProfileController
                                                          .heightController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validateWeight(
                                                    companyEditProfileController
                                                        .weightController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateWeight(
                                                      companyEditProfileController
                                                          .weightController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validatePrice(
                                                    companyEditProfileController
                                                        .priceController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validatePrice(
                                                      companyEditProfileController
                                                          .priceController.text)
                                                  .toString());
                                              return;
                                            } else if (companyEditProfileController
                                                    .isImageApiHit ==
                                                true) {
                                              DioClient.get()
                                                  .toast("Loading...");
                                              return;
                                            }
                                            if (companyEditProfileController
                                                    .truckImagesUrl.isEmpty ==
                                                true) {
                                              DioClient.get().toast(
                                                  "Please add truck images");
                                              return;
                                            } else {
                                              companyEditProfileController
                                                  .isVehicleSave = false;
                                              companyEditProfileController
                                                  .editTruckApi();
                                              companyEditProfileController
                                                  .update();
                                            }
                                          } else if (companyEditProfileController
                                                  .currentStep ==
                                              2) {
                                            if (Validators().validateDlNumber(
                                                    companyEditProfileController
                                                        .dlNumberController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateDlNumber(
                                                      companyEditProfileController
                                                          .dlNumberController
                                                          .text)
                                                  .toString());
                                              return;
                                            } else if (companyEditProfileController
                                                    .isImageApiHit ==
                                                true) {
                                              DioClient.get()
                                                  .toast("Loading...");
                                              return;
                                            } else {
                                              companyEditProfileController
                                                  .isDriverSave = false;
                                              companyEditProfileController
                                                  .editDriverApi();
                                              companyEditProfileController
                                                  .update();
                                            }
                                          } else {
                                            print("Navigation Not Working");
                                          }
                                        })
                                    : Center(
                                        child: CircularProgressIndicator(
                                        color: primaryBlueColor,
                                      )),
                                SizedBox(
                                  height: 4.h,
                                ),
                              ],
                            ),
                          )),
                    )
                  : Container();
        });
  }
}
