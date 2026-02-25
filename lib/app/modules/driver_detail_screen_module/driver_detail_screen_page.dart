import 'package:cargopas_driver_v1/app/helper_widgets/hex_color.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/submit_button_helper.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import 'driver_detail_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class DriverDetailScreenPage extends GetView<DriverDetailScreenController> {
  final DriverDetailScreenController driverDetailScreenController =
      Get.find<DriverDetailScreenController>();

  DriverDetailScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: driverDetailScreenController,
        builder: (_) {
          return ScreenSafeArea(
            appBar: customAppBar(
              color: Colors.black,
              title: "Driver Detail",
              weight: FontWeight.w600,
              onTap: () {
                Get.back();
              },
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.only(left: 4.w, right: 4.w, bottom: 4.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SubmitButtonHelper(
                      text: "Edit",
                      onTap: () {
                        Get.toNamed(Routes.EDIT_DRIVER,
                                arguments: driverDetailScreenController
                                    .getDriverDetailResponse)
                            ?.then((value) => driverDetailScreenController
                                .getDriverDetailApi());
                        driverDetailScreenController.update();
                      }),
                  SizedBox(
                    height: 2.h,
                  ),
                  GestureDetector(
                    onTap: () {
                      driverDetailScreenController.removeDriverApi();
                      driverDetailScreenController.update();
                    },
                    child: TextWidget(
                        text: "Remove Driver",
                        size: 12.sp,
                        bold: FontWeight.w600,
                        color: HexColor("#FF6801"),
                        decoration: TextDecoration.underline,
                        alignment: TextAlign.center),
                  )
                ],
              ),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 5.2.h,
                        backgroundColor: primaryBlueColor,
                        child: driverDetailScreenController
                                    .getDriverDetailResponse.body?.profile ==
                                null
                            ? CircleAvatar(
                                radius: 5.h,
                                backgroundColor: Colors.grey.withOpacity(0.90),
                                child: SvgPicture.asset(
                                  "assets/images/drawerProfile.svg",
                                  color: Colors.white,
                                ))
                            : CircleAvatar(
                                radius: 5.h,
                                backgroundColor: Colors.grey.withOpacity(0.90),
                                child: ClipOval(
                                  child: Container(
                                    height: double.infinity,
                                    width: double.infinity,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.network(
                                      driverDetailScreenController
                                              .getDriverDetailResponse
                                              .body
                                              ?.profile ??
                                          "",
                                      fit: BoxFit.cover,
                                      loadingBuilder: (BuildContext context,
                                          Widget child,
                                          ImageChunkEvent? loadingProgress) {
                                        if (loadingProgress == null) {
                                          return child; // If the image is fully loaded, display it
                                        } else {
                                          return Shimmer.fromColors(
                                            baseColor: Colors.grey.shade400
                                                .withOpacity(0.5),
                                            highlightColor:
                                                Colors.grey.shade100,
                                            child: Container(
                                              decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle),
                                            ),
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                      ),
                    ),
                    SizedBox(
                      height: 1.4.h,
                    ),
                    driverDetailScreenController
                                .getDriverDetailResponse.body?.firstName ==
                            null
                        ? Shimmer.fromColors(
                            baseColor: Colors.grey.shade400.withOpacity(0.5),
                            highlightColor: Colors.grey.shade100,
                            child: Center(
                                child: TextWidget(
                              text: "Loading....",
                              size: 12.sp,
                              bold: FontWeight.w600,
                              color: Colors.black,
                            )))
                        : Center(
                            child: TextWidget(
                            text:
                                "${driverDetailScreenController.getDriverDetailResponse.body?.firstName ?? ""} ${driverDetailScreenController.getDriverDetailResponse.body?.lastName ?? ""}",
                            size: 12.sp,
                            bold: FontWeight.w600,
                            color: Colors.black,
                          )),
                    SizedBox(
                      height: 1.4.h,
                    ),
                    driverDetailScreenController
                                .getDriverDetailResponse.body?.email ==
                            null
                        ? Shimmer.fromColors(
                            baseColor: Colors.grey.shade400.withOpacity(0.5),
                            highlightColor: Colors.grey.shade100,
                            child: Center(
                                child: Container(
                                    height: 1.h,
                                    width: 24.w,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: subPrimaryBlueColor,
                                      borderRadius:
                                          BorderRadius.circular(0.4.h),
                                    ),
                                    child: TextWidget(
                                      text: driverDetailScreenController
                                              .getDriverDetailResponse
                                              .body
                                              ?.email ??
                                          "",
                                      size: 11.sp,
                                      bold: FontWeight.normal,
                                      color: HexColor("#707070"),
                                    ))))
                        : Center(
                            child: TextWidget(
                            text: driverDetailScreenController
                                    .getDriverDetailResponse.body?.email ??
                                "",
                            size: 11.sp,
                            bold: FontWeight.normal,
                            color: HexColor("#707070"),
                          )),
                    SizedBox(
                      height: 1.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset("assets/images/years.svg"),
                            SizedBox(
                              width: 1.w,
                            ),
                            driverDetailScreenController
                                        .getDriverDetailResponse
                                        .body
                                        ?.driverDetails
                                        ?.driverExperience ==
                                    null
                                ? Shimmer.fromColors(
                                    baseColor:
                                        Colors.grey.shade400.withOpacity(0.5),
                                    highlightColor: Colors.grey.shade100,
                                    child: Center(
                                        child: Container(
                                            height: 0.8.h,
                                            width: 18.w,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: subPrimaryBlueColor,
                                              borderRadius:
                                                  BorderRadius.circular(0.4.h),
                                            ),
                                            child: TextWidget(
                                              text: driverDetailScreenController
                                                      .getDriverDetailResponse
                                                      .body
                                                      ?.email ??
                                                  "",
                                              size: 11.sp,
                                              bold: FontWeight.normal,
                                              color: HexColor("#707070"),
                                            ))))
                                : TextWidget(
                                    text:
                                        "${driverDetailScreenController.getDriverDetailResponse.body?.driverDetails?.driverExperience ?? ""} years",
                                    size: 11.sp,
                                    bold: FontWeight.normal,
                                    color: HexColor("#707070"),
                                  ),
                          ],
                        ),
                        SizedBox(
                          width: 4.w,
                        ),
                        Container(
                          height: 1.4.h,
                          width: 0.2.w,
                          color: HexColor("#707070"),
                        ),
                        SizedBox(
                          width: 4.w,
                        ),
                        Row(
                          children: [
                            SvgPicture.asset("assets/images/license.svg"),
                            SizedBox(
                              width: 1.w,
                            ),
                            driverDetailScreenController.getDriverDetailResponse
                                        .body?.driverDetails?.driverDlNumber ==
                                    null
                                ? Shimmer.fromColors(
                                    baseColor:
                                        Colors.grey.shade400.withOpacity(0.5),
                                    highlightColor: Colors.grey.shade100,
                                    child: Center(
                                        child: Container(
                                            height: 0.8.h,
                                            width: 18.w,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: subPrimaryBlueColor,
                                              borderRadius:
                                                  BorderRadius.circular(0.4.h),
                                            ),
                                            child: TextWidget(
                                              text: driverDetailScreenController
                                                      .getDriverDetailResponse
                                                      .body
                                                      ?.email ??
                                                  "",
                                              size: 11.sp,
                                              bold: FontWeight.normal,
                                              color: HexColor("#707070"),
                                            ))))
                                : TextWidget(
                                    text: driverDetailScreenController
                                            .getDriverDetailResponse
                                            .body
                                            ?.driverDetails
                                            ?.driverDlNumber ??
                                        "",
                                    size: 11.sp,
                                    bold: FontWeight.normal,
                                    color: HexColor("#707070"),
                                  ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Divider(
                      color: HexColor("#EDEFEF"),
                      thickness: 0.2.h,
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    TextWidget(
                      text: "Documents",
                      size: 12.sp,
                      bold: FontWeight.w500,
                      color: Colors.black,
                    ),
                    SizedBox(
                      height: 1.2.h,
                    ),
                    Row(
                      children: [
                        driverDetailScreenController.getDriverDetailResponse
                                    .body?.driverDetails?.driverDlFrontImage !=
                                null
                            ? GestureDetector(
                                onTap: () {},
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
                                          // image: DecorationImage(image: NetworkImage(driverDetailScreenController.individualProfileResponse.body?.driverDetails?.driverDlFrontImage??""))
                                          ),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(1.h),
                                        child: Image.network(
                                          driverDetailScreenController
                                                  .getDriverDetailResponse
                                                  .body
                                                  ?.driverDetails
                                                  ?.driverDlFrontImage ??
                                              "",
                                          fit: BoxFit.contain,
                                          loadingBuilder: (BuildContext context,
                                              Widget child,
                                              ImageChunkEvent?
                                                  loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child; // If the image is fully loaded, display it
                                            } else {
                                              return Shimmer.fromColors(
                                                baseColor: Colors.grey.shade400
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
                            : GestureDetector(
                                onTap: () {},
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
                        driverDetailScreenController.getDriverDetailResponse
                                    .body?.driverDetails?.driverDlBackImage !=
                                null
                            ? GestureDetector(
                                onTap: () {},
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
                                          // image: DecorationImage(image: NetworkImage(driverDetailScreenController.individualProfileResponse.body?.driverDetails?.driverDlBackImage??""))
                                          ),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(1.h),
                                        child: Image.network(
                                          driverDetailScreenController
                                                  .getDriverDetailResponse
                                                  .body
                                                  ?.driverDetails
                                                  ?.driverDlBackImage ??
                                              "",
                                          fit: BoxFit.contain,
                                          loadingBuilder: (BuildContext context,
                                              Widget child,
                                              ImageChunkEvent?
                                                  loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child; // If the image is fully loaded, display it
                                            } else {
                                              return Shimmer.fromColors(
                                                baseColor: Colors.grey.shade400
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
                            : GestureDetector(
                                onTap: () {
                                  driverDetailScreenController.update();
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
                  ],
                ),
              ),
            ),
          );
        });
  }
}
