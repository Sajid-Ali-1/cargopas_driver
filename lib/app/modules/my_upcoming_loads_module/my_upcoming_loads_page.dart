import 'package:cargopas_driver_v1/app/modules/my_upcoming_loads_module/my_upcoming_loads_controller.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../helper_widgets/CustomDivider.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/initialHelper.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyUpcomingLoadsPage extends GetView<MyUpcomingLoadsController> {
  final MyUpcomingLoadsController myUpcomingLoadsController =
      Get.put<MyUpcomingLoadsController>(MyUpcomingLoadsController());

  MyUpcomingLoadsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: myUpcomingLoadsController,
        builder: (context) {
          return FullScreenSafeArea(
              backgroundColor: Colors.white,
              child: myUpcomingLoadsController
                          .getMyLoadsResponse.body?.isEmpty ==
                      true
                  ? Center(
                      child: Image.asset(
                      "assets/images/no_job.png",
                      height: 30.h,
                    ))
                  : myUpcomingLoadsController.getMyLoadsResponse.body == null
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
                                        borderRadius:
                                            BorderRadius.circular(2.w),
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
                                                        text: myUpcomingLoadsController
                                                                .getMyLoadsResponse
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
                                                        text: myUpcomingLoadsController
                                                                .getMyLoadsResponse
                                                                .body?[index]
                                                                .dropTime ??
                                                            "",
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
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      TextWidget(
                                                        text: myUpcomingLoadsController
                                                                .getMyLoadsResponse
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
                                                        text: myUpcomingLoadsController
                                                                .getMyLoadsResponse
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
                                                padding: EdgeInsets.only(
                                                    bottom: 4.h),
                                                child: Row(
                                                  children: [
                                                    TextWidget(
                                                      text:
                                                          "${myUpcomingLoadsController.getMyLoadsResponse.body?[index].currencySymbol ?? ""}${myUpcomingLoadsController.getMyLoadsResponse.body?[index].price ?? "0.00"}",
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
                                                          "${myUpcomingLoadsController.getMyLoadsResponse.body?[index].distance ?? ""} km",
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
                                                      text: myUpcomingLoadsController
                                                              .getMyLoadsResponse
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
                                                      text: myUpcomingLoadsController
                                                              .getMyLoadsResponse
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
                      : CustomMaterialIndicator(
                          onRefresh: () {
                            return myUpcomingLoadsController.getLoadsApi();
                          },
                          backgroundColor: Colors.white,
                          indicatorBuilder: (context, controller) {
                            return Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: CircularProgressIndicator.adaptive(
                                strokeWidth: 2,
                                backgroundColor: primaryBlueColor,
                                value: controller.state.isLoading ? null : 1,
                              ),
                            );
                          },
                          child: ListView.builder(
                              shrinkWrap: true,
                              physics: const AlwaysScrollableScrollPhysics(),
                              itemCount: myUpcomingLoadsController
                                      .getMyLoadsResponse.body?.length ??
                                  0,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 4.w),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 3.h,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          Get.toNamed(Routes.LOAD_DETAIL_SCREEN,
                                                  arguments:
                                                      myUpcomingLoadsController
                                                          .getMyLoadsResponse
                                                          .body?[index]
                                                          .id)
                                              ?.then((value) =>
                                                  myUpcomingLoadsController
                                                      .getLoadsApi());
                                        },
                                        child: ClipPath(
                                          clipper: TicketClipper(),
                                          child: AnimatedContainer(
                                            duration:
                                                const Duration(seconds: 1),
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
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Column(
                                                          children: [
                                                            TextWidget(
                                                              text: myUpcomingLoadsController
                                                                      .getMyLoadsResponse
                                                                      .body?[
                                                                          index]
                                                                      .pickupTime ??
                                                                  "",
                                                              size: 10.sp,
                                                              bold: FontWeight
                                                                  .w400,
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                      0.50),
                                                            ),
                                                            SizedBox(
                                                              height: 1.8.h,
                                                            ),
                                                            TextWidget(
                                                              text: myUpcomingLoadsController
                                                                      .getMyLoadsResponse
                                                                      .body?[
                                                                          index]
                                                                      .dropTime ??
                                                                  "",
                                                              size: 10.sp,
                                                              bold: FontWeight
                                                                  .w400,
                                                              color: Colors
                                                                  .black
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
                                                              child:
                                                                  CircleAvatar(
                                                                radius: 0.3.h,
                                                                backgroundColor:
                                                                    Colors
                                                                        .white,
                                                              ),
                                                            ),
                                                            Center(
                                                              child: Container(
                                                                padding: EdgeInsets
                                                                    .only(
                                                                        left: 0.8
                                                                            .w,
                                                                        top: 0.1
                                                                            .h),
                                                                height: 2.4.h,
                                                                width: 1.6.w,
                                                                child:
                                                                    CustomPaint(
                                                                  painter: DottedLinePainter(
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
                                                              child:
                                                                  CircleAvatar(
                                                                radius: 0.3.h,
                                                                backgroundColor:
                                                                    Colors
                                                                        .white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        SizedBox(
                                                          width: 1.4.w,
                                                        ),
                                                        Column(
                                                          children: [
                                                            SizedBox(
                                                              width: 44.w,
                                                              child:
                                                                  SingleChildScrollView(
                                                                scrollDirection:
                                                                    Axis.horizontal,
                                                                child:
                                                                    TextWidget(
                                                                  text: myUpcomingLoadsController
                                                                          .getMyLoadsResponse
                                                                          .body?[
                                                                              index]
                                                                          .pickupAddress ??
                                                                      "",
                                                                  size: 10.sp,
                                                                  bold:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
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
                                                                child:
                                                                    TextWidget(
                                                                  text: myUpcomingLoadsController
                                                                          .getMyLoadsResponse
                                                                          .body?[
                                                                              index]
                                                                          .dropAddress ??
                                                                      "",
                                                                  size: 10.sp,
                                                                  bold:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Container(
                                                      width: 20.w,
                                                      alignment:
                                                          Alignment.centerRight,
                                                      child: TextWidget(
                                                        text:
                                                            "${myUpcomingLoadsController.getMyLoadsResponse.body?[index].currencySymbol} ${myUpcomingLoadsController.getMyLoadsResponse.body?[index].price ?? "0.00"}",
                                                        size: 12.sp,
                                                        bold: FontWeight.w600,
                                                        color: primaryBlueColor,
                                                        overflow: TextOverflow
                                                            .ellipsis,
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
                                                  height: 0.6.h,
                                                ),
                                                InitialTypeHelper.type == 1 &&
                                                        myUpcomingLoadsController
                                                                .getMyLoadsResponse
                                                                .body?[index]
                                                                .isPaid ==
                                                            0
                                                    ? Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    2.w),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          children: [
                                                            TextWidget(
                                                              text:
                                                                  "Payment is Pending From User",
                                                              size: 9.sp,
                                                              bold: FontWeight
                                                                  .w400,
                                                              color: HexColor(
                                                                  "#F2622A"),
                                                            ),
                                                          ],
                                                        ),
                                                      )
                                                    : InitialTypeHelper.type == 1 &&
                                                            myUpcomingLoadsController
                                                                    .getMyLoadsResponse
                                                                    .body?[
                                                                        index]
                                                                    .isPaid ==
                                                                1 &&
                                                            myUpcomingLoadsController
                                                                    .getMyLoadsResponse
                                                                    .body?[
                                                                        index]
                                                                    .truckId ==
                                                                null
                                                        ? Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        2.w),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                TextWidget(
                                                                  text:
                                                                      "Payment is Recieved From User",
                                                                  size: 9.sp,
                                                                  bold:
                                                                      FontWeight
                                                                          .w400,
                                                                  color:
                                                                      primaryBlueColor,
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    print(
                                                                        "Id${myUpcomingLoadsController.getMyLoadsResponse.body?[index].id}");
                                                                    myUpcomingLoadsController.getCompatibleTrucksApi(myUpcomingLoadsController
                                                                        .getMyLoadsResponse
                                                                        .body?[
                                                                            index]
                                                                        .id);
                                                                  },
                                                                  child: Container(
                                                                      padding: EdgeInsets.symmetric(vertical: 0.4.h, horizontal: 2.4.w),
                                                                      alignment: Alignment.center,
                                                                      decoration: BoxDecoration(
                                                                        color:
                                                                            primaryBlueColor,
                                                                        borderRadius:
                                                                            BorderRadius.circular(0.6.h),
                                                                      ),
                                                                      child: TextWidget(
                                                                        alignment:
                                                                            TextAlign.center,
                                                                        text:
                                                                            "Assign",
                                                                        size: 8
                                                                            .sp,
                                                                        bold: FontWeight
                                                                            .bold,
                                                                        color:
                                                                            whiteColor,
                                                                      )),
                                                                )
                                                              ],
                                                            ),
                                                          )
                                                        : (InitialTypeHelper.type ==
                                                                        2 ||
                                                                    InitialTypeHelper
                                                                            .type ==
                                                                        4) &&
                                                                myUpcomingLoadsController
                                                                        .getMyLoadsResponse
                                                                        .body?[index]
                                                                        .isPaid ==
                                                                    0
                                                            ? Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            2.w),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    TextWidget(
                                                                      text:
                                                                          "Payment is Pending From User",
                                                                      size:
                                                                          9.sp,
                                                                      bold: FontWeight
                                                                          .w400,
                                                                      color: HexColor(
                                                                          "#F2622A"),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            : (InitialTypeHelper.type == 2 || InitialTypeHelper.type == 4) && myUpcomingLoadsController.getMyLoadsResponse.body?[index].isPaid == 1
                                                                ? Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            2.w),
                                                                    child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        TextWidget(
                                                                          text:
                                                                              "Payment is Recieved From User",
                                                                          size:
                                                                              9.sp,
                                                                          bold:
                                                                              FontWeight.w400,
                                                                          color:
                                                                              primaryBlueColor,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )
                                                                : Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            2.w),
                                                                    child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        TextWidget(
                                                                          text:
                                                                              "Truck No : ${myUpcomingLoadsController.getMyLoadsResponse.body?[index].truckDetails?.truckNo}",
                                                                          size:
                                                                              10.sp,
                                                                          bold:
                                                                              FontWeight.w400,
                                                                          color:
                                                                              Colors.black,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                const SizedBox.shrink(),
                                                SizedBox(
                                                  height: 0.6.h,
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
                                                                "${myUpcomingLoadsController.getMyLoadsResponse.body?[index].distance} km",
                                                            size: 10.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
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
                                                                "${myUpcomingLoadsController.getMyLoadsResponse.body?[index].time} mins",
                                                            size: 10.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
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
                                                            text:
                                                                "${myUpcomingLoadsController.getMyLoadsResponse.body?[index].pickupDate}",
                                                            size: 10.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                        ));
        });
  }

  confirmationDialog(context) {
    showDialog(
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.8),
      context: context,
      builder: (_) {
        return StatefulBuilder(builder: (builder, setState) {
          return AlertDialog(
              contentPadding: EdgeInsets.zero,
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(1.h)),
              content: Container(
                padding: EdgeInsets.all(2.h),
                // margin: EdgeInsets.symmetric(horizontal: 6.w),
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(1.h)),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextWidget(
                        text: "Assigned",
                        size: 12.sp,
                        bold: FontWeight.w400,
                        color: Colors.black,
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Image(
                          image: const AssetImage(
                              "assets/images/bookingConfirmation.png"),
                          height: 12.h),
                      SizedBox(
                        height: 6.h,
                      ),
                      TextWidget(
                        text: "Load has assigned to the driver",
                        size: 11.sp,
                        bold: FontWeight.w500,
                        color: Colors.black,
                      ),
                      SizedBox(
                        height: 4.h,
                      ),
                      SubmitButtonHelper(
                          text: "Go To My Loads",
                          onTap: () {
                            Get.back();
                          }),
                    ],
                  ),
                ),
              ));
        });
      },
    ).then((value) => myUpcomingLoadsController.getLoadsApi());
  }
}

class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0.0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0.0);
    double ovalYOffset = 2.h;
    path.addOval(Rect.fromCircle(
        center: Offset(0.0, size.height / 2 + ovalYOffset), radius: 14.0));
    path.addOval(Rect.fromCircle(
        center: Offset(size.width, size.height / 2 + ovalYOffset),
        radius: 14.0));

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
