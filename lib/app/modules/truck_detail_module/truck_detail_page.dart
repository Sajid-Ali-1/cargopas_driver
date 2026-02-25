import 'package:cargopas_driver_v1/app/modules/truck_detail_module/truck_detail_controller.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/more_popup_menu.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class TruckDetailPage extends GetView<TruckDetailController> {
  final TruckDetailController truckDetailController =
      Get.find<TruckDetailController>();

  TruckDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: truckDetailController,
        builder: (_) {
          return Stack(
            children: [
              ScreenSafeArea(
                appBar: customAppBar(
                    color: Colors.black,
                    title: "Detail",
                    weight: FontWeight.w600,
                    onTap: () {
                      Get.back();
                    },
                    actions: [
                      FocusedMenuHolder(
                          menuWidth: 30.w,
                          isChatScreenTrue: true,
                          animateMenuItems: true,
                          menuItems: [
                            FocusedMenuItem(
                                title: Row(
                                  children: [
                                    SvgPicture.asset(
                                        "assets/images/edit_icon_more.svg"),
                                    SizedBox(width: 4.w),
                                    TextWidget(
                                        text: "Edit ",
                                        size: 12.sp,
                                        bold: FontWeight.w400,
                                        color: primaryBlueColor),
                                  ],
                                ),
                                backgroundColor: whiteColor,
                                onPressed: () {
                                  Get.toNamed(Routes.EDIT_TRUCK,
                                          arguments: truckDetailController
                                              .getTruckDetailResponse)
                                      ?.then((value) => truckDetailController
                                          .getTruckDetailApi());
                                }),
                            FocusedMenuItem(
                                title: Row(
                                  children: [
                                    SvgPicture.asset(
                                        "assets/images/delete_icon_more.svg"),
                                    SizedBox(width: 4.w),
                                    TextWidget(
                                        text: "Delete ",
                                        size: 12.sp,
                                        bold: FontWeight.w400,
                                        color: HexColor("FF6801")),
                                  ],
                                ),
                                backgroundColor: whiteColor,
                                onPressed: () {
                                  truckDetailController.removeTruckApi();
                                  truckDetailController.update();
                                })
                          ],
                          onPressed: () {},
                          child: Padding(
                            padding: EdgeInsets.only(right: 2.w),
                            child: const Icon(
                              Icons.more_vert,
                              color: Colors.black,
                            ),
                          ))
                    ]),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          CarouselSlider(
                              carouselController:
                                  truckDetailController.carouselController,
                              options: CarouselOptions(
                                initialPage: truckDetailController.currentIndex,
                                onPageChanged: (int index, reason) {
                                  truckDetailController.currentIndex = index;
                                  truckDetailController.update();
                                  print("INDEX:::$index REASON::$reason");
                                },
                                height: 40.h,
                                viewportFraction: 1,
                                enableInfiniteScroll: false,
                                scrollDirection: Axis.horizontal,
                              ),
                              items: [
                                for (var i = 0;
                                    i <
                                        (truckDetailController
                                                .getTruckDetailResponse
                                                .body
                                                ?.truckImages
                                                ?.length ??
                                            0);
                                    i++)
                                  Container(
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                            image: NetworkImage(
                                                truckDetailController
                                                        .getTruckDetailResponse
                                                        .body
                                                        ?.truckImages?[i]
                                                        .truckImage ??
                                                    ""),
                                            fit: BoxFit.fill)),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(2.w),
                                      child: Image.network(
                                        truckDetailController
                                                .getTruckDetailResponse
                                                .body
                                                ?.truckImages?[i]
                                                .truckImage ??
                                            "",
                                        fit: BoxFit.fill,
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
                                                    shape: BoxShape.rectangle),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  )
                              ]),
                          truckDetailController.getTruckDetailResponse.body
                                      ?.truckImages?.length ==
                                  1
                              ? const SizedBox.shrink()
                              : SizedBox(
                                  height: 2.h,
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemCount: truckDetailController
                                              .getTruckDetailResponse
                                              .body
                                              ?.truckImages
                                              ?.length ??
                                          0,
                                      itemBuilder: (context, i) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 0.6.w),
                                          child: Container(
                                            width: 2.6.w,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: truckDetailController
                                                            .currentIndex ==
                                                        i
                                                    ? primaryBlueColor
                                                    : Colors.white
                                                        .withOpacity(0.4)),
                                          ),
                                        );
                                      }),
                                )
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 2.h),
                            TextWidget(
                                text: truckDetailController
                                        .getTruckDetailResponse.body?.truckNo ??
                                    "",
                                size: 14.sp,
                                bold: FontWeight.w600,
                                color: Colors.black),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                    text: truckDetailController
                                            .getTruckDetailResponse
                                            .body
                                            ?.truckType ??
                                        "",
                                    size: 10.sp,
                                    bold: FontWeight.w400,
                                    color: subTextColor),
                                TextWidget(
                                    text:
                                        "₦ ${truckDetailController.getTruckDetailResponse.body?.pricePerMile ?? ""}/ Km",
                                    size: 12.sp,
                                    bold: FontWeight.w600,
                                    color: primaryBlueColor),
                              ],
                            ),
                            SizedBox(height: 2.h),
                            Material(
                              elevation: 2,
                              borderRadius: BorderRadius.circular(4.h),
                              child: Container(
                                height: 6.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.h),
                                  color: HexColor("FAFAFA"),
                                  // boxShadow: [BoxShadow(color: HexColor("E2E2E2"), blurRadius: 4, offset: Offset(0, 1))],
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    TextWidget(
                                        text:
                                            "Length : ${truckDetailController.getTruckDetailResponse.body?.truckLength ?? ""}",
                                        size: 10.sp,
                                        bold: FontWeight.w400,
                                        color: Colors.black),
                                    Container(
                                      height: 4.h,
                                      width: 0.2.w,
                                      color: HexColor("E2E2E2"),
                                    ),
                                    TextWidget(
                                        text:
                                            "Width : ${truckDetailController.getTruckDetailResponse.body?.truckWidth ?? ""}",
                                        size: 10.sp,
                                        bold: FontWeight.w400,
                                        color: Colors.black),
                                    Container(
                                      height: 4.h,
                                      width: 0.2.w,
                                      color: HexColor("E2E2E2"),
                                    ),
                                    TextWidget(
                                        text:
                                            "Height : ${truckDetailController.getTruckDetailResponse.body?.truckHeight ?? ""}",
                                        size: 10.sp,
                                        bold: FontWeight.w400,
                                        color: Colors.black),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 2.h),
                            truckDetailController.getTruckDetailResponse.body
                                        ?.is_approved ==
                                    0
                                ? const SizedBox.shrink()
                                : TextWidget(
                                    text: "ASSIGNED DRIVER",
                                    size: 12.sp,
                                    bold: FontWeight.w600,
                                    color: Colors.black),
                            truckDetailController.getTruckDetailResponse.body
                                        ?.is_approved ==
                                    0
                                ? const SizedBox.shrink()
                                : SizedBox(
                                    height: 2.h,
                                  ),
                            truckDetailController.getTruckDetailResponse.body
                                        ?.is_approved ==
                                    0
                                ? const SizedBox.shrink()
                                : Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          truckDetailController
                                                      .getTruckDetailResponse
                                                      .body
                                                      ?.driverDetails
                                                      ?.profile ==
                                                  null
                                              ? CircleAvatar(
                                                  radius: 2.8.h,
                                                  backgroundColor: Colors.white,
                                                  child: CircleAvatar(
                                                      radius: 3.2.h,
                                                      backgroundColor: Colors
                                                          .grey
                                                          .withOpacity(0.30),
                                                      child: SvgPicture.asset(
                                                          "assets/images/drawerProfile.svg")),
                                                )
                                              : CircleAvatar(
                                                  radius: 3.3.h,
                                                  backgroundColor: Colors.white,
                                                  child: CircleAvatar(
                                                    radius: 3.2.h,
                                                    backgroundColor: Colors
                                                        .black
                                                        .withOpacity(0.30),
                                                    child: ClipOval(
                                                      child: Container(
                                                        height: double.infinity,
                                                        width: double.infinity,
                                                        decoration:
                                                            const BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Image.network(
                                                          truckDetailController
                                                                  .getTruckDetailResponse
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
                                                                    .grey
                                                                    .shade400
                                                                    .withOpacity(
                                                                        0.5),
                                                                highlightColor:
                                                                    Colors.grey
                                                                        .shade100,
                                                                child:
                                                                    Container(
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
                                                    // backgroundImage: NetworkImage( truckDetailController.getMyTruckResponse.body?[index].profile??''),
                                                  ),
                                                ),
                                          SizedBox(width: 4.w),
                                          truckDetailController
                                                      .getTruckDetailResponse
                                                      .body
                                                      ?.driverDetails
                                                      ?.firstName ==
                                                  null
                                              ? Center(
                                                  child: TextWidget(
                                                    text:
                                                        "Please assign a Driver",
                                                    size: 12.sp,
                                                    bold: FontWeight.normal,
                                                    color: Colors.black,
                                                  ),
                                                )
                                              : Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    TextWidget(
                                                      text:
                                                          "${truckDetailController.getTruckDetailResponse.body?.driverDetails?.firstName} ${truckDetailController.getTruckDetailResponse.body?.driverDetails?.lastName}",
                                                      size: 12.sp,
                                                      bold: FontWeight.normal,
                                                      color: Colors.black,
                                                    ),
                                                    SizedBox(
                                                      height: 0.4.h,
                                                    ),
                                                    Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 2.w,
                                                                vertical:
                                                                    0.4.h),
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              subPrimaryBlueColor,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      0.4.h),
                                                        ),
                                                        child: TextWidget(
                                                          alignment:
                                                              TextAlign.center,
                                                          text:
                                                              "${truckDetailController.getTruckDetailResponse.body?.driverDetails?.driverExperienceDetails?.driverExperience} years",
                                                          size: 8.sp,
                                                          bold: FontWeight.bold,
                                                          color:
                                                              primaryBlueColor,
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
                                            print("apiHit");
                                          },
                                          child: GestureDetector(
                                            onTap: () {
                                              assignDriverDialog(context);
                                            },
                                            child: Container(
                                                height: 3.h,
                                                width: 18.w,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: primaryBlueColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          0.4.h),
                                                ),
                                                child: TextWidget(
                                                  alignment: TextAlign.center,
                                                  text: truckDetailController
                                                              .getTruckDetailResponse
                                                              .body
                                                              ?.driverDetails
                                                              ?.firstName ==
                                                          null
                                                      ? "Assign"
                                                      : "Change",
                                                  size: 8.sp,
                                                  bold: FontWeight.bold,
                                                  color: whiteColor,
                                                )),
                                          ))
                                    ],
                                  ),
                            truckDetailController.getTruckDetailResponse.body
                                        ?.is_approved ==
                                    0
                                ? const SizedBox.shrink()
                                : SizedBox(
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
                                text: "DOCUMENTS",
                                size: 12.sp,
                                bold: FontWeight.w600,
                                color: Colors.black),
                            SizedBox(
                              height: 2.h,
                            ),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: SizedBox(
                                child: Row(
                                  children: [
                                    Card(
                                      elevation: 0.1.h,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 2.w, vertical: 1.h),
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(2.w)),
                                        width: 38.w,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 2.w,
                                                  vertical: 0.2.h),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          6.w),
                                                  color: primaryBlueColor
                                                      .withOpacity(0.10)),
                                              child: TextWidget(
                                                bold: FontWeight.w500,
                                                size: 7.sp,
                                                color: HexColor("#000000"),
                                                text: 'Vehicle registration',
                                              ),
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Center(
                                                child: SvgPicture.asset(
                                              "assets/images/jpg.svg",
                                              height: 9.h,
                                            )),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Center(
                                                child: TextWidget(
                                              text: truckDetailController
                                                      .getTruckDetailResponse
                                                      .body
                                                      ?.truckMcDot
                                                      ?.split("uploads/")
                                                      .last ??
                                                  "",
                                              size: 8.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black,
                                              decoration:
                                                  TextDecoration.underline,
                                            )),
                                            SizedBox(
                                              height: 1.6.h,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                truckDetailController
                                                    .isMcDotTap = true;
                                                truckDetailController.update();
                                              },
                                              child: Center(
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 6.w,
                                                      vertical: 0.3.h),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              1.w),
                                                      color: primaryBlueColor),
                                                  child: TextWidget(
                                                    bold: FontWeight.w600,
                                                    size: 8.sp,
                                                    color: Colors.white,
                                                    text: 'View',
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 1.6.w,
                                    ),
                                    truckDetailController.getTruckDetailResponse
                                                .body?.truckInsurance ==
                                            null
                                        ? const SizedBox.shrink()
                                        : Card(
                                            elevation: 0.1.h,
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 2.w,
                                                  vertical: 1.h),
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          2.w)),
                                              width: 38.w,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 2.w,
                                                            vertical: 0.2.h),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(6.w),
                                                        color: primaryBlueColor
                                                            .withOpacity(0.10)),
                                                    child: TextWidget(
                                                      bold: FontWeight.w500,
                                                      size: 7.sp,
                                                      color:
                                                          HexColor("#000000"),
                                                      text: 'GIT insurance',
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 1.h,
                                                  ),
                                                  Center(
                                                      child: SvgPicture.asset(
                                                    "assets/images/jpg.svg",
                                                    height: 9.h,
                                                  )),
                                                  SizedBox(
                                                    height: 1.h,
                                                  ),
                                                  Center(
                                                      child: TextWidget(
                                                    text: truckDetailController
                                                            .getTruckDetailResponse
                                                            .body
                                                            ?.truckInsurance
                                                            ?.split("uploads/")
                                                            .last ??
                                                        "",
                                                    size: 8.sp,
                                                    bold: FontWeight.w500,
                                                    color: Colors.black,
                                                    decoration: TextDecoration
                                                        .underline,
                                                  )),
                                                  SizedBox(
                                                    height: 1.6.h,
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      truckDetailController
                                                              .isInsaurenceTap =
                                                          true;
                                                      truckDetailController
                                                          .update();
                                                    },
                                                    child: Center(
                                                      child: Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 6.w,
                                                                vertical:
                                                                    0.3.h),
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        1.w),
                                                            color:
                                                                primaryBlueColor),
                                                        child: TextWidget(
                                                          bold: FontWeight.w600,
                                                          size: 8.sp,
                                                          color: Colors.white,
                                                          text: 'View',
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                    SizedBox(
                                      width: 1.6.w,
                                    ),
                                    Card(
                                      elevation: 0.1.h,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 2.w, vertical: 1.h),
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(2.w)),
                                        width: 38.w,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 2.w,
                                                  vertical: 0.2.h),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          6.w),
                                                  color: primaryBlueColor
                                                      .withOpacity(0.10)),
                                              child: TextWidget(
                                                bold: FontWeight.w500,
                                                size: 7.sp,
                                                color: HexColor("#000000"),
                                                text: 'Proof of address',
                                              ),
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Center(
                                                child: SvgPicture.asset(
                                              "assets/images/jpg.svg",
                                              height: 9.h,
                                            )),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Center(
                                                child: TextWidget(
                                              text: truckDetailController
                                                      .getTruckDetailResponse
                                                      .body
                                                      ?.truckW9Document
                                                      ?.split("uploads/")
                                                      .last ??
                                                  "",
                                              size: 8.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black,
                                              decoration:
                                                  TextDecoration.underline,
                                            )),
                                            SizedBox(
                                              height: 1.6.h,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                truckDetailController
                                                    .isW9DocmentTap = true;
                                                truckDetailController.update();
                                              },
                                              child: Center(
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 6.w,
                                                      vertical: 0.3.h),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              1.w),
                                                      color: primaryBlueColor),
                                                  child: TextWidget(
                                                    bold: FontWeight.w600,
                                                    size: 8.sp,
                                                    color: Colors.white,
                                                    text: 'View',
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 1.6.w,
                                    ),
                                    truckDetailController
                                                .getTruckDetailResponse
                                                .body
                                                ?.truckNoticeOfAssignment ==
                                            null
                                        ? const SizedBox.shrink()
                                        : Card(
                                            elevation: 0.1.h,
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 2.w,
                                                  vertical: 1.h),
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          2.w)),
                                              width: 38.w,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 2.w,
                                                            vertical: 0.2.h),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(6.w),
                                                        color: primaryBlueColor
                                                            .withOpacity(0.10)),
                                                    child: TextWidget(
                                                      bold: FontWeight.w500,
                                                      size: 7.sp,
                                                      color:
                                                          HexColor("#000000"),
                                                      text:
                                                          'Vehicle inspection report',
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 1.h,
                                                  ),
                                                  Center(
                                                      child: SvgPicture.asset(
                                                    "assets/images/jpg.svg",
                                                    height: 9.h,
                                                  )),
                                                  SizedBox(
                                                    height: 1.h,
                                                  ),
                                                  Center(
                                                      child: TextWidget(
                                                    text: truckDetailController
                                                            .getTruckDetailResponse
                                                            .body
                                                            ?.truckNoticeOfAssignment
                                                            ?.split("uploads/")
                                                            .last ??
                                                        "",
                                                    size: 8.sp,
                                                    bold: FontWeight.w500,
                                                    color: Colors.black,
                                                    decoration: TextDecoration
                                                        .underline,
                                                  )),
                                                  SizedBox(
                                                    height: 1.6.h,
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      truckDetailController
                                                              .isNoticeOfAssignmentTap =
                                                          true;
                                                      truckDetailController
                                                          .update();
                                                    },
                                                    child: Center(
                                                      child: Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 6.w,
                                                                vertical:
                                                                    0.3.h),
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        1.w),
                                                            color:
                                                                primaryBlueColor),
                                                        child: TextWidget(
                                                          bold: FontWeight.w600,
                                                          size: 8.sp,
                                                          color: Colors.white,
                                                          text: 'View',
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                    SizedBox(
                                      width: 1.6.w,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            truckDetailController.getTruckDetailResponse.body
                                        ?.is_approved ==
                                    0
                                ? Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 1.4.h, horizontal: 4.w),
                                    decoration: BoxDecoration(
                                        color: HexColor("F2622A")
                                            .withOpacity(0.10),
                                        borderRadius:
                                            BorderRadius.circular(2.w)),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.info_outline,
                                          size: 2.6.h,
                                          color: HexColor("F2622A"),
                                        ),
                                        SizedBox(
                                          width: 2.w,
                                        ),
                                        TextWidget(
                                          text:
                                              "Doc’s confirmation pending from admin",
                                          size: 9.sp,
                                          bold: FontWeight.w500,
                                          color: HexColor("F2622A"),
                                        ),
                                      ],
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: 2.h,
                            ),
                            TextWidget(
                                text: "OTHERS",
                                size: 12.sp,
                                bold: FontWeight.w600,
                                color: Colors.black),
                            SizedBox(
                              height: 2.h,
                            ),
                            Row(
                              children: [
                                TextWidget(
                                  bold: FontWeight.w500,
                                  size: 10.sp,
                                  color: HexColor("#000000"),
                                  text: 'Weight Capacity(kg)',
                                ),
                                SizedBox(
                                  width: 12.w,
                                ),
                                TextWidget(
                                  bold: FontWeight.w500,
                                  size: 10.sp,
                                  color: HexColor("#000000"),
                                  text: truckDetailController
                                          .getTruckDetailResponse
                                          .body
                                          ?.truckCapacity ??
                                      "",
                                ),
                              ],
                            ),
                            // SizedBox(height: 2.h,),
                            // Row(
                            //   children: [
                            //     TextWidget(
                            //       bold: FontWeight.w500,
                            //       size: 10.sp,
                            //       color: HexColor("#000000"),
                            //       text: 'MC/Dot',
                            //     ),
                            //     SizedBox(width: 34.2.w,),
                            //     TextWidget(
                            //       bold: FontWeight.w500,
                            //       size: 10.sp,
                            //       color: HexColor("#000000"),
                            //       text:  "WE756565656565666",
                            //     ),
                            //   ],
                            // ),
                            SizedBox(
                              height: 16.h,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              truckDetailController.isInsaurenceTap == true
                  ? GestureDetector(
                      onTap: () {
                        truckDetailController.isInsaurenceTap = false;
                        truckDetailController.update();
                      },
                      child: Container(
                        color: Colors.black,
                        height: double.maxFinite,
                        width: double.maxFinite,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(1.h),
                          child: Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(right: 4.w, top: 2.h),
                                child: Align(
                                    alignment: Alignment.topRight,
                                    child: Container(
                                        width: 6.w,
                                        height: 4.h,
                                        decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.black,
                                          size: 2.2.h,
                                        ))),
                              ),
                              Center(
                                child: Image.network(
                                  truckDetailController.getTruckDetailResponse
                                          .body?.truckInsurance ??
                                      "",
                                  fit: BoxFit.contain,
                                  loadingBuilder: (BuildContext context,
                                      Widget child,
                                      ImageChunkEvent? loadingProgress) {
                                    if (loadingProgress == null) {
                                      return child; // If the image is fully loaded, display it
                                    } else {
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: primaryBlueColor,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : Container(),
              truckDetailController.isW9DocmentTap == true
                  ? GestureDetector(
                      onTap: () {
                        truckDetailController.isW9DocmentTap = false;
                        truckDetailController.update();
                      },
                      child: Container(
                        color: Colors.black,
                        height: double.maxFinite,
                        width: double.maxFinite,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(1.h),
                          child: Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(right: 4.w, top: 2.h),
                                child: Align(
                                    alignment: Alignment.topRight,
                                    child: Container(
                                        width: 6.w,
                                        height: 4.h,
                                        decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.black,
                                          size: 2.2.h,
                                        ))),
                              ),
                              Center(
                                child: Image.network(
                                  truckDetailController.getTruckDetailResponse
                                          .body?.truckW9Document ??
                                      "",
                                  fit: BoxFit.contain,
                                  loadingBuilder: (BuildContext context,
                                      Widget child,
                                      ImageChunkEvent? loadingProgress) {
                                    if (loadingProgress == null) {
                                      return child; // If the image is fully loaded, display it
                                    } else {
                                      // return Shimmer.fromColors(
                                      //   baseColor: Colors.grey.shade400.withOpacity(0.5),
                                      //   highlightColor: Colors.grey.shade100,
                                      //   child: Container(
                                      //     decoration: BoxDecoration(
                                      //         color: Colors.white,
                                      //         shape: BoxShape.rectangle
                                      //     ),
                                      //
                                      //   ),
                                      // );
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: primaryBlueColor,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : Container(),
              truckDetailController.isMcDotTap == true
                  ? GestureDetector(
                      onTap: () {
                        truckDetailController.isMcDotTap = false;
                        truckDetailController.update();
                      },
                      child: Container(
                        color: Colors.black,
                        height: double.maxFinite,
                        width: double.maxFinite,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(1.h),
                          child: Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(right: 4.w, top: 2.h),
                                child: Align(
                                    alignment: Alignment.topRight,
                                    child: Container(
                                        width: 6.w,
                                        height: 4.h,
                                        decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white),
                                        child: GestureDetector(
                                            onTap: () {},
                                            child: Icon(
                                              Icons.close,
                                              color: Colors.black,
                                              size: 2.2.h,
                                            )))),
                              ),
                              Center(
                                child: Image.network(
                                  truckDetailController.getTruckDetailResponse
                                          .body?.truckMcDot ??
                                      "",
                                  fit: BoxFit.contain,
                                  loadingBuilder: (BuildContext context,
                                      Widget child,
                                      ImageChunkEvent? loadingProgress) {
                                    if (loadingProgress == null) {
                                      return child; // If the image is fully loaded, display it
                                    } else {
                                      // return Shimmer.fromColors(
                                      //   baseColor: Colors.grey.shade400.withOpacity(0.5),
                                      //   highlightColor: Colors.grey.shade100,
                                      //   child: Container(
                                      //     decoration: BoxDecoration(
                                      //         color: Colors.white,
                                      //         shape: BoxShape.rectangle
                                      //     ),
                                      //
                                      //   ),
                                      // );
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: primaryBlueColor,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : Container(),
              truckDetailController.isNoticeOfAssignmentTap == true
                  ? GestureDetector(
                      onTap: () {
                        truckDetailController.isNoticeOfAssignmentTap = false;
                        truckDetailController.update();
                      },
                      child: Container(
                        color: Colors.black,
                        height: double.maxFinite,
                        width: double.maxFinite,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(1.h),
                          child: Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(right: 4.w, top: 2.h),
                                child: Align(
                                    alignment: Alignment.topRight,
                                    child: Container(
                                        width: 6.w,
                                        height: 4.h,
                                        decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.black,
                                          size: 2.2.h,
                                        ))),
                              ),
                              Center(
                                child: Image.network(
                                  truckDetailController.getTruckDetailResponse
                                          .body?.truckNoticeOfAssignment ??
                                      "",
                                  fit: BoxFit.contain,
                                  loadingBuilder: (BuildContext context,
                                      Widget child,
                                      ImageChunkEvent? loadingProgress) {
                                    if (loadingProgress == null) {
                                      return child; // If the image is fully loaded, display it
                                    } else {
                                      // return Shimmer.fromColors(
                                      //   baseColor: Colors.grey.shade400.withOpacity(0.5),
                                      //   highlightColor: Colors.grey.shade100,
                                      //   child: Container(
                                      //     decoration: BoxDecoration(
                                      //         color: Colors.white,
                                      //         shape: BoxShape.rectangle
                                      //     ),
                                      //
                                      //   ),
                                      // );
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: primaryBlueColor,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : Container()
            ],
          );
        });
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
                    child: truckDetailController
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
                            itemCount: truckDetailController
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
                                        truckDetailController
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
                                                        truckDetailController
                                                                .getTruckDetailResponse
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
                                                  // backgroundImage: NetworkImage( truckDetailController.getMyTruckResponse.body?[index].profile??''),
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
                                                  "${truckDetailController.getUnassignedDrivers.body?[index].firstName}",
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
                                                      "${truckDetailController.getUnassignedDrivers.body?[index].driverExperience} Years",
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
                                          truckDetailController.assignDriverApi(
                                              index,
                                              truckDetailController
                                                      .getUnassignedDrivers
                                                      .body?[index]
                                                      .id ??
                                                  0,
                                              truckDetailController
                                                      .getTruckDetailResponse
                                                      .body
                                                      ?.id ??
                                                  0);
                                          truckDetailController.update();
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
    ).then((value) => truckDetailController.getTruckDetailApi());
  }
}
