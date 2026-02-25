import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../helper_widgets/CustomDivider.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import 'load_detail_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class LoadDetailScreenPage extends GetView<LoadDetailScreenController> {
  final LoadDetailScreenController loadDetailScreenController =
      Get.find<LoadDetailScreenController>();

  LoadDetailScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: loadDetailScreenController,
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
              centerTitle: true,
              title: TextWidget(
                  text: "Load Detail",
                  size: 14.sp,
                  bold: FontWeight.w600,
                  color: Colors.black,
                  alignment: TextAlign.center)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: CustomMaterialIndicator(
              onRefresh: () {
                return loadDetailScreenController.loadDetailApi();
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
              child: ListView(
                children: [
                  loadDetailScreenController.loadDetailResponse.body?.load_no ==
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
                              "Load No : ${loadDetailScreenController.loadDetailResponse.body?.load_no ?? ""}",
                          size: 12.sp,
                          bold: FontWeight.w600,
                          color: Colors.black,
                        ),
                  SizedBox(
                    height: 1.6.h,
                  ),
                  GestureDetector(
                    onTap: () {
                      loadDetailScreenController.loadDetailResponse.body == null
                          ? ""
                          : Get.toNamed(Routes.TRACK_LOAD_SCREEN,
                              arguments: loadDetailScreenController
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          loadDetailScreenController
                                                      .loadDetailResponse
                                                      .body
                                                      ?.pickupAddress ==
                                                  null
                                              ? Shimmer.fromColors(
                                                  baseColor: Colors
                                                      .grey.shade400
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
                                                      text: loadDetailScreenController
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
                                          loadDetailScreenController
                                                      .loadDetailResponse
                                                      .body
                                                      ?.dropAddress ==
                                                  null
                                              ? Shimmer.fromColors(
                                                  baseColor: Colors
                                                      .grey.shade400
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
                                                      text: loadDetailScreenController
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
                                      loadDetailScreenController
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
                                              text: loadDetailScreenController
                                                      .loadDetailResponse
                                                      .body
                                                      ?.pickupTime ??
                                                  "",
                                              size: 10.sp,
                                              bold: FontWeight.w400,
                                              color: Colors.black
                                                  .withOpacity(0.50),
                                            ),
                                      SizedBox(
                                        width: 45.w,
                                      ),
                                      TextWidget(
                                        text: loadDetailScreenController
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
                                            "${loadDetailScreenController.loadDetailResponse.body?.currencySymbol ?? ""} ${loadDetailScreenController.loadDetailResponse.body?.price ?? ""}",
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
                                  loadDetailScreenController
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
                                                      "${loadDetailScreenController.loadDetailResponse.body?.distance ?? ""} km",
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
                                                      "${loadDetailScreenController.loadDetailResponse.body?.time ?? ""} mins",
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
                                                      loadDetailScreenController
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
                  loadDetailScreenController.loadDetailResponse.body?.isPaid ==
                              0 &&
                          (loadDetailScreenController
                                      .loadDetailResponse.body?.status ==
                                  "10" ||
                              loadDetailScreenController
                                      .loadDetailResponse.body?.status ==
                                  "11")
                      ? const SizedBox.shrink()
                      : (InitialTypeHelper.type == 1 ||
                                  InitialTypeHelper.type == 2 ||
                                  InitialTypeHelper.type == 4) &&
                              loadDetailScreenController
                                      .loadDetailResponse.body?.isPaid ==
                                  0
                          ? SizedBox(
                              height: 4.h,
                            )
                          : const SizedBox.shrink(),
                  loadDetailScreenController.loadDetailResponse.body?.isPaid ==
                              0 &&
                          (loadDetailScreenController
                                      .loadDetailResponse.body?.status ==
                                  "10" ||
                              loadDetailScreenController
                                      .loadDetailResponse.body?.status ==
                                  "11")
                      ? const SizedBox.shrink()
                      : (InitialTypeHelper.type == 1 ||
                                  InitialTypeHelper.type == 2 ||
                                  InitialTypeHelper.type == 4) &&
                              loadDetailScreenController
                                      .loadDetailResponse.body?.isPaid ==
                                  0
                          ? Container(
                              width: double.maxFinite,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 4.w, vertical: 1.4.h),
                              decoration: BoxDecoration(
                                  color: HexColor("#FFC9B4").withOpacity(0.28),
                                  borderRadius: BorderRadius.circular(2.w)),
                              child: Row(
                                children: [
                                  SvgPicture.asset("assets/images/Group.svg"),
                                  SizedBox(
                                    width: 4.w,
                                  ),
                                  TextWidget(
                                    text: "Your Payment is Pending From User",
                                    size: 10.sp,
                                    bold: FontWeight.w600,
                                    color: HexColor("#F2622A"),
                                  )
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                  SizedBox(
                    height: 4.h,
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
                                    text: loadDetailScreenController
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
                                    text: loadDetailScreenController
                                            .loadDetailResponse
                                            .body
                                            ?.progress ??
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
                                    text: loadDetailScreenController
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
                                        "${loadDetailScreenController.loadDetailResponse.body?.truckDetails?.pricePerMile ?? "__"}",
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
                                    text: "#1003883732874",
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
                                    text: loadDetailScreenController
                                            .loadDetailResponse
                                            .body
                                            ?.progress ??
                                        "",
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
                                    text: loadDetailScreenController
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
                    height: 2.8.h,
                  ),
                  loadDetailScreenController
                              .loadDetailResponse.body?.bookedBy ==
                          null
                      ? const SizedBox.shrink()
                      : Divider(
                          color: HexColor("#EDEFEF"),
                          thickness: 0.2.h,
                        ),
                  loadDetailScreenController
                              .loadDetailResponse.body?.bookedBy ==
                          null
                      ? const SizedBox.shrink()
                      : ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: loadDetailScreenController.loadDetailResponse
                                      .body?.bookedBy?.profile ==
                                  null
                              ? CircleAvatar(
                                  radius: 2.8.h,
                                  backgroundColor:
                                      Colors.grey.withOpacity(0.30),
                                  child: SvgPicture.asset(
                                      "assets/images/drawerProfile.svg"))
                              : CircleAvatar(
                                  radius: 2.8.h,
                                  backgroundColor:
                                      Colors.black.withOpacity(0.30),
                                  child: ClipOval(
                                    child: Container(
                                      height: double.infinity,
                                      width: double.infinity,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                      ),
                                      child: Image.network(
                                        loadDetailScreenController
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
                                text: loadDetailScreenController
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
                          trailing: loadDetailScreenController
                                          .loadDetailResponse.body?.isPaid ==
                                      0 &&
                                  (loadDetailScreenController.loadDetailResponse
                                              .body?.status ==
                                          "10" ||
                                      loadDetailScreenController
                                              .loadDetailResponse
                                              .body
                                              ?.status ==
                                          "11")
                              ? const SizedBox.shrink()
                              : loadDetailScreenController
                                          .loadDetailResponse.body?.status ==
                                      "9"
                                  ? const SizedBox.shrink()
                                  : GestureDetector(
                                      onTap: () {
                                        if (loadDetailScreenController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.bookedBy
                                                    ?.userChatRoomId ==
                                                null ||
                                            loadDetailScreenController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.bookedBy
                                                    ?.userChatRoomId ==
                                                0) {
                                          print("ifffff");
                                          loadDetailScreenController
                                              .createChatRoom(
                                                  loadDetailScreenController
                                                          .loadDetailResponse
                                                          .body
                                                          ?.bookedBy
                                                          ?.id
                                                          .toString() ??
                                                      "")
                                              .then((value) {
                                            dynamic responseData = value.data;
                                            if (responseData["code"] == 200) {
                                              Get.toNamed(
                                                  Routes.CHAT_DETAIL_SCREEN,
                                                  arguments: [
                                                    loadDetailScreenController
                                                        .createRoomResponse
                                                        .body
                                                        ?.id,
                                                    loadDetailScreenController
                                                        .loadDetailResponse
                                                        .body
                                                        ?.bookedBy
                                                        ?.id,
                                                    "${loadDetailScreenController.loadDetailResponse.body?.bookedBy?.firstName} ${loadDetailScreenController.loadDetailResponse.body?.bookedBy?.lastName}",
                                                    loadDetailScreenController
                                                        .loadDetailResponse
                                                        .body
                                                        ?.bookedBy
                                                        ?.profile,
                                                  ])?.then((value) {
                                                loadDetailScreenController
                                                    .loadDetailApi();
                                                loadDetailScreenController
                                                    .update();
                                              });
                                            }
                                          });
                                        } else {
                                          print("elseee");
                                          Get.toNamed(Routes.CHAT_DETAIL_SCREEN,
                                              arguments: [
                                                loadDetailScreenController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.bookedBy
                                                    ?.userChatRoomId,
                                                loadDetailScreenController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.bookedBy
                                                    ?.id,
                                                "${loadDetailScreenController.loadDetailResponse.body?.bookedBy?.firstName} ${loadDetailScreenController.loadDetailResponse.body?.bookedBy?.lastName}",
                                                loadDetailScreenController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.bookedBy
                                                    ?.profile,
                                              ])?.then((value) {
                                            loadDetailScreenController
                                                .loadDetailApi();
                                            loadDetailScreenController.update();
                                          });
                                        }
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 6.w, vertical: 0.4.h),
                                        decoration: BoxDecoration(
                                            color: primaryBlueColor,
                                            borderRadius:
                                                BorderRadius.circular(6.w)),
                                        child: TextWidget(
                                          text: "Chat",
                                          size: 11.sp,
                                          bold: FontWeight.normal,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                        ),
                  loadDetailScreenController
                              .loadDetailResponse.body?.driverDetails ==
                          null
                      ? const SizedBox.shrink()
                      : Divider(
                          color: HexColor("#EDEFEF"),
                          thickness: 0.2.h,
                        ),
                  SizedBox(
                    height: 2.8.h,
                  ),
                  loadDetailScreenController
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
                  loadDetailScreenController
                              .loadDetailResponse.body?.cargoDetails?.isEmpty ==
                          true
                      ? const SizedBox.shrink()
                      : loadDetailScreenController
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
                                        borderRadius:
                                            BorderRadius.circular(4.w),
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
                                                    /*SizedBox(width: 0.4.w,),
                                            Icon(Icons.info_outline, size: 1.8.h,color: Colors.black.withOpacity(0.30),)*/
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
                              itemCount: loadDetailScreenController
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
                                      border: Border.all(
                                          color: HexColor("E2E2E2"))),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          TextWidget(
                                            text: loadDetailScreenController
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
                                                              image: NetworkImage(loadDetailScreenController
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
                                                    text: loadDetailScreenController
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
                                                    text: loadDetailScreenController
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
                                                text: loadDetailScreenController
                                                            .loadDetailResponse
                                                            .body
                                                            ?.cargoDetails?[
                                                                index]
                                                            .cargoType ==
                                                        2
                                                    ? "${loadDetailScreenController.loadDetailResponse.body?.cargoDetails?[index].cargoDiameter.toString() ?? ""}x${loadDetailScreenController.loadDetailResponse.body?.cargoDetails?[index].cargoHeight.toString() ?? ""}x${loadDetailScreenController.loadDetailResponse.body?.cargoDetails?[index].cargoWeight.toString() ?? ""}"
                                                    : "${loadDetailScreenController.loadDetailResponse.body?.cargoDetails?[index].cargoLength.toString() ?? ""}x${loadDetailScreenController.loadDetailResponse.body?.cargoDetails?[index].cargoWidth.toString() ?? ""}x${loadDetailScreenController.loadDetailResponse.body?.cargoDetails?[index].cargoHeight.toString() ?? ""}x${loadDetailScreenController.loadDetailResponse.body?.cargoDetails?[index].cargoWeight.toString() ?? ""}",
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
                                                text: loadDetailScreenController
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
                                                text: loadDetailScreenController
                                                            .loadDetailResponse
                                                            .body
                                                            ?.cargoDetails?[
                                                                index]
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
                  (InitialTypeHelper.type == 2 ||
                              InitialTypeHelper.type == 4) &&
                          loadDetailScreenController.loadDetailResponse.body?.isPaid ==
                              1 &&
                          // loadDetailScreenController.loadDetailResponse.body?.pickupDate ==
                          //     DateFormat('yyyy-MM-dd').format(DateTime.now()) &&
                          loadDetailScreenController.loadDetailResponse.body?.status !=
                              "9"
                      ? loadDetailScreenController.isLoading == true
                          ? Center(
                              child: CircularProgressIndicator(
                                  color: primaryBlueColor))
                          : SubmitButtonHelper(
                              text: loadDetailScreenController.loadDetailResponse.body?.status ==
                                      "4"
                                  ? "Reached pickup location"
                                  : loadDetailScreenController.loadDetailResponse.body?.status ==
                                          "5"
                                      ? "Ready to pickup"
                                      : loadDetailScreenController
                                                  .loadDetailResponse
                                                  .body
                                                  ?.status ==
                                              "6"
                                          ? "On the way to deliver load"
                                          : loadDetailScreenController
                                                      .loadDetailResponse
                                                      .body
                                                      ?.status ==
                                                  "7"
                                              ? "Reached at destination"
                                              : loadDetailScreenController
                                                          .loadDetailResponse
                                                          .body
                                                          ?.status ==
                                                      "8"
                                                  ? "Delivered"
                                                  : "On the way to pick load",
                              onTap: () {
                                if (loadDetailScreenController
                                        .loadDetailResponse.body?.status ==
                                    "8") {
                                  loadDetailScreenController
                                      .confirmationCodeBottomSheet(context);
                                } else {
                                  loadDetailScreenController
                                      .updateLoadProgressApi()
                                      .then((value) {
                                    loadDetailScreenController.loadDetailApi();
                                  });
                                }
                                loadDetailScreenController.update();
                              })
                      : loadDetailScreenController.loadDetailResponse.body?.isPaid == 0 &&
                              (loadDetailScreenController.loadDetailResponse.body?.status == "10" ||
                                  loadDetailScreenController.loadDetailResponse.body?.status ==
                                      "11")
                          ? const SizedBox.shrink()
                          : (InitialTypeHelper.type == 2 || InitialTypeHelper.type == 1) &&
                                  loadDetailScreenController.loadDetailResponse.body?.isPaid == 0
                              ? GestureDetector(
                                  onTap: () async {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                            content: const Text(
                                                "Are you sure you want to cancel the load?"),
                                            actions: [
                                              TextButton(
                                                  child: Text(
                                                    "No",
                                                    style: TextStyle(
                                                        fontSize: 14.sp),
                                                  ),
                                                  onPressed: () {
                                                    Get.back();
                                                  }),
                                              TextButton(
                                                  child: Text(
                                                    "Yes",
                                                    style: TextStyle(
                                                        fontSize: 14.sp),
                                                  ),
                                                  onPressed: () async {
                                                    loadDetailScreenController
                                                        .cancelLoadApi();
                                                    loadDetailScreenController
                                                        .update();
                                                  })
                                            ]);
                                      },
                                    );
                                  },
                                  child: Center(child: TextWidget(text: "Cancel Load", size: 12.sp, bold: FontWeight.normal, color: HexColor("FF6801"), decoration: TextDecoration.underline)))
                              : const SizedBox.shrink(),
                  if (controller.loadDetailResponse.body?.status == "8")
                    SubmitButtonHelper(
                      text: "View Waybill",
                      onTap: () async {
                        await controller.getWaybillData();
                        if (controller.waybillResponseModel != null) {
                          Get.bottomSheet(_waybillBottomSheet(controller));
                        }
                      },
                    ),
                  InitialTypeHelper.type == 1 &&
                          loadDetailScreenController
                                  .loadDetailResponse.body?.isPaid ==
                              10 &&
                          loadDetailScreenController
                                  .loadDetailResponse.body?.truck_id !=
                              null
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                loadDetailScreenController.loadDetailResponse
                                            .body?.driverDetails?.profile ==
                                        null
                                    ? CircleAvatar(
                                        radius: 2.8.h,
                                        backgroundColor:
                                            Colors.grey.withOpacity(0.30),
                                        child: SvgPicture.asset(
                                            "assets/images/drawerProfile.svg"))
                                    : CircleAvatar(
                                        radius: 2.8.h,
                                        backgroundColor:
                                            Colors.black.withOpacity(0.30),
                                        child: ClipOval(
                                          child: Container(
                                            height: double.infinity,
                                            width: double.infinity,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            child: Image.network(
                                              loadDetailScreenController
                                                      .loadDetailResponse
                                                      .body
                                                      ?.driverDetails
                                                      ?.profile ??
                                                  '',
                                              fit: BoxFit.cover,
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
                                                              color:
                                                                  Colors.white,
                                                              shape: BoxShape
                                                                  .circle),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                        ),
                                        // backgroundImage: NetworkImage( myDriverScreenController.getDriversResponse.body?[index].profile??''),
                                      ),
                                SizedBox(
                                  width: 2.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextWidget(
                                      text:
                                          "${loadDetailScreenController.loadDetailResponse.body?.driverDetails?.firstName} ${loadDetailScreenController.loadDetailResponse.body?.driverDetails?.lastName}",
                                      size: 11.sp,
                                      bold: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                    TextWidget(
                                      text: "Driver",
                                      size: 10.sp,
                                      bold: FontWeight.normal,
                                      style: FontStyle.italic,
                                      color: Colors.black.withOpacity(0.60),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (loadDetailScreenController
                                                .loadDetailResponse
                                                .body
                                                ?.driverDetails
                                                ?.driverChatRoomId ==
                                            null ||
                                        loadDetailScreenController
                                                .loadDetailResponse
                                                .body
                                                ?.driverDetails
                                                ?.driverChatRoomId ==
                                            0) {
                                      print("ifffff");
                                      loadDetailScreenController
                                          .createChatRoom(
                                              loadDetailScreenController
                                                      .loadDetailResponse
                                                      .body
                                                      ?.driverDetails
                                                      ?.id
                                                      .toString() ??
                                                  "")
                                          .then((value) {
                                        dynamic responseData = value.data;
                                        if (responseData["code"] == 200) {
                                          Get.toNamed(Routes.CHAT_DETAIL_SCREEN,
                                              arguments: [
                                                loadDetailScreenController
                                                    .createRoomResponse
                                                    .body
                                                    ?.id,
                                                loadDetailScreenController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.driverDetails
                                                    ?.id,
                                                "${loadDetailScreenController.loadDetailResponse.body?.driverDetails?.firstName} ${loadDetailScreenController.loadDetailResponse.body?.driverDetails?.lastName}",
                                                loadDetailScreenController
                                                    .loadDetailResponse
                                                    .body
                                                    ?.driverDetails
                                                    ?.profile,
                                              ])?.then((value) {
                                            loadDetailScreenController
                                                .loadDetailApi();
                                            loadDetailScreenController.update();
                                          });
                                        }
                                      });
                                    } else {
                                      print("elseee");
                                      Get.toNamed(Routes.CHAT_DETAIL_SCREEN,
                                          arguments: [
                                            loadDetailScreenController
                                                .loadDetailResponse
                                                .body
                                                ?.driverDetails
                                                ?.driverChatRoomId,
                                            loadDetailScreenController
                                                .loadDetailResponse
                                                .body
                                                ?.driverDetails
                                                ?.id,
                                            "${loadDetailScreenController.loadDetailResponse.body?.driverDetails?.firstName} ${loadDetailScreenController.loadDetailResponse.body?.driverDetails?.lastName}",
                                            loadDetailScreenController
                                                .loadDetailResponse
                                                .body
                                                ?.driverDetails
                                                ?.profile,
                                          ])?.then((value) {
                                        loadDetailScreenController
                                            .loadDetailApi();
                                        loadDetailScreenController.update();
                                      });
                                    }
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 6.w, vertical: 0.5.h),
                                    decoration: BoxDecoration(
                                        color: HexColor("#FF6801"),
                                        borderRadius:
                                            BorderRadius.circular(1.w)),
                                    child: TextWidget(
                                      text: "Chat",
                                      size: 9.sp,
                                      bold: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 2.w,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    loadDetailScreenController
                                        .getUnassignedDriversApi();
                                    assignDriverDialog(context);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 4.w, vertical: 0.5.h),
                                    decoration: BoxDecoration(
                                        color: primaryBlueColor,
                                        borderRadius:
                                            BorderRadius.circular(1.w)),
                                    child: TextWidget(
                                      text: "Change",
                                      size: 9.sp,
                                      bold: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        )
                      : const SizedBox.shrink()
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _waybillBottomSheet(LoadDetailScreenController controller) {
    final body = controller.waybillResponseModel?.body;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(3.h)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 12.w,
                height: 0.6.h,
                margin: EdgeInsets.only(bottom: 2.h),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(1.h),
                ),
              ),
            ),
            TextWidget(
              text: "Waybill Details",
              size: 13.sp,
              bold: FontWeight.w600,
              color: Colors.black,
            ),
            SizedBox(height: 2.h),
            _waybillRow("Waybill No.", body?.waybillNumber ?? "-"),
            _waybillRow("Pickup Address", body?.pickupDetails?.address ?? "-"),
            _waybillRow(
                "Drop-off Address", body?.dropoffDetails?.address ?? "-"),
            _waybillRow("Pickup Time",
                "${body?.pickupDetails?.date ?? '-'} ${body?.pickupDetails?.time ?? ''}"),
            _waybillRow("Driver", body?.carrierDetails?.driverName ?? "-"),
            _waybillRow("Truck", body?.carrierDetails?.truckNumber ?? "-"),
            SizedBox(height: 2.h),
            TextWidget(
              text: "Cargo Details",
              size: 11.sp,
              bold: FontWeight.w600,
              color: Colors.black,
            ),
            SizedBox(height: 1.h),
            ...?body?.cargoDetails?.map((cargo) => Container(
                  margin: EdgeInsets.only(bottom: 1.h),
                  padding: EdgeInsets.symmetric(vertical: 1.h),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            color: HexColor("#EDEFEF"), width: 0.1.h)),
                  ),
                  child: TextWidget(
                    text:
                        "- ${cargo.name} (${cargo.quantity} ${cargo.type}, ${cargo.weight}kg)",
                    size: 10.sp,
                    bold: FontWeight.normal,
                    color: Colors.black.withOpacity(0.70),
                  ),
                )),
            SizedBox(height: 2.h),
            _waybillRow("Total Fare",
                "${body?.financials?.currency ?? ''}${body?.financials?.price ?? 0}"),
            SizedBox(height: 3.h),
            Center(
              child: InkWell(
                onTap: () async {
                  await Permission.photos.request();
                  await Permission.storage.request();
                  controller.downloadWaybillPdf();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.h),
                  decoration: BoxDecoration(
                      color: primaryBlueColor,
                      border: Border.all(width: 1, color: primaryBlueColor),
                      borderRadius: BorderRadius.circular(4)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextWidget(
                        text: "View",
                        size: 14.sp,
                        bold: FontWeight.w400,
                        color: whiteColor,
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Icon(Icons.picture_as_pdf,color: whiteColor,)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _waybillRow(String label, String value) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 0.8.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 35.w,
          child: TextWidget(
            text: "$label:",
            size: 10.sp,
            bold: FontWeight.w600,
            color: Colors.black.withOpacity(0.75),
          ),
        ),
        Expanded(
          child: TextWidget(
            text: value,
            size: 10.sp,
            bold: FontWeight.normal,
            color: Colors.black.withOpacity(0.65),
          ),
        )
      ],
    ),
  );
}


  void assignDriverDialog(BuildContext context) {
    showDialog(
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.8),
      context: context,
      builder: (_) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(1.h),
          ),
          content: Container(
            padding:
                EdgeInsets.only(left: 4.w, right: 2.w, bottom: 2.h, top: 0.2.h),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(1.h),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: 6.w,
                            height: 4.4.h,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black,
                            ),
                            child: Icon(Icons.close,
                                color: Colors.white, size: 2.2.h),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 1.4.h),
                        child: Center(
                          child: Text(
                            "Available Driver",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.maxFinite,
                    height: 36.h,
                    child: loadDetailScreenController
                                .getUnassignedDrivers.body?.isEmpty ==
                            true
                        ? Column(
                            children: [
                              SizedBox(height: 4.h),
                              Image.asset("assets/images/no_driver_added.png",
                                  height: 20.h, width: double.infinity),
                              SizedBox(height: 2.h),
                              TextWidget(
                                text: "No driver found",
                                size: 12.sp,
                                bold: FontWeight.w400,
                                color: subTextColor,
                                alignment: TextAlign.center,
                              ),
                            ],
                          )
                        : ListView.separated(
                            itemCount: loadDetailScreenController
                                    .getUnassignedDrivers.body?.length ??
                                0,
                            shrinkWrap: true,
                            physics: const ClampingScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: EdgeInsets.only(
                                    bottom: 1.h, top: 1.h, right: 2.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        loadDetailScreenController
                                                    .getUnassignedDrivers
                                                    .body?[index]
                                                    .profile ==
                                                null
                                            ? CircleAvatar(
                                                radius: 3.h,
                                                backgroundColor: Colors.white,
                                                child: CircleAvatar(
                                                    radius: 2.8.h,
                                                    backgroundColor: Colors.grey
                                                        .withOpacity(0.30),
                                                    child: SvgPicture.asset(
                                                        "assets/images/drawerProfile.svg")),
                                              )
                                            : CircleAvatar(
                                                radius: 3.h,
                                                backgroundColor: Colors.white,
                                                child: CircleAvatar(
                                                  radius: 2.8.h,
                                                  backgroundColor: Colors.black
                                                      .withOpacity(0.30),
                                                  child: ClipOval(
                                                    child: Container(
                                                      height: double.infinity,
                                                      width: double.infinity,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Image.network(
                                                        loadDetailScreenController
                                                                .loadDetailResponse
                                                                .body
                                                                ?.driverDetails
                                                                ?.profile ??
                                                            '',
                                                        fit: BoxFit.cover,
                                                        loadingBuilder:
                                                            (BuildContext
                                                                    context,
                                                                Widget child,
                                                                ImageChunkEvent?
                                                                    loadingProgress) {
                                                          if (loadingProgress ==
                                                              null) {
                                                            return child; // If the image is fully loaded, display it
                                                          } else {
                                                            return Shimmer
                                                                .fromColors(
                                                              baseColor: Colors
                                                                  .grey.shade400
                                                                  .withOpacity(
                                                                      0.5),
                                                              highlightColor:
                                                                  Colors.grey
                                                                      .shade100,
                                                              child: Container(
                                                                decoration: const BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    shape: BoxShape
                                                                        .circle),
                                                              ),
                                                            );
                                                          }
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  // backgroundImage: NetworkImage( loadDetailScreenController.getMyTruckResponse.body?[index].profile??''),
                                                ),
                                              ),
                                        SizedBox(width: 4.w),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextWidget(
                                              text:
                                                  "${loadDetailScreenController.getUnassignedDrivers.body?[index].firstName}",
                                              size: 11.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 2.w,
                                                    vertical: 0.5.h),
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: subPrimaryBlueColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          0.4.h),
                                                ),
                                                child: TextWidget(
                                                  text:
                                                      "${loadDetailScreenController.getUnassignedDrivers.body?[index].driverExperience} Years",
                                                  size: 8.sp,
                                                  bold: FontWeight.bold,
                                                  color: primaryBlueColor,
                                                )),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    GestureDetector(
                                        onTap: () {
                                          loadDetailScreenController
                                              .assignDriverApi(
                                                  index,
                                                  loadDetailScreenController
                                                          .getUnassignedDrivers
                                                          .body?[index]
                                                          .id ??
                                                      0,
                                                  loadDetailScreenController
                                                          .loadDetailResponse
                                                          .body
                                                          ?.truckDetails
                                                          ?.id ??
                                                      0);
                                          loadDetailScreenController.update();
                                        },
                                        child: Container(
                                            height: 2.8.h,
                                            width: 16.w,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: primaryBlueColor,
                                              borderRadius:
                                                  BorderRadius.circular(0.6.h),
                                            ),
                                            child: TextWidget(
                                              alignment: TextAlign.center,
                                              text: "Assign",
                                              size: 8.sp,
                                              bold: FontWeight.bold,
                                              color: whiteColor,
                                            )))
                                  ],
                                ),
                              );
                            },
                            separatorBuilder: (context, i) {
                              return Container(
                                margin: EdgeInsets.symmetric(horizontal: 4.w),
                                width: double.infinity,
                                height: 0.1.h,
                                color: hintTextColor.withOpacity(0.4),
                              ); // Replace with your actual item widget
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ).then((value) => loadDetailScreenController.loadDetailApi());
  }
}

