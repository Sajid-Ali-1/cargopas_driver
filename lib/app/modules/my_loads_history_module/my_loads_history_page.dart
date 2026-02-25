import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:cargopas_driver_v1/app/modules/my_loads_history_module/my_loads_history_controller.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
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
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyLoadsHistoryPage extends GetView<MyLoadsHistoryController> {
  final MyLoadsHistoryController myLoadsHistoryController =
      Get.put<MyLoadsHistoryController>(MyLoadsHistoryController());

  MyLoadsHistoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: myLoadsHistoryController,
        builder: (context) {
          return FullScreenSafeArea(
              backgroundColor: Colors.white,
              child: myLoadsHistoryController.getMyLoadsResponse.body?.isEmpty ==
                      true
                  ? Center(
                      child: Image.asset(
                      "assets/images/no_job.png",
                      height: 30.h,
                    ))
                  : myLoadsHistoryController.getMyLoadsResponse.body == null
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
                                                        text: myLoadsHistoryController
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
                                                        text: myLoadsHistoryController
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
                                                      SizedBox(
                                                        width: 44.w,
                                                        child:
                                                            SingleChildScrollView(
                                                          scrollDirection:
                                                              Axis.horizontal,
                                                          child: TextWidget(
                                                            text: myLoadsHistoryController
                                                                    .getMyLoadsResponse
                                                                    .body?[
                                                                        index]
                                                                    .pickupAddress ??
                                                                "",
                                                            size: 10.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black,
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
                                                            text: myLoadsHistoryController
                                                                    .getMyLoadsResponse
                                                                    .body?[
                                                                        index]
                                                                    .dropAddress ??
                                                                "",
                                                            size: 10.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black,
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
                                                            "${myLoadsHistoryController.getMyLoadsResponse.body?[index].currencySymbol ?? ""} ${myLoadsHistoryController.getMyLoadsResponse.body?[index].price ?? "0.00"}",
                                                        size: 12.sp,
                                                        bold: FontWeight.w600,
                                                        color: primaryBlueColor,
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
                                                          "${myLoadsHistoryController.getMyLoadsResponse.body?[index].distance ?? ""} km",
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
                                                      text: myLoadsHistoryController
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
                                                      text: myLoadsHistoryController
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
                            return myLoadsHistoryController.getLoadsApi();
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
                              itemCount: myLoadsHistoryController
                                      .getMyLoadsResponse.body?.length ??
                                  0,
                              itemBuilder: (context, index) {
                                var ratings = myLoadsHistoryController
                                        .getMyLoadsResponse
                                        .body?[index]
                                        .ratings ??
                                    0.0;
                                myLoadsHistoryController.formattedRatings =
                                    ratings.toInt();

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
                                                  myLoadsHistoryController
                                                      .getMyLoadsResponse
                                                      .body?[index]
                                                      .id);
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
                                                              text: myLoadsHistoryController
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
                                                              text: myLoadsHistoryController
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
                                                                  text: myLoadsHistoryController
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
                                                                  text: myLoadsHistoryController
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
                                                            "${myLoadsHistoryController.getMyLoadsResponse.body?[index].currencySymbol} ${myLoadsHistoryController.getMyLoadsResponse.body?[index].price ?? "0.00"}",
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
                                                InitialTypeHelper.type == 1
                                                    ? Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    1.w),
                                                        height: 0.4.h,
                                                        width: double.maxFinite,
                                                        child: CustomPaint(
                                                          painter:
                                                              DottedLinePainter(
                                                                  isVertical:
                                                                      false),
                                                        ),
                                                      )
                                                    : const SizedBox.shrink(),
                                                InitialTypeHelper.type == 1
                                                    ? SizedBox(
                                                        height: 0.6.h,
                                                      )
                                                    : const SizedBox.shrink(),
                                                InitialTypeHelper.type == 1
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
                                                            Row(
                                                              children: [
                                                                TextWidget(
                                                                  text:
                                                                      "Truck No : ",
                                                                  size: 10.sp,
                                                                  bold:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
                                                                ),
                                                                TextWidget(
                                                                  text: myLoadsHistoryController
                                                                          .getMyLoadsResponse
                                                                          .body?[
                                                                              index]
                                                                          .truckDetails
                                                                          ?.truckNo ??
                                                                      "",
                                                                  size: 10.sp,
                                                                  bold:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
                                                                ),
                                                              ],
                                                            ),
                                                            TextWidget(
                                                              text: myLoadsHistoryController
                                                                      .getBookingStatusResponse
                                                                      .body
                                                                      ?.name ??
                                                                  "",
                                                              size: 10.sp,
                                                              bold: FontWeight
                                                                  .w400,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ],
                                                        ),
                                                      )
                                                    : const SizedBox.shrink(),
                                                const SizedBox.shrink(),
                                                InitialTypeHelper.type == 1
                                                    ? SizedBox(
                                                        height: 0.6.h,
                                                      )
                                                    : const SizedBox.shrink(),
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
                                                                "${myLoadsHistoryController.getMyLoadsResponse.body?[index].distance} km",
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
                                                                "${myLoadsHistoryController.getMyLoadsResponse.body?[index].time} mins",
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
                                                                "${myLoadsHistoryController.getMyLoadsResponse.body?[index].pickupDate}",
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
                                                SizedBox(
                                                  height: 0.6.h,
                                                ),
                                                myLoadsHistoryController
                                                            .getMyLoadsResponse
                                                            .body?[index]
                                                            .ratings ==
                                                        null
                                                    ? const SizedBox.shrink()
                                                    : Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    1.w),
                                                        height: 0.4.h,
                                                        width: double.maxFinite,
                                                        child: CustomPaint(
                                                          painter:
                                                              DottedLinePainter(
                                                                  isVertical:
                                                                      false),
                                                        ),
                                                      ),
                                                InitialTypeHelper.type == 4
                                                    ? const SizedBox.shrink()
                                                    : SizedBox(
                                                        height: 2.h,
                                                      ),
                                                InitialTypeHelper.type == 4
                                                    ? const SizedBox.shrink()
                                                    : Row(
                                                        children: [
                                                          TextWidget(
                                                            text:
                                                                "Your Ratings : ",
                                                            size: 11.sp,
                                                            bold:
                                                                FontWeight.w500,
                                                            style: FontStyle
                                                                .italic,
                                                          ),
                                                          SizedBox(
                                                            width: 1.w,
                                                          ),
                                                          TextWidget(
                                                              bold: FontWeight
                                                                  .bold,
                                                              size: 11.sp,
                                                              color: HexColor(
                                                                  "#000000"),
                                                              style: FontStyle
                                                                  .italic,
                                                              text:
                                                                  "${myLoadsHistoryController.formattedRatings.toString()}.0"),
                                                          SizedBox(
                                                            width: 1.w,
                                                          ),
                                                          Icon(
                                                            Icons.star,
                                                            size: 2.h,
                                                            color: const Color(
                                                                0xffFFB31E),
                                                          ),
                                                        ],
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
