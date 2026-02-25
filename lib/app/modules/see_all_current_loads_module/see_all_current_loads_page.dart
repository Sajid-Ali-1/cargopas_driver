import 'package:cargopas_driver_v1/app/modules/see_all_current_loads_module/see_all_current_loads_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/CustomDivider.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../my_loads_history_module/my_loads_history_page.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class SeeAllCurrentLoadsPage extends GetView<SeeAllCurrentLoadsController> {
  final SeeAllCurrentLoadsController seeAllCurrentLoadsController =
      Get.find<SeeAllCurrentLoadsController>();

  SeeAllCurrentLoadsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: seeAllCurrentLoadsController,
      builder: (logic) {
        return ScreenSafeArea(
            backgroundColor: Colors.white,
            appBar: AppBar(
                elevation: 0.0,
                // toolbarHeight: 16.h,
                backgroundColor: whiteColor.withOpacity(0.05),
                leadingWidth: 18.w,
                leading: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                      left: 4.w,
                      right: 4.w,
                    ),
                    width: 10.w,
                    height: 5.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.h),
                    ),
                    child: Material(
                      elevation: 0.2.w, // Adjust the elevation value as needed
                      shape: const CircleBorder(),
                      child: CircleAvatar(
                        radius: 2.h,
                        backgroundColor: Colors.white,
                        child: SvgPicture.asset("assets/images/back_icon.svg"),
                      ),
                    ),
                  ),
                ),
                centerTitle: true,
                title: TextWidget(
                    text: "Current Loads",
                    size: 14.sp,
                    bold: FontWeight.w600,
                    color: Colors.black,
                    alignment: TextAlign.center)),
            child: seeAllCurrentLoadsController
                        .getCurrentLoadsResponse.body?.isEmpty ==
                    true
                ? Center(
                    child: SvgPicture.asset("assets/images/Frame.svg"),
                  )
                : seeAllCurrentLoadsController.getCurrentLoadsResponse.body ==
                        null
                    ? Shimmer.fromColors(
                        baseColor: Colors.grey.shade400.withOpacity(0.5),
                        highlightColor: Colors.grey.shade100,
                        child: ListView.builder(
                          itemCount: 1,
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                          itemBuilder: (context, index) {
                            return Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 4.w, vertical: 2.h),
                                width: double.maxFinite,
                                decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(2.w)),
                                child: ClipPath(
                                  clipper: TicketClipper(),
                                  child: AnimatedContainer(
                                    duration: const Duration(seconds: 1),
                                    width: double.maxFinite,
                                    // height: 27.h,
                                    padding: EdgeInsets.all(2.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2.w),
                                      color: Colors.grey.shade100,
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Column(
                                                  children: [
                                                    TextWidget(
                                                      text: seeAllCurrentLoadsController
                                                              .getCurrentLoadsResponse
                                                              .body?[index]
                                                              .pickupTime ??
                                                          "",
                                                      size: 10.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.50),
                                                    ),
                                                    SizedBox(
                                                      height: 1.8.h,
                                                    ),
                                                    TextWidget(
                                                      text: "13:00",
                                                      size: 10.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.50),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  width: 2.w,
                                                ),
                                                Column(
                                                  children: [
                                                    CircleAvatar(
                                                      radius: 0.8.h,
                                                      backgroundColor:
                                                          HexColor("006763"),
                                                      child: CircleAvatar(
                                                        radius: 0.3.h,
                                                        backgroundColor:
                                                            Colors.white,
                                                      ),
                                                    ),
                                                    Center(
                                                      child: Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 0.8.w,
                                                                top: 0.1.h),
                                                        height: 2.4.h,
                                                        width: 1.6.w,
                                                        child: CustomPaint(
                                                          painter:
                                                              DottedLinePainter(
                                                                  isVertical:
                                                                      true),
                                                        ),
                                                      ),
                                                    ),
                                                    CircleAvatar(
                                                      radius: 0.8.h,
                                                      backgroundColor:
                                                          HexColor("F2622A"),
                                                      child: CircleAvatar(
                                                        radius: 0.3.h,
                                                        backgroundColor:
                                                            Colors.white,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  width: 1.4.w,
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    TextWidget(
                                                      text: seeAllCurrentLoadsController
                                                              .getCurrentLoadsResponse
                                                              .body?[index]
                                                              .pickupAddress ??
                                                          "",
                                                      size: 10.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black,
                                                    ),
                                                    SizedBox(
                                                      height: 2.h,
                                                    ),
                                                    TextWidget(
                                                      text: seeAllCurrentLoadsController
                                                              .getCurrentLoadsResponse
                                                              .body?[index]
                                                              .dropAddress ??
                                                          "",
                                                      size: 10.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(bottom: 4.h),
                                              child: Row(
                                                children: [
                                                  TextWidget(
                                                    text:
                                                        "₦ ${seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].price ?? "0.00"}",
                                                    size: 12.sp,
                                                    bold: FontWeight.w600,
                                                    color: primaryBlueColor,
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 1.w),
                                          height: 0.4.h,
                                          width: double.maxFinite,
                                          child: CustomPaint(
                                            painter: DottedLinePainter(
                                                isVertical: false),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.w),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                      "assets/images/Location.svg"),
                                                  SizedBox(
                                                    width: 1.w,
                                                  ),
                                                  TextWidget(
                                                    text:
                                                        "${seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].distance ?? ""} km",
                                                    size: 10.sp,
                                                    bold: FontWeight.w400,
                                                    color: Colors.black
                                                        .withOpacity(0.30),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                      "assets/images/Clock.svg"),
                                                  SizedBox(
                                                    width: 1.w,
                                                  ),
                                                  TextWidget(
                                                    text: seeAllCurrentLoadsController
                                                            .getCurrentLoadsResponse
                                                            .body?[index]
                                                            .time ??
                                                        "",
                                                    size: 10.sp,
                                                    bold: FontWeight.w400,
                                                    color: Colors.black
                                                        .withOpacity(0.30),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                      "assets/images/Calender.svg"),
                                                  SizedBox(
                                                    width: 1.w,
                                                  ),
                                                  TextWidget(
                                                    text: seeAllCurrentLoadsController
                                                            .getCurrentLoadsResponse
                                                            .body?[index]
                                                            .pickupDate ??
                                                        "",
                                                    size: 10.sp,
                                                    bold: FontWeight.w400,
                                                    color: Colors.black
                                                        .withOpacity(0.30),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 1.w),
                                          height: 0.4.h,
                                          width: double.maxFinite,
                                          child: CustomPaint(
                                            painter: DottedLinePainter(
                                                isVertical: false),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                CircleAvatar(
                                                  radius: 2.2.h,
                                                ),
                                                SizedBox(
                                                  width: 2.w,
                                                ),
                                                TextWidget(
                                                  text:
                                                      "CJ Darcel Logistics Ltd.",
                                                  size: 10.sp,
                                                  bold: FontWeight.w400,
                                                  color: Colors.black,
                                                ),
                                              ],
                                            ),
                                            TextWidget(
                                              text: "Pending",
                                              size: 10.sp,
                                              bold: FontWeight.w400,
                                              color: primaryBlueColor,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ));
                          },
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: seeAllCurrentLoadsController
                                .getCurrentLoadsResponse.body?.length ??
                            0,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Get.toNamed(Routes.LOAD_DETAIL_SCREEN,
                                  arguments: seeAllCurrentLoadsController
                                      .getCurrentLoadsResponse.body?[index].id);
                            },
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 4.w),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 3.h,
                                    ),
                                    ClipPath(
                                      clipper: TicketClipper(),
                                      child: AnimatedContainer(
                                        duration: const Duration(seconds: 1),
                                        width: double.maxFinite,
                                        // height: 27.h,
                                        padding: EdgeInsets.all(2.h),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(2.w),
                                          color: Colors.grey.shade100,
                                        ),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Column(
                                                      children: [
                                                        TextWidget(
                                                          text: seeAllCurrentLoadsController
                                                                  .getCurrentLoadsResponse
                                                                  .body?[index]
                                                                  .pickupTime ??
                                                              "",
                                                          size: 10.sp,
                                                          bold: FontWeight.w400,
                                                          color: Colors.black
                                                              .withOpacity(
                                                                  0.50),
                                                        ),
                                                        SizedBox(
                                                          height: 1.8.h,
                                                        ),
                                                        TextWidget(
                                                          text: seeAllCurrentLoadsController
                                                                  .getCurrentLoadsResponse
                                                                  .body?[index]
                                                                  .dropTime ??
                                                              "",
                                                          size: 10.sp,
                                                          bold: FontWeight.w400,
                                                          color: Colors.black
                                                              .withOpacity(
                                                                  0.50),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      width: 2.w,
                                                    ),
                                                    Column(
                                                      children: [
                                                        CircleAvatar(
                                                          radius: 0.8.h,
                                                          backgroundColor:
                                                              HexColor(
                                                                  "006763"),
                                                          child: CircleAvatar(
                                                            radius: 0.3.h,
                                                            backgroundColor:
                                                                Colors.white,
                                                          ),
                                                        ),
                                                        Center(
                                                          child: Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 0.8.w,
                                                                    top: 0.1.h),
                                                            height: 2.4.h,
                                                            width: 1.6.w,
                                                            child: CustomPaint(
                                                              painter:
                                                                  DottedLinePainter(
                                                                      isVertical:
                                                                          true),
                                                            ),
                                                          ),
                                                        ),
                                                        CircleAvatar(
                                                          radius: 0.8.h,
                                                          backgroundColor:
                                                              HexColor(
                                                                  "F2622A"),
                                                          child: CircleAvatar(
                                                            radius: 0.3.h,
                                                            backgroundColor:
                                                                Colors.white,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      width: 1.4.w,
                                                    ),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        SizedBox(
                                                          width: 44.w,
                                                          child:
                                                              SingleChildScrollView(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            child: TextWidget(
                                                              text: seeAllCurrentLoadsController
                                                                      .getCurrentLoadsResponse
                                                                      .body?[
                                                                          index]
                                                                      .pickupAddress ??
                                                                  "",
                                                              size: 10.sp,
                                                              bold: FontWeight
                                                                  .w400,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: 2.h,
                                                        ),
                                                        SizedBox(
                                                          width: 44.w,
                                                          child:
                                                              SingleChildScrollView(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            child: TextWidget(
                                                              text: seeAllCurrentLoadsController
                                                                      .getCurrentLoadsResponse
                                                                      .body?[
                                                                          index]
                                                                      .dropAddress ??
                                                                  "",
                                                              size: 10.sp,
                                                              bold: FontWeight
                                                                  .w400,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                      bottom: 4.h),
                                                  child: Row(
                                                    children: [
                                                      SizedBox(
                                                        width: 18.w,
                                                        child: TextWidget(
                                                          text:
                                                              "₦ ${seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].price ?? "0.00"}",
                                                          size: 12.sp,
                                                          bold: FontWeight.w600,
                                                          color:
                                                              primaryBlueColor,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              height: 2.h,
                                            ),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 1.w),
                                              height: 0.4.h,
                                              width: double.maxFinite,
                                              child: CustomPaint(
                                                painter: DottedLinePainter(
                                                    isVertical: false),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 2.h,
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 2.w),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      SvgPicture.asset(
                                                          "assets/images/Location.svg"),
                                                      SizedBox(
                                                        width: 1.w,
                                                      ),
                                                      TextWidget(
                                                        text:
                                                            "${seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].distance ?? ""} km",
                                                        size: 10.sp,
                                                        bold: FontWeight.w400,
                                                        color: Colors.black
                                                            .withOpacity(0.30),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      SvgPicture.asset(
                                                          "assets/images/Clock.svg"),
                                                      SizedBox(
                                                        width: 1.w,
                                                      ),
                                                      TextWidget(
                                                        text:
                                                            "${seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].time ?? ""} mins",
                                                        size: 10.sp,
                                                        bold: FontWeight.w400,
                                                        color: Colors.black
                                                            .withOpacity(0.30),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      SvgPicture.asset(
                                                          "assets/images/Calender.svg"),
                                                      SizedBox(
                                                        width: 1.w,
                                                      ),
                                                      TextWidget(
                                                        text: seeAllCurrentLoadsController
                                                                .getCurrentLoadsResponse
                                                                .body?[index]
                                                                .pickupDate ??
                                                            "",
                                                        size: 10.sp,
                                                        bold: FontWeight.w400,
                                                        color: Colors.black
                                                            .withOpacity(0.30),
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 2.h,
                                            ),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 1.w),
                                              height: 0.4.h,
                                              width: double.maxFinite,
                                              child: CustomPaint(
                                                painter: DottedLinePainter(
                                                    isVertical: false),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            // Row(
                                            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            //   children: [
                                            //     Row(
                                            //       mainAxisAlignment: MainAxisAlignment.start,
                                            //       children: [
                                            //         seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].companyProfile ==null || seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].individualDriverProfile ==null?
                                            //         CircleAvatar(
                                            //             radius: 2.2.h,
                                            //             backgroundColor: Colors.grey.withOpacity(0.20),
                                            //             child: SvgPicture.asset("assets/images/drawerProfile.svg")) :
                                            //
                                            //         CircleAvatar(
                                            //           radius: 2.2.h,
                                            //           child: Image.network(
                                            //             seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].companyProfile ?? "${seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].individualDriverProfile}",
                                            //             fit: BoxFit.cover,
                                            //             loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                                            //               if (loadingProgress == null) {
                                            //                 return child; // If the image is fully loaded, display it
                                            //               } else {
                                            //                 return Shimmer.fromColors(
                                            //                   baseColor: Colors.grey.shade400.withOpacity(0.5),
                                            //                   highlightColor: Colors.grey.shade100,
                                            //                   child: Container(
                                            //                     decoration: BoxDecoration(
                                            //                         color: Colors.white,
                                            //                         shape: BoxShape.circle
                                            //                     ),
                                            //
                                            //                   ),
                                            //                 );
                                            //               }
                                            //             },
                                            //           ),
                                            //         ),
                                            //         SizedBox(width: 2.w,),
                                            //         TextWidget(
                                            //           text:seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].companyName ?? "${seeAllCurrentLoadsController.getCurrentLoadsResponse.body?[index].individualDriverName}",
                                            //           size: 10.sp,
                                            //           bold: FontWeight.w400,
                                            //           color: Colors.black,
                                            //         ),
                                            //       ],
                                            //     ),
                                            //     Container(
                                            //       width: 26.w,
                                            //       padding: EdgeInsets.symmetric(vertical: 0.6.h),
                                            //       decoration: BoxDecoration(
                                            //           color: primaryBlueColor,
                                            //           borderRadius: BorderRadius.circular(6.w)
                                            //       ),
                                            //       child: Center(
                                            //         child: TextWidget(
                                            //           text: "View",
                                            //           size: 10.sp,
                                            //           bold: FontWeight.w400,
                                            //           color: Colors.white,
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   ],
                                            // )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }));
      },
    );
  }
}
