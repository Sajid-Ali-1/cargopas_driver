import 'package:cargopas_driver_v1/api_collection/dio_api_method.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/hex_color.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/submit_button_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/initialHelper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../theme/app_colors.dart';
import '../home_screen_module/home_screen_controller.dart';
import 'account_info_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class AccountInfoPage extends GetView<AccountInfoController> {
  final AccountInfoController accountInfoController =
      Get.find<AccountInfoController>();
  final HomeScreenController homeScreenController =
      Get.put<HomeScreenController>(HomeScreenController());

  AccountInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: accountInfoController,
        builder: (_) {
          return ScreenSafeArea(
              appBar: customAppBar(
                color: Colors.black,
                title: "Account information",
                weight: FontWeight.w600,
                onTap: () {
                  Get.back();
                },
              ),
              child: Padding(
                padding: EdgeInsets.only(
                    left: 4.w, right: 4.w, top: 1.h, bottom: 4.h),
                child: ListView(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InitialTypeHelper.type == 1 &&
                                    homeScreenController.companyProfileResponse.body
                                            ?.companyName ==
                                        null ||
                                InitialTypeHelper.type == 2 &&
                                    homeScreenController
                                            .individualProfileResponse
                                            .body
                                            ?.firstName ==
                                        null ||
                                InitialTypeHelper.type == 4 &&
                                    homeScreenController
                                            .individualProfileResponse
                                            .body
                                            ?.firstName ==
                                        null
                            ? Shimmer.fromColors(
                                baseColor:
                                    Colors.grey.shade400.withOpacity(0.5),
                                highlightColor: Colors.grey.shade100,
                                child: TextWidget(
                                  text: "Loading....",
                                  size: 18.sp,
                                  bold: FontWeight.w600,
                                ))
                            : TextWidget(
                                text: InitialTypeHelper.type == 1
                                    ? homeScreenController
                                            .companyProfileResponse
                                            .body
                                            ?.companyName ??
                                        ""
                                    : "${homeScreenController.individualProfileResponse.body?.firstName ?? ""} ${homeScreenController.individualProfileResponse.body?.lastName ?? ""}",
                                size: 18.sp,
                                bold: FontWeight.w600,
                                color: primaryBlueColor,
                              ),
                        SizedBox(
                          height: 0.8.h,
                        ),
                        TextWidget(
                          text: InitialTypeHelper.type == 1
                              ? homeScreenController
                                      .companyProfileResponse.body?.email ??
                                  ""
                              : homeScreenController
                                      .individualProfileResponse.body?.email ??
                                  "",
                          size: 10.sp,
                          bold: FontWeight.w400,
                          color: HexColor("#989898"),
                        ),
                        SizedBox(
                          height: 1.4.h,
                        ),
                        TextWidget(
                          text: "Payment Info",
                          size: 12.sp,
                          bold: FontWeight.w600,
                          color: Colors.black,
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Business Name",
                          textInputType: TextInputType.number,
                          // textInputFormatter:[
                          //   LengthLimitingTextInputFormatter(4),
                          //   FilteringTextInputFormatter.deny(RegExp(r'[^0-9.]')),
                          // ],
                          controller:
                              accountInfoController.businessNameController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: DropdownButton<String>(
                              icon: const SizedBox.shrink(),
                              isExpanded: true,
                              underline: const SizedBox.shrink(),
                              items: accountInfoController.bankListResponse.body
                                  ?.map((value) {
                                return DropdownMenuItem(
                                  value: value.name,
                                  child: Text(value.name.toString(),
                                      style: TextStyle(
                                          color: HexColor("464651"),
                                          fontSize: 12.sp,
                                          overflow: TextOverflow.ellipsis)),
                                );
                              }).toList(),
                              hint: TextFieldWidget(
                                labelTextFontWeight: FontWeight.w600,
                                hintText: "Enter here",
                                labelText: "Bank Name",
                                readonly: true,
                                textInputType: TextInputType.number,
                                textInputFormatter: [
                                  LengthLimitingTextInputFormatter(4),
                                  FilteringTextInputFormatter.deny(
                                      RegExp(r'[^0-9.]')),
                                ],
                                suffixIcon: Container(
                                    height: 2.h,
                                    width: 4.w,
                                    alignment: Alignment.centerRight,
                                    child: const Icon(
                                        Icons.keyboard_arrow_down_outlined)),
                                controller:
                                    accountInfoController.bankNameController,
                                contentPadding:
                                    EdgeInsets.only(top: 2.h, bottom: 2.h),
                                hintStyle: TextStyle(
                                    color: hintTextColor, fontSize: 10.sp),
                                style: TextStyle(
                                    color: blackColor, fontSize: 12.sp),
                                borderRadius: 2.w,
                                textInputAction: TextInputAction.next,
                              ),
                              itemHeight: 8.h,
                              menuMaxHeight: 30.h,
                              onChanged: (value) {
                                accountInfoController.bankNameController.text =
                                    value.toString();
                                accountInfoController.update();
                              }),
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Account Number",
                          textInputType: TextInputType.number,
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(16),
                            FilteringTextInputFormatter.deny(
                                RegExp(r'[^0-9.]')),
                          ],
                          controller:
                              accountInfoController.accountNumberController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 28.h,
                    ),
                    accountInfoController.isLoading == true
                        ? Center(
                            child: CircularProgressIndicator(
                                color: primaryBlueColor))
                        : SubmitButtonHelper(
                            text: "Save",
                            onTap: () {
                              if (accountInfoController
                                  .businessNameController.text.isEmpty) {
                                DioClient.get()
                                    .toast("Please enter business name");
                                return;
                              }
                              if (accountInfoController
                                  .bankNameController.text.isEmpty) {
                                DioClient.get()
                                    .toast("Please select bank name");
                                return;
                              }
                              if (accountInfoController
                                  .accountNumberController.text.isEmpty) {
                                DioClient.get()
                                    .toast("Please enter account number");
                                return;
                              }
                              if (accountInfoController.getBankAccResponse.body
                                          ?.accountNumber ==
                                      null ||
                                  accountInfoController.getBankAccResponse.body
                                          ?.accountNumber?.isEmpty ==
                                      true) {
                                accountInfoController.addBankInfo();
                              } else {
                                accountInfoController.editBankInfo();
                              }
                            })
                  ],
                ),
              ));
        });
  }
}
