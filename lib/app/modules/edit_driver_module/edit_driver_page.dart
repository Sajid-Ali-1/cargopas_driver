import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'edit_driver_controller.dart';
import '../../theme/app_colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/validators.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/appbar_helper.dart';
import 'package:dotted_border/dotted_border.dart';
import '../../helper_widgets/countryListPick.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/submit_button_helper.dart';
import 'package:country_list_pick/country_selection_theme.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class EditDriverPage extends GetView<EditDriverController> {
  final EditDriverController editDriverController =
      Get.find<EditDriverController>();

  EditDriverPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: editDriverController,
        builder: (_) {
          return GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            child: ScreenSafeArea(
              appBar: customAppBar(
                color: Colors.black,
                title: "Edit Detail",
                weight: FontWeight.w600,
                onTap: () {
                  Get.back();
                },
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                      left: 4.w, right: 4.w, bottom: 2.h, top: 1.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFieldWidget(
                        labelTextFontWeight: FontWeight.w600,
                        hintText: "Enter here",
                        labelText: "Driver Name",
                        controller: editDriverController.driverNameController,
                        textInputFormatter: [
                          LengthLimitingTextInputFormatter(30),
                          FilteringTextInputFormatter.deny(
                              (RegExp(r'[^a-zA-Z\s]')))
                        ],
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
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
                        labelText: "Driver Experience (Years)",
                        textInputType: TextInputType.number,
                        textInputFormatter: [
                          LengthLimitingTextInputFormatter(4),
                          FilteringTextInputFormatter.deny(RegExp(r'[^0-9.]')),
                        ],
                        controller:
                            editDriverController.driverExperienceController,
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
                        hintStyle:
                            TextStyle(color: hintTextColor, fontSize: 10.sp),
                        style: TextStyle(color: blackColor, fontSize: 12.sp),
                        prefixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset("assets/images/driver_exp.svg"),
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
                        labelText: "Driver Email",
                        controller: editDriverController.driverEmailController,
                        readonly: true,
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
                        hintStyle:
                            TextStyle(color: hintTextColor, fontSize: 10.sp),
                        style: TextStyle(color: blackColor, fontSize: 12.sp),
                        prefixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset("assets/images/mail_outline.svg"),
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
                        controller: editDriverController.phoneController,
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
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
                            editDriverController.getDriverDetailResponse.body ==
                                    null
                                ? const SizedBox()
                                : CountryListPick(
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
                                    initialSelection: editDriverController
                                        .getDriverDetailResponse
                                        .body
                                        ?.country_code
                                        .toString(),
                                    onChanged:
                                        editDriverController.onCountryChange,
                                  ),
                          ],
                        ),
                        borderRadius: 2.w,
                        textInputAction: TextInputAction.done,
                      ),
                      SizedBox(
                        height: 4.h,
                      ),
                      TextFieldWidget(
                        labelTextFontWeight: FontWeight.w600,
                        hintText: "Enter here",
                        labelText: "DL Number",
                        controller: editDriverController.dlNumberController,
                        textInputFormatter: [
                          LengthLimitingTextInputFormatter(15),
                          FilteringTextInputFormatter.deny(RegExp(
                              r'[^\w\s]')), // Deny special characters and emoji
                        ],
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
                        hintStyle:
                            TextStyle(color: hintTextColor, fontSize: 10.sp),
                        style: TextStyle(color: blackColor, fontSize: 12.sp),
                        prefixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset("assets/images/dl_textfield.svg"),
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
                        text: "Upload Document",
                        size: 10.sp,
                        bold: FontWeight.w500,
                        color: Colors.black,
                      ),
                      SizedBox(
                        height: 1.2.h,
                      ),
                      Row(
                        children: [
                          editDriverController.getDriverDetailResponse.body
                                          ?.driverDetails?.driverDlFrontImage !=
                                      null &&
                                  editDriverController.frontImage == null
                              ? GestureDetector(
                                  onTap: () {
                                    editDriverController
                                        .frontImgSelectionPicker(context);
                                    editDriverController.update();
                                  },
                                  child: DottedBorder(
                                      options: RectDottedBorderOptions(
                                        dashPattern: const [6, 4],
                                        color: hintTextColor,
                                        strokeWidth: 0.2.w,
                                      ),
                                      child: Container(
                                        height: 20.h,
                                        width: 42.w,
                                        decoration: const BoxDecoration(
                                            // image: DecorationImage(image: NetworkImage(editDriverController.individualProfileResponse.body?.driverDetails?.driverDlFrontImage??""))
                                            ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(1.h),
                                          child: Image.network(
                                            editDriverController
                                                    .getDriverDetailResponse
                                                    .body
                                                    ?.driverDetails
                                                    ?.driverDlFrontImage ??
                                                "",
                                            fit: BoxFit.contain,
                                            loadingBuilder:
                                                (BuildContext context,
                                                    Widget child,
                                                    ImageChunkEvent?
                                                        loadingProgress) {
                                              if (loadingProgress == null) {
                                                return child; // If the image is fully loaded, display it
                                              } else {
                                                return Shimmer.fromColors(
                                                  baseColor: Colors
                                                      .grey.shade400
                                                      .withOpacity(0.5),
                                                  highlightColor:
                                                      Colors.grey.shade100,
                                                  child: Container(
                                                    decoration:
                                                        const BoxDecoration(
                                                            color: Colors.white,
                                                            shape: BoxShape
                                                                .rectangle),
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                                        ),
                                      )),
                                )
                              : editDriverController.frontImage != null
                                  ? GestureDetector(
                                      onTap: () {
                                        editDriverController
                                            .frontImgSelectionPicker(context);
                                        editDriverController.update();
                                      },
                                      child: DottedBorder(
                                          options: RectDottedBorderOptions(
                                            dashPattern: const [6, 4],
                                            color: hintTextColor,
                                            strokeWidth: 0.2.w,
                                          ),
                                          child: Container(
                                            height: 20.h,
                                            width: 42.w,
                                            decoration: BoxDecoration(
                                                image: DecorationImage(
                                              image: Image.file(
                                                editDriverController
                                                    .frontImage!,
                                                fit: BoxFit.cover,
                                              ).image,
                                            )),
                                          )),
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        editDriverController
                                            .frontImgSelectionPicker(context);
                                        editDriverController.update();
                                      },
                                      child: DottedBorder(
                                          options: RectDottedBorderOptions(
                                            dashPattern: const [6, 4],
                                            color: hintTextColor,
                                            strokeWidth: 0.2.w,
                                          ),
                                          child: SizedBox(
                                            height: 20.h,
                                            width: 42.w,
                                            child: Center(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  SvgPicture.asset(
                                                    "assets/images/add_icon.svg",
                                                    height: 4.h,
                                                  ),
                                                  SizedBox(width: 4.w),
                                                  TextWidget(
                                                      text: "Front DL Image",
                                                      size: 10.sp,
                                                      alignment:
                                                          TextAlign.center,
                                                      color: subTextColor,
                                                      bold: FontWeight.w400),
                                                ],
                                              ),
                                            ),
                                          )),
                                    ),
                          SizedBox(
                            width: 4.w,
                          ),
                          editDriverController.getDriverDetailResponse.body
                                          ?.driverDetails?.driverDlBackImage !=
                                      null &&
                                  editDriverController.backImage == null
                              ? GestureDetector(
                                  onTap: () {
                                    editDriverController
                                        .backImgSelectionPicker(context);
                                    editDriverController.update();
                                  },
                                  child: DottedBorder(
                                      options: RectDottedBorderOptions(
                                        dashPattern: const [6, 4],
                                        color: hintTextColor,
                                        strokeWidth: 0.2.w,
                                      ),
                                      child: Container(
                                        height: 20.h,
                                        width: 42.w,
                                        decoration: const BoxDecoration(
                                            // image: DecorationImage(image: NetworkImage(editDriverController.individualProfileResponse.body?.driverDetails?.driverDlBackImage??""))
                                            ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(1.h),
                                          child: Image.network(
                                            editDriverController
                                                    .getDriverDetailResponse
                                                    .body
                                                    ?.driverDetails
                                                    ?.driverDlBackImage ??
                                                "",
                                            fit: BoxFit.contain,
                                            loadingBuilder:
                                                (BuildContext context,
                                                    Widget child,
                                                    ImageChunkEvent?
                                                        loadingProgress) {
                                              if (loadingProgress == null) {
                                                return child; // If the image is fully loaded, display it
                                              } else {
                                                return Shimmer.fromColors(
                                                  baseColor: Colors
                                                      .grey.shade400
                                                      .withOpacity(0.5),
                                                  highlightColor:
                                                      Colors.grey.shade100,
                                                  child: Container(
                                                    decoration:
                                                        const BoxDecoration(
                                                            color: Colors.white,
                                                            shape: BoxShape
                                                                .rectangle),
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                                        ),
                                      )),
                                )
                              : editDriverController.backImage != null
                                  ? GestureDetector(
                                      onTap: () {
                                        editDriverController
                                            .backImgSelectionPicker(context);
                                        editDriverController.update();
                                      },
                                      child: DottedBorder(
                                          options: RectDottedBorderOptions(
                                            dashPattern: const [6, 4],
                                            color: hintTextColor,
                                            strokeWidth: 0.2.w,
                                          ),
                                          child: Container(
                                            height: 20.h,
                                            width: 42.w,
                                            decoration: BoxDecoration(
                                                image: DecorationImage(
                                              image: Image.file(
                                                editDriverController.backImage!,
                                                fit: BoxFit.cover,
                                              ).image,
                                            )),
                                          )),
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        editDriverController
                                            .backImgSelectionPicker(context);
                                        editDriverController.update();
                                      },
                                      child: DottedBorder(
                                          options: RectDottedBorderOptions(
                                            dashPattern: const [6, 4],
                                            color: hintTextColor,
                                            strokeWidth: 0.2.w,
                                          ),
                                          child: SizedBox(
                                            height: 20.h,
                                            width: 42.w,
                                            child: Center(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  SvgPicture.asset(
                                                      "assets/images/add_icon.svg",
                                                      height: 4.h),
                                                  SizedBox(height: 2.h),
                                                  TextWidget(
                                                      text: "Back DL Image",
                                                      size: 10.sp,
                                                      alignment:
                                                          TextAlign.center,
                                                      color: subTextColor,
                                                      bold: FontWeight.w400),
                                                ],
                                              ),
                                            ),
                                          )),
                                    ),
                        ],
                      ),
                      SizedBox(
                        height: 6.h,
                      ),
                      editDriverController.isLoading == false
                          ? SubmitButtonHelper(
                              text: "Update",
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                if (Validators().validateDriverName(
                                        editDriverController
                                            .driverNameController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateDriverName(editDriverController
                                          .driverNameController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validateDriverExperience(
                                        editDriverController
                                            .driverExperienceController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateDriverExperience(
                                          editDriverController
                                              .driverExperienceController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validateEmailForm(
                                        editDriverController
                                            .driverEmailController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateEmailForm(editDriverController
                                          .driverEmailController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validatePhone(
                                        editDriverController
                                            .phoneController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validatePhone(editDriverController
                                          .phoneController.text)
                                      .toString());
                                  return;
                                }
                                if (Validators().validateDlNumber(
                                        editDriverController
                                            .dlNumberController.text) !=
                                    null) {
                                  DioClient.get().toast(Validators()
                                      .validateDlNumber(editDriverController
                                          .dlNumberController.text)
                                      .toString());
                                  return;
                                } else if (editDriverController.isImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else if (editDriverController
                                        .isBackImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else {
                                  editDriverController.isLoading = true;
                                  editDriverController.editDriverApi();
                                  editDriverController.update();
                                }
                              })
                          : Center(
                              child: CircularProgressIndicator(
                                color: primaryBlueColor,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}
