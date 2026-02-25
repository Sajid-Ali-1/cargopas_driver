import 'package:country_list_pick/country_selection_theme.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:cargopas_driver_v1/app/modules/add_driver_module/add_driver_controller.dart';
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
import '../../helper_widgets/safe_area_wrapper.dart';

class AddDriverPage extends GetView<AddDriverController> {
  final AddDriverController addDriverController =
      Get.find<AddDriverController>();

  AddDriverPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: addDriverController,
        builder: (_) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: ScreenSafeArea(
              appBar: customAppBar(
                  color: Colors.black,
                  weight: FontWeight.w600,
                  title: "Add Driver",
                  onTap: () {
                    Get.back();
                  }),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 3.w),
                child: ListView(
                  children: [
                    SizedBox(
                      height: 2.h,
                    ),
                    TextFieldWidget(
                      labelTextFontWeight: FontWeight.w600,
                      hintText: "Enter here",
                      labelText: "Driver Name",
                      controller: addDriverController.driverNameController,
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
                          SvgPicture.asset("assets/images/name_textfield.svg"),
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
                          addDriverController.driverExperienceController,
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
                      controller: addDriverController.driverEmailController,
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
                      labelText: "Driver Phone",
                      controller: addDriverController.driverPhoneController,
                      contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
                      hintStyle:
                          TextStyle(color: hintTextColor, fontSize: 10.sp),
                      textInputType: TextInputType.number,
                      style: TextStyle(color: blackColor, fontSize: 12.sp),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset("assets/images/phone_textfield.svg"),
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
                                      padding:
                                          EdgeInsets.only(top: 2.h, right: 4.w),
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
                            initialSelection: addDriverController
                                .selectedCountryCode
                                .toString(),
                            onChanged: addDriverController.onCountryChange,
                          ),
                        ],
                      ),
                      borderRadius: 2.w,
                      textInputAction: TextInputAction.done,
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    Obx(
                      () => TextFieldWidget(
                        labelTextFontWeight: FontWeight.w600,
                        hintText: "Enter here",
                        labelText: "Driver Password",
                        controller:
                            addDriverController.driverPasswordController,
                        contentPadding: EdgeInsets.only(top: 2.h, bottom: 2.h),
                        hintStyle:
                            TextStyle(color: hintTextColor, fontSize: 10.sp),
                        obscureText: addDriverController.isObscure.value,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            addDriverController.isObscure.value =
                                !addDriverController.isObscure.value;
                          },
                          child: addDriverController.isObscure.value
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
                    TextFieldWidget(
                      labelTextFontWeight: FontWeight.w600,
                      hintText: "Enter here",
                      labelText: "DL Number",
                      controller: addDriverController.dlNumberController,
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
                      height: 4.h,
                    ),
                    TextWidget(
                        text: "Upload Document",
                        size: 10.sp,
                        alignment: TextAlign.start,
                        color: blackColor,
                        bold: FontWeight.w400),
                    SizedBox(
                      height: 1.h,
                    ),
                    Row(
                      children: [
                        addDriverController.frontImage != null
                            ? GestureDetector(
                                onTap: () {
                                  addDriverController
                                      .frontImgSelectionPicker(context);
                                  addDriverController.update();
                                },
                                child: DottedBorder(
                                    options: RectDottedBorderOptions(
                                      dashPattern: const [6, 4],
                                      color: hintTextColor,
                                      strokeWidth: 0.2.w,
                                    ),
                                    child: Container(
                                      height: 22.h,
                                      width: 43.w,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                        image: Image.file(
                                          addDriverController.frontImage!,
                                          fit: BoxFit.cover,
                                        ).image,
                                      )),
                                    )),
                              )
                            : GestureDetector(
                                onTap: () {
                                  addDriverController
                                      .frontImgSelectionPicker(context);
                                  addDriverController.update();
                                },
                                child: DottedBorder(
                                    options: RectDottedBorderOptions(
                                      dashPattern: const [6, 4],
                                      color: hintTextColor,
                                      strokeWidth: 0.2.w,
                                    ),
                                    child: SizedBox(
                                      height: 22.h,
                                      width: 43.w,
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
                                                alignment: TextAlign.center,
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
                        addDriverController.backImage != null
                            ? GestureDetector(
                                onTap: () {
                                  addDriverController
                                      .backImgSelectionPicker(context);
                                  addDriverController.update();
                                },
                                child: DottedBorder(
                                    options: RectDottedBorderOptions(
                                      dashPattern: const [6, 4],
                                      color: hintTextColor,
                                      strokeWidth: 0.2.w,
                                    ),
                                    child: Container(
                                      height: 22.h,
                                      width: 43.w,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                        image: Image.file(
                                          addDriverController.backImage!,
                                          fit: BoxFit.cover,
                                        ).image,
                                      )),
                                    )),
                              )
                            : GestureDetector(
                                onTap: () {
                                  addDriverController
                                      .backImgSelectionPicker(context);
                                  addDriverController.update();
                                },
                                child: DottedBorder(
                                    options: RectDottedBorderOptions(
                                      dashPattern: const [6, 4],
                                      color: hintTextColor,
                                      strokeWidth: 0.2.w,
                                    ),
                                    child: SizedBox(
                                      height: 22.h,
                                      width: 43.w,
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
                                                alignment: TextAlign.center,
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
                      height: 4.h,
                    ),
                    addDriverController.isLoading == false
                        ? SubmitButtonHelper(
                            text: "Add Driver",
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              if (Validators().validateDriverName(
                                      addDriverController
                                          .driverNameController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateDriverName(addDriverController
                                        .driverNameController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validateDriverExperience(
                                      addDriverController
                                          .driverExperienceController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateDriverExperience(
                                        addDriverController
                                            .driverExperienceController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validateEmailForm(
                                      addDriverController
                                          .driverEmailController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateEmailForm(addDriverController
                                        .driverEmailController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validatePhone(addDriverController
                                      .driverPhoneController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validatePhone(addDriverController
                                        .driverPhoneController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validatePassword(
                                      addDriverController
                                          .driverPasswordController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validatePassword(addDriverController
                                        .driverPasswordController.text)
                                    .toString());
                                return;
                              }
                              if (Validators().validateDlNumber(
                                      addDriverController
                                          .dlNumberController.text) !=
                                  null) {
                                DioClient.get().toast(Validators()
                                    .validateDlNumber(addDriverController
                                        .dlNumberController.text)
                                    .toString());
                                return;
                              } else if (addDriverController.frontImage ==
                                  null) {
                                DioClient.get()
                                    .toast("Please upload front image");
                              } else if (addDriverController.backImage ==
                                  null) {
                                DioClient.get()
                                    .toast("Please upload back image");
                              } else if (addDriverController.isImageApiHit ==
                                  true) {
                                DioClient.get().toast("Loading...");
                                return;
                              } else if (addDriverController
                                      .isBackImageApiHit ==
                                  true) {
                                DioClient.get().toast("Loading...");
                                return;
                              } else {
                                addDriverController.isLoading = true;
                                addDriverController.addDriverApi();
                                addDriverController.update();
                              }
                            })
                        : Center(
                            child: CircularProgressIndicator(
                            color: primaryBlueColor,
                          )),
                    SizedBox(
                      height: 2.h,
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}
