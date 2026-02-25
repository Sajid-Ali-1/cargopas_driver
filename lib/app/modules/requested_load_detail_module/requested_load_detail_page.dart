import 'package:cargopas_driver_v1/app/modules/requested_load_detail_module/requested_load_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/getMyLoads_model/GetMyLoadsResponse.dart';
import '../../api_models/respond_to_counter/respond_to_counter_request.dart';
import '../../helper_widgets/CustomDivider.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class RequestedLoadDetailPage extends GetView<RequestedLoadDetailController> {
  final RequestedLoadDetailController requestedLoadDetailController =
      Get.find<RequestedLoadDetailController>();

  RequestedLoadDetailPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: requestedLoadDetailController,
      builder: (logic) {
        return ScreenSafeArea(
          backgroundColor: Colors.white,
          appBar: AppBar(
              elevation: 0.0,
              // toolbarHeight: 16.h,
              backgroundColor: whiteColor.withOpacity(0.05),
              leadingWidth: 18.w,
              actions: [
                GestureDetector(
                  onTap: () {
                    Get.toNamed(Routes.HELP_CENTER_SCREEN);
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 4.w, top: 0.2.h),
                    child: SvgPicture.asset(
                      "assets/images/help.svg",
                    ),
                  ),
                ),
              ],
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
                  text: "Load Detail",
                  size: 14.sp,
                  bold: FontWeight.w600,
                  color: Colors.black,
                  alignment: TextAlign.center)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: ListView(
              children: [
                requestedLoadDetailController
                            .loadDetailResponse.body?.load_no ==
                        null
                    ? Shimmer.fromColors(
                        baseColor: Colors.grey.shade400.withOpacity(0.5),
                        highlightColor: Colors.grey.shade100,
                        child: TextWidget(
                          text: "Loading....",
                          size: 10.sp,
                          bold: FontWeight.w400,
                          color: Colors.black,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      )
                    : TextWidget(
                        text:
                            "Load No : ${requestedLoadDetailController.loadDetailResponse.body?.load_no}",
                        size: 12.sp,
                        bold: FontWeight.w600,
                        color: Colors.black,
                      ),
                SizedBox(
                  height: 1.6.h,
                ),
                GestureDetector(
                  onTap: () {
                    requestedLoadDetailController.loadDetailResponse.body ==
                            null
                        ? ""
                        : Get.toNamed(Routes.TRACK_LOAD_SCREEN,
                            arguments: requestedLoadDetailController
                                .loadDetailResponse);
                  },
                  child: Card(
                    elevation: 0.4.w,
                    child: Container(
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2.w),
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/currentLoadMap.png",
                            height: 16.h,
                            width: double.maxFinite,
                            fit: BoxFit.fill,
                          ),
                          Container(
                            width: double.maxFinite,
                            padding: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 2.h),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Column(
                                          children: [
                                            CircleAvatar(
                                              radius: 0.8.h,
                                              backgroundColor:
                                                  HexColor("006763"),
                                              child: CircleAvatar(
                                                radius: 0.3.h,
                                                backgroundColor: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          width: 1.w,
                                        ),
                                        requestedLoadDetailController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.pickupAddress ==
                                                null
                                            ? Shimmer.fromColors(
                                                baseColor: Colors.grey.shade400
                                                    .withOpacity(0.5),
                                                highlightColor:
                                                    Colors.grey.shade100,
                                                child: TextWidget(
                                                  text: "Loading....",
                                                  size: 10.sp,
                                                  bold: FontWeight.w400,
                                                  color: Colors.black,
                                                  // overflow: TextOverflow.ellipsis,
                                                ),
                                              )
                                            : SizedBox(
                                                width: 26.w,
                                                child: SingleChildScrollView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  child: TextWidget(
                                                    text: requestedLoadDetailController
                                                            .loadDetailResponse
                                                            .body
                                                            ?.pickupAddress ??
                                                        "",
                                                    size: 10.sp,
                                                    bold: FontWeight.w400,
                                                    color: Colors.black,
                                                    // overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                      ],
                                    ),
                                    Container(
                                      padding: EdgeInsets.only(top: 1.h),
                                      height: 2.4.h,
                                      width: 16.w,
                                      child: CustomPaint(
                                        painter: DottedLinePainter(
                                            isVertical: false),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 0.8.h,
                                          backgroundColor: HexColor("F2622A"),
                                          child: CircleAvatar(
                                            radius: 0.3.h,
                                            backgroundColor: Colors.white,
                                          ),
                                        ),
                                        SizedBox(
                                          width: 1.w,
                                        ),
                                        requestedLoadDetailController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.dropAddress ==
                                                null
                                            ? Shimmer.fromColors(
                                                baseColor: Colors.grey.shade400
                                                    .withOpacity(0.5),
                                                highlightColor:
                                                    Colors.grey.shade100,
                                                child: TextWidget(
                                                  text: "Loading....",
                                                  size: 10.sp,
                                                  bold: FontWeight.w400,
                                                  color: Colors.black,
                                                  // overflow: TextOverflow.ellipsis,
                                                ),
                                              )
                                            : SizedBox(
                                                width: 26.w,
                                                child: SingleChildScrollView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  child: TextWidget(
                                                    text: requestedLoadDetailController
                                                            .loadDetailResponse
                                                            .body
                                                            ?.dropAddress ??
                                                        "",
                                                    size: 10.sp,
                                                    bold: FontWeight.w400,
                                                    color: Colors.black,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              )
                                      ],
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    requestedLoadDetailController
                                                .loadDetailResponse
                                                .body
                                                ?.pickupTime ==
                                            null
                                        ? Shimmer.fromColors(
                                            baseColor: Colors.grey.shade400
                                                .withOpacity(0.5),
                                            highlightColor:
                                                Colors.grey.shade100,
                                            child: TextWidget(
                                              text: "Loading....",
                                              size: 10.sp,
                                              bold: FontWeight.w400,
                                              color: Colors.black,
                                              // overflow: TextOverflow.ellipsis,
                                            ),
                                          )
                                        : TextWidget(
                                            text: requestedLoadDetailController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.pickupTime ??
                                                "",
                                            size: 10.sp,
                                            bold: FontWeight.w400,
                                            color:
                                                Colors.black.withOpacity(0.50),
                                          ),
                                    SizedBox(
                                      width: 45.w,
                                    ),
                                    TextWidget(
                                      text: requestedLoadDetailController
                                              .loadDetailResponse
                                              .body
                                              ?.drop_time ??
                                          "",
                                      size: 10.sp,
                                      bold: FontWeight.w400,
                                      color: Colors.black.withOpacity(0.50),
                                    ),
                                  ],
                                ),
                                Divider(
                                  color: HexColor("#EDEFEF"),
                                  thickness: 0.1.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextWidget(
                                      text: "Trip Rate",
                                      size: 10.sp,
                                      bold: FontWeight.w600,
                                      color: primaryBlueColor,
                                    ),
                                    TextWidget(
                                      text:
                                          "${requestedLoadDetailController.loadDetailResponse.body?.currencySymbol ?? ""} ${requestedLoadDetailController.loadDetailResponse.body?.price ?? ""}",
                                      size: 10.sp,
                                      bold: FontWeight.w600,
                                      color: HexColor("#F2622A"),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                                Divider(
                                  color: HexColor("#EDEFEF"),
                                  thickness: 0.1.h,
                                ),
                                SizedBox(
                                  height: 1.h,
                                ),
                                requestedLoadDetailController
                                            .loadDetailResponse.body?.time ==
                                        null
                                    ? Shimmer.fromColors(
                                        baseColor: Colors.grey.shade400
                                            .withOpacity(0.5),
                                        highlightColor: Colors.grey.shade100,
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: TextWidget(
                                            text: "Loading....",
                                            size: 10.sp,
                                            bold: FontWeight.w400,
                                            color: Colors.black,
                                            alignment: TextAlign.start,
                                            // overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      )
                                    : Row(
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
                                                    "${requestedLoadDetailController.loadDetailResponse.body?.distance ?? ""} km",
                                                size: 9.sp,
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
                                                    "${requestedLoadDetailController.loadDetailResponse.body?.time ?? ""} mins",
                                                size: 9.sp,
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
                                                text:
                                                    requestedLoadDetailController
                                                            .loadDetailResponse
                                                            .body
                                                            ?.pickupDate ??
                                                        "",
                                                size: 9.sp,
                                                bold: FontWeight.w400,
                                                color: Colors.black
                                                    .withOpacity(0.30),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 4.h,
                ),
                FareQuoteCard(
                  controller: requestedLoadDetailController,
                  fareQuote:
                      requestedLoadDetailController.fareQuotesDetails.last,
                  onAccept: () {
                    final quoteId =
                        requestedLoadDetailController.fareQuotesDetails.last.id;
                    if (quoteId == null) {
                      DioClient.get().toast("Quote ID not found");
                      return;
                    }
                    controller.respondToCounterOffer(
                      action: RespondToCounterOfferAction.accept,
                    );
                  },
                  onReject: () {
                    final quoteId =
                        requestedLoadDetailController.fareQuotesDetails.last.id;
                    if (quoteId == null) {
                      DioClient.get().toast("Quote ID not found");
                      return;
                    }
                    controller.respondToCounterOffer(
                      action: RespondToCounterOfferAction.reject,
                    );
                  },
                  onCounter: () {
                    showFareCounterDialog(
                      context: context,
                      onSubmit: (fare) {
                        controller.respondToCounterOffer(
                          action: RespondToCounterOfferAction.counter,
                          fareAmount: fare,
                        );
                      },
                    );
                  },
                ),
                SizedBox(
                  height: 1.h,
                ),
                Divider(
                  color: HexColor("#EDEFEF"),
                  thickness: 0.2.h,
                ),
                InitialTypeHelper.type == 1
                    ? Padding(
                        padding: EdgeInsets.only(right: 10.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  text: "Truck No.",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: requestedLoadDetailController
                                          .loadDetailResponse
                                          .body
                                          ?.truckDetails
                                          ?.truckNo ??
                                      "N/A",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                TextWidget(
                                  text: "Progress",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: requestedLoadDetailController
                                          .loadDetailResponse.body?.progress ??
                                      "N/A",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                TextWidget(
                                  text: "Equipment",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: requestedLoadDetailController
                                          .loadDetailResponse
                                          .body
                                          ?.truckDetails
                                          ?.truckType ??
                                      "N/A",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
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
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  text: "Reference",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: "N/A",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                TextWidget(
                                  text: "Service Level",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: "__",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                TextWidget(
                                  text: "Price / Km",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text:
                                      "${requestedLoadDetailController.loadDetailResponse.body?.truckDetails?.pricePerMile ?? "__"}",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    : Padding(
                        padding: EdgeInsets.only(right: 10.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  text: "Reference",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: "N/A",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                TextWidget(
                                  text: "Service Level",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: "__",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  text: "Progress",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: requestedLoadDetailController
                                          .loadDetailResponse.body?.progress ??
                                      "N/A",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                TextWidget(
                                  text: "Equipment",
                                  size: 11.sp,
                                  bold: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                TextWidget(
                                  text: requestedLoadDetailController
                                          .loadDetailResponse
                                          .body
                                          ?.truckDetails
                                          ?.truckType ??
                                      "N/A",
                                  size: 9.sp,
                                  bold: FontWeight.normal,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                SizedBox(
                  height: 0.8.h,
                ),
                requestedLoadDetailController
                            .loadDetailResponse.body?.bookedBy ==
                        null
                    ? const SizedBox.shrink()
                    : Divider(
                        color: HexColor("#EDEFEF"),
                        thickness: 0.2.h,
                      ),
                requestedLoadDetailController
                            .loadDetailResponse.body?.bookedBy ==
                        null
                    ? const SizedBox.shrink()
                    : ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: requestedLoadDetailController
                                    .loadDetailResponse
                                    .body
                                    ?.bookedBy
                                    ?.profile ==
                                null
                            ? CircleAvatar(
                                radius: 2.4.h,
                                backgroundColor: Colors.grey.withOpacity(0.30),
                                child: SvgPicture.asset(
                                    "assets/images/drawerProfile.svg"))
                            : CircleAvatar(
                                radius: 2.4.h,
                                backgroundColor: Colors.black.withOpacity(0.30),
                                child: ClipOval(
                                  child: Container(
                                    height: double.infinity,
                                    width: double.infinity,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.network(
                                      requestedLoadDetailController
                                              .loadDetailResponse
                                              .body
                                              ?.bookedBy
                                              ?.profile ??
                                          '',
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
                                // backgroundImage: NetworkImage( myDriverScreenController.getDriversResponse.body?[index].profile??''),
                              ),
                        title: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: requestedLoadDetailController
                                      .loadDetailResponse
                                      .body
                                      ?.bookedBy
                                      ?.firstName ??
                                  "",
                              size: 13.sp,
                              bold: FontWeight.normal,
                              color: Colors.black,
                            ),
                            TextWidget(
                              text: "Booked by",
                              size: 10.sp,
                              bold: FontWeight.normal,
                              style: FontStyle.italic,
                              color: Colors.black.withOpacity(0.60),
                            ),
                          ],
                        ),
                        trailing: requestedLoadDetailController
                                    .loadDetailResponse.body?.status ==
                                "1"
                            ? const SizedBox.shrink()
                            : GestureDetector(
                                onTap: () {
                                  if (requestedLoadDetailController
                                              .loadDetailResponse
                                              .body
                                              ?.bookedBy
                                              ?.userChatRoomId ==
                                          null ||
                                      requestedLoadDetailController
                                              .loadDetailResponse
                                              .body
                                              ?.bookedBy
                                              ?.userChatRoomId ==
                                          0) {
                                    print("ifffff");
                                    requestedLoadDetailController
                                        .createChatRoom(
                                            requestedLoadDetailController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.bookedBy
                                                    ?.id
                                                    .toString() ??
                                                "")
                                        .then((value) {
                                      dynamic responseData = value.data;
                                      if (responseData["code"] == 200) {
                                        Get.toNamed(Routes.CHAT_DETAIL_SCREEN,
                                            arguments: [
                                              requestedLoadDetailController
                                                  .createRoomResponse.body?.id,
                                              requestedLoadDetailController
                                                  .loadDetailResponse
                                                  .body
                                                  ?.bookedBy
                                                  ?.id,
                                              "${requestedLoadDetailController.loadDetailResponse.body?.bookedBy?.firstName} ${requestedLoadDetailController.loadDetailResponse.body?.bookedBy?.lastName}",
                                              requestedLoadDetailController
                                                  .loadDetailResponse
                                                  .body
                                                  ?.bookedBy
                                                  ?.profile,
                                            ])?.then((value) {
                                          requestedLoadDetailController
                                              .loadDetailApi();
                                          requestedLoadDetailController
                                              .update();
                                        });
                                      }
                                    });
                                  } else {
                                    print("elseee");
                                    Get.toNamed(Routes.CHAT_DETAIL_SCREEN,
                                        arguments: [
                                          requestedLoadDetailController
                                              .loadDetailResponse
                                              .body
                                              ?.bookedBy
                                              ?.userChatRoomId,
                                          requestedLoadDetailController
                                              .loadDetailResponse
                                              .body
                                              ?.bookedBy
                                              ?.id,
                                          "${requestedLoadDetailController.loadDetailResponse.body?.bookedBy?.firstName} ${requestedLoadDetailController.loadDetailResponse.body?.bookedBy?.lastName}",
                                          requestedLoadDetailController
                                              .loadDetailResponse
                                              .body
                                              ?.bookedBy
                                              ?.profile,
                                        ])?.then((value) {
                                      requestedLoadDetailController
                                          .loadDetailApi();
                                      requestedLoadDetailController.update();
                                    });
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 6.w, vertical: 0.4.h),
                                  decoration: BoxDecoration(
                                      color: primaryBlueColor,
                                      borderRadius: BorderRadius.circular(6.w)),
                                  child: TextWidget(
                                    text: "Chat",
                                    size: 11.sp,
                                    bold: FontWeight.normal,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                      ),
                requestedLoadDetailController
                            .loadDetailResponse.body?.bookedBy ==
                        null
                    ? const SizedBox.shrink()
                    : Divider(
                        color: HexColor("#EDEFEF"),
                        thickness: 0.2.h,
                      ),
                SizedBox(
                  height: 2.8.h,
                ),
                requestedLoadDetailController
                            .loadDetailResponse.body?.cargoDetails?.isEmpty ==
                        true
                    ? const SizedBox.shrink()
                    : TextWidget(
                        text: "Cargo Parameters",
                        size: 12.sp,
                        bold: FontWeight.w600,
                        color: Colors.black,
                      ),
                SizedBox(
                  height: 2.8.h,
                ),
                requestedLoadDetailController
                            .loadDetailResponse.body?.cargoDetails?.isEmpty ==
                        true
                    ? const SizedBox.shrink()
                    : requestedLoadDetailController
                                .loadDetailResponse.body?.cargoDetails ==
                            null
                        ? Shimmer.fromColors(
                            baseColor: Colors.grey.shade400.withOpacity(0.5),
                            highlightColor: Colors.grey.shade100,
                            child: ListView.builder(
                              itemCount: 1,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Container(
                                  width: double.maxFinite,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.w, vertical: 1.h),
                                  margin: EdgeInsets.only(bottom: 1.h),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.w),
                                      border: Border.all(
                                          color: HexColor("E2E2E2"))),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          TextWidget(
                                            text: "Cargo",
                                            size: 12.sp,
                                            bold: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          /*Icon(Icons.keyboard_arrow_down_rounded, size: 4.h,color:  Colors.black.withOpacity(0.320),)*/
                                        ],
                                      ),
                                      Divider(
                                        color: HexColor("#EDEFEF"),
                                        thickness: 0.2.h,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              TextWidget(
                                                text: "Type",
                                                size: 10.sp,
                                                bold: FontWeight.w500,
                                                color: Colors.black
                                                    .withOpacity(0.30),
                                              ),
                                              SizedBox(
                                                height: 1.h,
                                              ),
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                      "assets/images/box.svg"),
                                                  SizedBox(
                                                    width: 1.w,
                                                  ),
                                                  TextWidget(
                                                    text: "Loading....",
                                                    size: 10.sp,
                                                    bold: FontWeight.w500,
                                                    color: Colors.black,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  TextWidget(
                                                    text: "LxWxHxW",
                                                    size: 10.sp,
                                                    bold: FontWeight.w500,
                                                    color: Colors.black
                                                        .withOpacity(0.30),
                                                  ),
                                                  SizedBox(
                                                    width: 0.4.w,
                                                  ),
                                                  Icon(
                                                    Icons.info_outline,
                                                    size: 1.8.h,
                                                    color: Colors.black
                                                        .withOpacity(0.30),
                                                  )
                                                ],
                                              ),
                                              SizedBox(
                                                height: 1.h,
                                              ),
                                              TextWidget(
                                                text: "Loading....",
                                                size: 10.sp,
                                                bold: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              TextWidget(
                                                text: "Q-ty",
                                                size: 10.sp,
                                                bold: FontWeight.w500,
                                                color: Colors.black
                                                    .withOpacity(0.30),
                                              ),
                                              SizedBox(
                                                height: 1.h,
                                              ),
                                              TextWidget(
                                                text: "Loading....",
                                                size: 10.sp,
                                                bold: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              TextWidget(
                                                text: "Hazardous",
                                                size: 10.sp,
                                                bold: FontWeight.w500,
                                                color: Colors.black
                                                    .withOpacity(0.30),
                                              ),
                                              SizedBox(
                                                height: 1.h,
                                              ),
                                              TextWidget(
                                                text: "Loading....",
                                                size: 10.sp,
                                                bold: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: requestedLoadDetailController
                                    .loadDetailResponse
                                    .body
                                    ?.cargoDetails
                                    ?.length ??
                                0,
                            itemBuilder: (context, index) {
                              return Container(
                                width: double.maxFinite,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2.w, vertical: 1.h),
                                margin: EdgeInsets.only(bottom: 1.h),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4.w),
                                    border:
                                        Border.all(color: HexColor("E2E2E2"))),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        TextWidget(
                                          text: requestedLoadDetailController
                                                  .loadDetailResponse
                                                  .body
                                                  ?.cargoDetails?[index]
                                                  .cargoName ??
                                              "",
                                          size: 12.sp,
                                          bold: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        /*Icon(Icons.keyboard_arrow_down_rounded, size: 4.h,color:  Colors.black.withOpacity(0.320),)*/
                                      ],
                                    ),
                                    Divider(
                                      color: HexColor("#EDEFEF"),
                                      thickness: 0.2.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          children: [
                                            TextWidget(
                                              text: "Type",
                                              size: 10.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black
                                                  .withOpacity(0.30),
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Row(
                                              children: [
                                                Container(
                                                    height: 3.h,
                                                    width: 6.w,
                                                    decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                            image: NetworkImage(requestedLoadDetailController
                                                                    .loadDetailResponse
                                                                    .body
                                                                    ?.cargoDetails?[
                                                                        index]
                                                                    .cargoTypeDetail
                                                                    ?.image ??
                                                                "")))),
                                                SizedBox(
                                                  width: 1.w,
                                                ),
                                                TextWidget(
                                                  text:
                                                      requestedLoadDetailController
                                                              .loadDetailResponse
                                                              .body
                                                              ?.cargoDetails?[
                                                                  index]
                                                              .cargoTypeDetail
                                                              ?.name ??
                                                          "",
                                                  size: 10.sp,
                                                  bold: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                TextWidget(
                                                  text: requestedLoadDetailController
                                                              .loadDetailResponse
                                                              .body
                                                              ?.cargoDetails?[
                                                                  index]
                                                              .cargoType ==
                                                          2
                                                      ? "DxHxW"
                                                      : "LxWxHxW",
                                                  size: 10.sp,
                                                  bold: FontWeight.w500,
                                                  color: Colors.black
                                                      .withOpacity(0.30),
                                                ),
                                                /*SizedBox(width: 0.4.w,),
                                        Icon(Icons.info_outline, size: 1.8.h,color: Colors.black.withOpacity(0.30),)*/
                                              ],
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            TextWidget(
                                              text: requestedLoadDetailController
                                                          .loadDetailResponse
                                                          .body
                                                          ?.cargoDetails?[index]
                                                          .cargoType ==
                                                      2
                                                  ? "${requestedLoadDetailController.loadDetailResponse.body?.cargoDetails?[index].cargoDiameter.toString() ?? ""}x${requestedLoadDetailController.loadDetailResponse.body?.cargoDetails?[index].cargoHeight.toString() ?? ""}x${requestedLoadDetailController.loadDetailResponse.body?.cargoDetails?[index].cargoWeight.toString() ?? ""}"
                                                  : "${requestedLoadDetailController.loadDetailResponse.body?.cargoDetails?[index].cargoLength.toString() ?? ""}x${requestedLoadDetailController.loadDetailResponse.body?.cargoDetails?[index].cargoWidth.toString() ?? ""}x${requestedLoadDetailController.loadDetailResponse.body?.cargoDetails?[index].cargoHeight.toString() ?? ""}x${requestedLoadDetailController.loadDetailResponse.body?.cargoDetails?[index].cargoWeight.toString() ?? ""}",
                                              size: 10.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            TextWidget(
                                              text: "Q-ty",
                                              size: 10.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black
                                                  .withOpacity(0.30),
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            TextWidget(
                                              text:
                                                  requestedLoadDetailController
                                                          .loadDetailResponse
                                                          .body
                                                          ?.cargoDetails?[index]
                                                          .cargoQuantity
                                                          .toString() ??
                                                      "",
                                              size: 10.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            TextWidget(
                                              text: "Hazardous",
                                              size: 10.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black
                                                  .withOpacity(0.30),
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            TextWidget(
                                              text: requestedLoadDetailController
                                                          .loadDetailResponse
                                                          .body
                                                          ?.cargoDetails?[index]
                                                          .hazardous ==
                                                      1
                                                  ? "Yes"
                                                  : "No",
                                              size: 10.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                SizedBox(
                  height: 2.8.h,
                ),
                GestureDetector(
                  onTap: () {
                    requestedLoadDetailController
                        .acceptRejectLoadApi(
                            requestedLoadDetailController
                                    .loadDetailResponse.body?.id
                                    .toString() ??
                                "",
                            "1")
                        .then((value) {
                      requestedLoadDetailController.loadDetailApi();
                    });
                  },
                  child: Container(
                    height: 5.6.h,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                        color: HexColor("F2622A"),
                        borderRadius: BorderRadius.circular(1.w)),
                    child: Center(
                      child: TextWidget(
                        text: "Accept",
                        size: 12.sp,
                        bold: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 2.8.h,
                ),
                GestureDetector(
                  onTap: () {
                    requestedLoadDetailController
                        .acceptRejectLoadApi(
                            requestedLoadDetailController
                                    .loadDetailResponse.body?.id
                                    .toString() ??
                                "",
                            "0")
                        .then((value) {
                      requestedLoadDetailController.loadDetailApi();
                    });
                  },
                  child: Container(
                    height: 5.6.h,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                        color: primaryBlueColor,
                        borderRadius: BorderRadius.circular(1.w)),
                    child: Center(
                      child: TextWidget(
                        text: "Decline",
                        size: 12.sp,
                        bold: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 4.h,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class FareQuoteCard extends StatelessWidget {
  final FareQuotesDetails fareQuote;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onCounter;
  final controller;

  const FareQuoteCard(
      {super.key,
      required this.fareQuote,
      required this.onAccept,
      required this.onReject,
      required this.onCounter,
      required this.controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.4.w,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2.w),
      ),
      child: Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2.w),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                text: "Fare Quote Details",
                size: 11.sp,
                bold: FontWeight.w600,
                color: primaryBlueColor,
              ),
              SizedBox(height: 1.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    text: "Quote ID:",
                    size: 10.sp,
                    bold: FontWeight.w500,
                    color: Colors.black.withOpacity(0.6),
                  ),
                  TextWidget(
                    text: "${fareQuote.id ?? '-'}",
                    size: 10.sp,
                    bold: FontWeight.w500,
                    color: Colors.black,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    text: "Original Fare:",
                    size: 10.sp,
                    bold: FontWeight.w500,
                    color: Colors.black.withOpacity(0.6),
                  ),
                  TextWidget(
                    text: "₦${fareQuote.originalFare ?? '-'}",
                    size: 10.sp,
                    bold: FontWeight.w500,
                    color: HexColor("#F2622A"),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    text: "Accepted Fare:",
                    size: 10.sp,
                    bold: FontWeight.w500,
                    color: Colors.black.withOpacity(0.6),
                  ),
                  TextWidget(
                    text: fareQuote.acceptedFare != null
                        ? "₦${fareQuote.acceptedFare}"
                        : "Pending",
                    size: 10.sp,
                    bold: FontWeight.w500,
                    color: Colors.black,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    text: "Status:",
                    size: 10.sp,
                    bold: FontWeight.w500,
                    color: Colors.black.withOpacity(0.6),
                  ),
                  TextWidget(
                    text: fareQuote.status ?? "-",
                    size: 10.sp,
                    bold: FontWeight.w500,
                    color: Colors.black,
                  ),
                ],
              ),
              if (fareQuote.counterOffersDetails != null &&
                  fareQuote.counterOffersDetails!.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(color: HexColor("#EDEFEF"), thickness: 0.1.h),
                    Center(
                      child: TextWidget(
                        text: "Offered Amount",
                        size: 18.sp,
                        bold: FontWeight.w600,
                        color: primaryBlueColor,
                      ),
                    ),
                    Center(
                      child: TextWidget(
                        text:
                            "₦ ${fareQuote.counterOffersDetails?.last.fareAmount}",
                        size: 24.sp,
                        bold: FontWeight.bold,
                      ),
                    ),
                    TextWidget(
                      text: "Counter Offers",
                      size: 10.sp,
                      bold: FontWeight.w600,
                      color: primaryBlueColor,
                    ),
                    ...fareQuote.counterOffersDetails!.map((c) => Padding(
                          padding: EdgeInsets.only(top: 0.8.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                text: "Offer #${c.counterNumber}",
                                size: 9.sp,
                                bold: FontWeight.w400,
                                color: Colors.black.withOpacity(0.6),
                              ),
                              TextWidget(
                                text: "₦ ${c.fareAmount} (${c.status})",
                                size: 9.sp,
                                bold: FontWeight.w500,
                                color: HexColor("#F2622A"),
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              Divider(color: HexColor("#EDEFEF"), thickness: 0.1.h),
              SizedBox(height: 1.h),
              if (fareQuote.counterOffersDetails?.isNotEmpty ?? false)
                if (fareQuote.counterOffersDetails?.last.status != 'accepted')
                  Obx(() {
                    if (controller.isRespondingToCounter.value) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: primaryBlueColor,
                        ),
                      );
                    }

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: onReject,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(1.h),
                            ),
                          ),
                          child: TextWidget(
                            text: "Reject",
                            size: 12.sp,
                            bold: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: onCounter,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(1.h),
                            ),
                          ),
                          child: TextWidget(
                            text: "Counter",
                            size: 12.sp,
                            bold: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: onAccept,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(1.h),
                            ),
                          ),
                          child: TextWidget(
                            text: "Accept",
                            size: 12.sp,
                            bold: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    );
                  })
            ],
          ),
        ),
      ),
    );
  }
}

void showFareCounterDialog({
  required BuildContext context,
  required Function(String newFare) onSubmit,
}) {
  final TextEditingController controller = TextEditingController();

  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.all(16),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextWidget(
                text: "Propose a New Fare", size: 16.sp, bold: FontWeight.w500),
            SizedBox(height: 16.sp),
            TextField(
              controller: controller,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: "Enter your proposed fare",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 1.h),
            SubmitButtonHelper(
              onTap: () {
                final value = controller.text.trim();
                if (value.isNotEmpty) {
                  Navigator.pop(context);
                  onSubmit(value);
                }
              },
              text: "Submit",
            ),
            SizedBox(
              height: 1.h,
            ),
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: TextWidget(
                text: "Cancel",
                size: 11.sp,
                bold: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      );
    },
  );
}
