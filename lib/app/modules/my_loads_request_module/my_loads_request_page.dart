import 'package:cargopas_driver_v1/app/modules/my_loads_request_module/my_loads_request_controller.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/CustomDivider.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class MyLoadsRequestPage extends GetView<MyLoadsRequestController> {
  final MyLoadsRequestController myLoadsRequestController =
      Get.put<MyLoadsRequestController>(MyLoadsRequestController());

  MyLoadsRequestPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: myLoadsRequestController,
        builder: (_) {
          return FullScreenSafeArea(
              backgroundColor: Colors.white,
              child: myLoadsRequestController.getMyLoadsResponse.body?.isEmpty ==
                      true
                  ? Center(
                      child: Image.asset(
                      "assets/images/no_job.png",
                      height: 30.h,
                    ))
                  : myLoadsRequestController.getMyLoadsResponse.body == null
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
                                                        text: myLoadsRequestController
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
                                                        text: myLoadsRequestController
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
                                                        text: myLoadsRequestController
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
                                                        text: myLoadsRequestController
                                                                .getMyLoadsResponse
                                                                .body?[index]
                                                                .dropAddress ??
                                                            "N/A",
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
                                                          "${myLoadsRequestController.getMyLoadsResponse.body?[index].currencySymbol} ${myLoadsRequestController.getMyLoadsResponse.body?[index].price ?? "0.00"}",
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
                                                          "${myLoadsRequestController.getMyLoadsResponse.body?[index].distance ?? ""} km",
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
                                                      text: myLoadsRequestController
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
                                                      text: myLoadsRequestController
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
                            return myLoadsRequestController.getLoadsApi();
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
                              physics: const AlwaysScrollableScrollPhysics(),
                              itemCount: myLoadsRequestController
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
                                          Get.toNamed(
                                              Routes.REQUESTED_LOAD_DETAIL,
                                              arguments: {
                                                "id": myLoadsRequestController
                                                    .getMyLoadsResponse
                                                    .body?[index]
                                                    .id,
                                                "fare_quotes_details":
                                                    myLoadsRequestController
                                                        .getMyLoadsResponse
                                                        .body?[index]
                                                        .fareQuotesDetails
                                              })?.then((value) {
                                            myLoadsRequestController
                                                .getLoadsApi();
                                          });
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
                                                              text: myLoadsRequestController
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
                                                              text: myLoadsRequestController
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
                                                                child:
                                                                    TextWidget(
                                                                  text: myLoadsRequestController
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
                                                                  text: myLoadsRequestController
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
                                                            "${myLoadsRequestController.getMyLoadsResponse.body?[index].currencySymbol ?? ""} ${myLoadsRequestController.getMyLoadsResponse.body?[index].price ?? "0.00"}",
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
                                                                "${myLoadsRequestController.getMyLoadsResponse.body?[index].distance ?? ""} km",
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
                                                                "${myLoadsRequestController.getMyLoadsResponse.body?[index].time ?? ""} mins",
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
                                                            text: myLoadsRequestController
                                                                    .getMyLoadsResponse
                                                                    .body?[
                                                                        index]
                                                                    .pickupDate ??
                                                                "",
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
                                                  height: 2.h,
                                                ),

                                                // myLoadsRequestController.isLoading == true && myLoadsRequestController.onAcceptIndex == index?
                                                // confirmationDialog(context,"Accepted","Accepted"):
                                                // myLoadsRequestController.isLoading == true && myLoadsRequestController.onDeclineIndex == index?
                                                // confirmationDialog(context,"Rejected", "Rejected"):
                                                if (myLoadsRequestController
                                                        .getMyLoadsResponse
                                                        .body?[index]
                                                        .price ==
                                                    null)
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    10.w,
                                                                vertical: 1.h),
                                                        decoration: BoxDecoration(
                                                            color:
                                                                primaryBlueColor,
                                                            border: Border.all(
                                                                width: 1,
                                                                color:
                                                                    primaryBlueColor),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4)),
                                                        child: TextWidget(
                                                          text: "View",
                                                          size: 12.sp,
                                                          bold: FontWeight.w400,
                                                          color: whiteColor,
                                                        ),
                                                      ),
                                                      Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    10.w,
                                                                vertical: 1.h),
                                                        decoration: BoxDecoration(
                                                            color:
                                                                orangeLabelColor
                                                                    .withOpacity(
                                                                        0.05),
                                                            border: Border.all(
                                                                width: 1,
                                                                color:
                                                                    orangeLabelColor),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4)),
                                                        child: TextWidget(
                                                          text:
                                                              "Offered Fare: ${myLoadsRequestController.getMyLoadsResponse.body?[index].fareQuotesDetails![0].counterOffersDetails!.last.fareAmount ?? ""} ${myLoadsRequestController.getMyLoadsResponse.body?[index].currencySymbol}",
                                                          size: 12.sp,
                                                          bold: FontWeight.w400,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                if (myLoadsRequestController
                                                        .getMyLoadsResponse
                                                        .body?[index]
                                                        .price !=
                                                    null)
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          myLoadsRequestController
                                                                  .onAcceptIndex =
                                                              index;
                                                          myLoadsRequestController
                                                              .update();
                                                          myLoadsRequestController
                                                              .acceptRejectLoadApi(
                                                                  index,
                                                                  myLoadsRequestController
                                                                          .getMyLoadsResponse
                                                                          .body?[
                                                                              index]
                                                                          .id
                                                                          .toString() ??
                                                                      "",
                                                                  "1")
                                                              .then((value) {
                                                            myLoadsRequestController
                                                                .getLoadsApi();
                                                          });
                                                          myLoadsRequestController
                                                              .update();
                                                        },
                                                        child: Container(
                                                          height: 4.4.h,
                                                          width: 35.w,
                                                          decoration: BoxDecoration(
                                                              color: HexColor(
                                                                  "F2622A"),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          1.h)),
                                                          child: Center(
                                                            child: TextWidget(
                                                              text: "Accept",
                                                              size: 10.sp,
                                                              bold: FontWeight
                                                                  .w400,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      GestureDetector(
                                                        onTap: () {
                                                          myLoadsRequestController
                                                                  .onDeclineIndex =
                                                              index;
                                                          myLoadsRequestController
                                                              .update();
                                                          myLoadsRequestController
                                                              .acceptRejectLoadApi(
                                                                  index,
                                                                  myLoadsRequestController
                                                                          .getMyLoadsResponse
                                                                          .body?[
                                                                              index]
                                                                          .id
                                                                          .toString() ??
                                                                      "",
                                                                  "0")
                                                              .then((value) {
                                                            myLoadsRequestController
                                                                .getLoadsApi();
                                                          });
                                                          myLoadsRequestController
                                                              .update();
                                                        },
                                                        child: Container(
                                                          height: 4.4.h,
                                                          width: 35.w,
                                                          decoration: BoxDecoration(
                                                              color: HexColor(
                                                                  "00BDCD"),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          1.h)),
                                                          child: Center(
                                                            child: TextWidget(
                                                              text: "Decline",
                                                              size: 10.sp,
                                                              bold: FontWeight
                                                                  .w400,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  )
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

  confirmationDialog(context, String text, String status) {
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
                        text: "Request $status",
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
                        text: text,
                        size: 11.sp,
                        bold: FontWeight.w500,
                        color: Colors.black,
                      ),
                      SizedBox(
                        height: 4.h,
                      ),
                      SubmitButtonHelper(
                          text: "Go To My Load",
                          onTap: () {
                            Get.back();
                          }),
                    ],
                  ),
                ),
              ));
        });
      },
    );
  }
}

class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0.0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0.0);
    double ovalYOffset = 5.h;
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
