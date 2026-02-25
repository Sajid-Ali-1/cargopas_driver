import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../helper_widgets/CustomDivider.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';

import 'my_trucks_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyTrucksScreenPage extends GetView<MyTrucksScreenController> {
  final MyTrucksScreenController myTrucksScreenController =
      Get.find<MyTrucksScreenController>();

  MyTrucksScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: myTrucksScreenController,
        builder: (_) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: ScreenSafeArea(
              resizeToAvoidBottomInset: false,
              appBar: customAppBar(
                color: Colors.black,
                title: "My Trucks",
                weight: FontWeight.w600,
                onTap: () {
                  Get.back();
                },
                bottom: PreferredSize(
                  preferredSize: Size(double.maxFinite, 6.h),
                  child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                      child: TextFormField(
                        cursorColor: Colors.black,
                        onChanged: (value) {
                          if (value.isNotEmpty == true) {
                            myTrucksScreenController.refinedList.clear();
                            var matchingElements = myTrucksScreenController
                                .getMyTruckResponse.body
                                ?.where((element) =>
                                    element.truckNo?.contains(value) ?? false);
                            myTrucksScreenController.refinedList
                                .addAll(matchingElements ?? []);
                          } else {
                            myTrucksScreenController.refinedList.clear();
                            myTrucksScreenController.refinedList.addAll(
                                myTrucksScreenController
                                        .getMyTruckResponse.body ??
                                    []);
                          }
                          myTrucksScreenController.update();
                        },
                        decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 0.8.h, horizontal: 4.w),
                            enabledBorder: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: Colors.transparent),
                                borderRadius: BorderRadius.circular(2.w)),
                            border: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: Colors.transparent),
                                borderRadius: BorderRadius.circular(2.w)),
                            focusedBorder: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: Colors.transparent),
                                borderRadius: BorderRadius.circular(2.w)),
                            filled: true,
                            hintStyle: TextStyle(
                                fontSize: 11.sp,
                                color: Colors.black.withOpacity(0.30),
                                fontWeight: FontWeight.w500),
                            hintText: "Search here",
                            suffixIcon: Padding(
                              padding: EdgeInsets.all(2.h),
                              child:
                                  SvgPicture.asset("assets/images/search.svg"),
                            )),
                      )),
                ),
              ),
              floatingActionButton: GestureDetector(
                onTap: () {
                  Get.toNamed(Routes.ADD_TRUCK)?.then(
                      (value) => myTrucksScreenController.getTrucksApi());
                },
                child: CircleAvatar(
                  radius: 4.h,
                  backgroundColor: primaryBlueColor,
                  child: Icon(Icons.add, color: whiteColor, size: 4.h),
                ),
              ),
              child: myTrucksScreenController.getMyTruckResponse.body?.isEmpty ==
                      true
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/add_truck.png",
                            height: 38.h, width: double.infinity),
                        SizedBox(height: 4.h),
                        TextWidget(
                          text: "No Trucks Added Yet",
                          size: 12.sp,
                          bold: FontWeight.w400,
                          color: subTextColor,
                          alignment: TextAlign.center,
                        ),
                        SizedBox(height: 12.h),
                      ],
                    )
                  : myTrucksScreenController.getMyTruckResponse.body != null &&
                          myTrucksScreenController.refinedList.isEmpty == true
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/add_truck.png",
                                height: 38.h, width: double.infinity),
                            SizedBox(height: 4.h),
                            TextWidget(
                              text: "No Trucks Added Yet",
                              size: 12.sp,
                              bold: FontWeight.w400,
                              color: subTextColor,
                              alignment: TextAlign.center,
                            ),
                            SizedBox(height: 12.h),
                          ],
                        )
                      : myTrucksScreenController.getMyTruckResponse.body == null
                          ? Shimmer.fromColors(
                              baseColor: Colors.grey.shade400.withOpacity(0.5),
                              highlightColor: Colors.grey.shade100,
                              child: ListView.builder(
                                itemCount: 1,
                                padding: EdgeInsets.symmetric(vertical: 2.h),
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: EdgeInsets.symmetric(
                                        horizontal: 4.w, vertical: 1.h),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 4.w, vertical: 2.h),
                                    width: double.maxFinite,
                                    decoration: BoxDecoration(
                                        color: Colors.grey.withOpacity(0.05),
                                        borderRadius:
                                            BorderRadius.circular(2.w)),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        GestureDetector(
                                            onTap: () {},
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Container(
                                                          width: 13.w,
                                                          height: 6.h,
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        2.w),
                                                            color: Colors.grey,
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 2.4.w,
                                                        ),
                                                        Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Container(
                                                              height: 1.h,
                                                              width: 20.w,
                                                              decoration: BoxDecoration(
                                                                  color: Colors
                                                                      .grey,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              4.w)),
                                                            ),
                                                            SizedBox(
                                                              height: 1.6.h,
                                                            ),
                                                            Container(
                                                              height: 1.h,
                                                              width: 20.w,
                                                              decoration: BoxDecoration(
                                                                  color: Colors
                                                                      .grey,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              4.w)),
                                                            ),
                                                            SizedBox(
                                                              height: 1.6.h,
                                                            ),
                                                            Container(
                                                              height: 0.6.h,
                                                              width: 18.w,
                                                              decoration: BoxDecoration(
                                                                  color: Colors
                                                                      .grey,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              4.w)),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      children: [
                                                        CircleAvatar(
                                                          radius: 1.8.h,
                                                          backgroundColor:
                                                              Colors.grey,
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 1.6.h,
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
                                                          TextWidget(
                                                            text: "Length : ",
                                                            size: 9.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
                                                          ),
                                                          TextWidget(
                                                            text: "19.8 km",
                                                            size: 9.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
                                                          ),
                                                        ],
                                                      ),
                                                      Container(
                                                        height: 4.h,
                                                        width: 0.2.w,
                                                        color: Colors.grey
                                                            .withOpacity(0.30),
                                                      ),
                                                      Row(
                                                        children: [
                                                          TextWidget(
                                                            text: "Width : ",
                                                            size: 9.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
                                                          ),
                                                          TextWidget(
                                                            text: "19.8 km",
                                                            size: 9.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
                                                          ),
                                                        ],
                                                      ),
                                                      Container(
                                                        height: 4.h,
                                                        width: 0.2.w,
                                                        color: Colors.grey
                                                            .withOpacity(0.30),
                                                      ),
                                                      Row(
                                                        children: [
                                                          TextWidget(
                                                            text: "Height : ",
                                                            size: 9.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
                                                          ),
                                                          TextWidget(
                                                            text: "19.8 km",
                                                            size: 9.sp,
                                                            bold:
                                                                FontWeight.w400,
                                                            color: Colors.black
                                                                .withOpacity(
                                                                    0.30),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            )),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            )
                          : ListView.builder(
                              itemCount:
                                  myTrucksScreenController.refinedList.length,
                              padding: EdgeInsets.symmetric(vertical: 2.h),
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed(Routes.TRUCK_DETAIL,
                                            arguments: myTrucksScreenController
                                                .refinedList[index].id)
                                        ?.then((value) =>
                                            myTrucksScreenController
                                                .getTrucksApi());
                                  },
                                  child: Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 4.w, vertical: 1.6.h),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 4.w, vertical: 2.h),
                                      width: double.maxFinite,
                                      decoration: BoxDecoration(
                                          color: Colors.grey.withOpacity(0.05),
                                          borderRadius:
                                              BorderRadius.circular(2.w)),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      Get.toNamed(
                                                              Routes
                                                                  .TRUCK_DETAIL,
                                                              arguments:
                                                                  myTrucksScreenController
                                                                      .refinedList[
                                                                          index]
                                                                      .id)
                                                          ?.then((value) =>
                                                              myTrucksScreenController
                                                                  .getTrucksApi());
                                                    },
                                                    child: Container(
                                                      width: 13.w,
                                                      height: 6.h,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      2.w),
                                                          color: Colors.grey,
                                                          image: DecorationImage(
                                                              image: NetworkImage(myTrucksScreenController
                                                                      .refinedList[
                                                                          index]
                                                                      .truckImages
                                                                      ?.first
                                                                      .truckImage ??
                                                                  ""),
                                                              fit: BoxFit
                                                                  .cover)),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(2.w),
                                                        child: Image.network(
                                                          myTrucksScreenController
                                                                  .refinedList[
                                                                      index]
                                                                  .truckImages
                                                                  ?.first
                                                                  .truckImage ??
                                                              "",
                                                          fit: BoxFit.fill,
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
                                                                          .rectangle),
                                                                ),
                                                              );
                                                            }
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 2.4.w,
                                                  ),
                                                  Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      TextWidget(
                                                        text:
                                                            myTrucksScreenController
                                                                    .refinedList[
                                                                        index]
                                                                    .truckNo ??
                                                                "",
                                                        size: 10.sp,
                                                        bold: FontWeight.w600,
                                                        color: Colors.black,
                                                      ),
                                                      TextWidget(
                                                        text: myTrucksScreenController
                                                                .refinedList[
                                                                    index]
                                                                .truckType ??
                                                            "",
                                                        size: 9.sp,
                                                        bold: FontWeight.w500,
                                                        color: Colors.grey
                                                            .withOpacity(0.90),
                                                      ),
                                                      TextWidget(
                                                        text:
                                                            "₦ ${myTrucksScreenController.refinedList[index].pricePerMile ?? ""}/ Km",
                                                        size: 10.sp,
                                                        bold: FontWeight.w500,
                                                        color: primaryBlueColor,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                children: [
                                                  myTrucksScreenController
                                                              .refinedList[
                                                                  index]
                                                              .driverDetails
                                                              ?.profile ==
                                                          null
                                                      ? CircleAvatar(
                                                          radius: 1.9.h,
                                                          backgroundColor:
                                                              Colors.white,
                                                          child: CircleAvatar(
                                                              radius: 1.8.h,
                                                              backgroundColor:
                                                                  Colors.grey
                                                                      .withOpacity(
                                                                          0.20),
                                                              child: SvgPicture
                                                                  .asset(
                                                                "assets/images/drawerProfile.svg",
                                                                height: 2.h,
                                                              )),
                                                        )
                                                      : myTrucksScreenController
                                                                  .refinedList[
                                                                      index]
                                                                  .driverDetails ==
                                                              null
                                                          ? const SizedBox
                                                              .shrink()
                                                          : CircleAvatar(
                                                              radius: 1.9.h,
                                                              backgroundColor:
                                                                  Colors.white,
                                                              child:
                                                                  CircleAvatar(
                                                                radius: 1.8.h,
                                                                backgroundColor:
                                                                    Colors.grey,
                                                                child: ClipOval(
                                                                  child:
                                                                      Container(
                                                                    height: double
                                                                        .infinity,
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        const BoxDecoration(
                                                                      shape: BoxShape
                                                                          .circle,
                                                                    ),
                                                                    child: Image
                                                                        .network(
                                                                      myTrucksScreenController
                                                                              .refinedList[index]
                                                                              .driverDetails
                                                                              ?.profile ??
                                                                          "",
                                                                      fit: BoxFit
                                                                          .cover,
                                                                      loadingBuilder: (BuildContext context,
                                                                          Widget
                                                                              child,
                                                                          ImageChunkEvent?
                                                                              loadingProgress) {
                                                                        if (loadingProgress ==
                                                                            null) {
                                                                          return child; // If the image is fully loaded, display it
                                                                        } else {
                                                                          return Shimmer
                                                                              .fromColors(
                                                                            baseColor:
                                                                                Colors.grey.shade400.withOpacity(0.5),
                                                                            highlightColor:
                                                                                Colors.grey.shade100,
                                                                            child:
                                                                                Container(
                                                                              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                                                            ),
                                                                          );
                                                                        }
                                                                      },
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                  SizedBox(
                                                    height: 0.2.h,
                                                  ),
                                                  myTrucksScreenController
                                                              .refinedList[
                                                                  index]
                                                              .driverDetails
                                                              ?.firstName ==
                                                          null
                                                      ? const SizedBox.shrink()
                                                      : TextWidget(
                                                          text:
                                                              "${myTrucksScreenController.refinedList[index].driverDetails?.firstName ?? ""} ${myTrucksScreenController.refinedList[index].driverDetails?.lastName ?? ""}",
                                                          size: 8.sp,
                                                          bold: FontWeight.w500,
                                                          color: Colors.grey,
                                                        ),
                                                ],
                                              )
                                            ],
                                          ),
                                          myTrucksScreenController
                                                      .refinedList[index]
                                                      .isApproved ==
                                                  0
                                              ? Container(
                                                  margin: EdgeInsets.symmetric(
                                                      vertical: 1.h),
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 1.4.h,
                                                      horizontal: 4.w),
                                                  decoration: BoxDecoration(
                                                      color: HexColor("F2622A")
                                                          .withOpacity(0.10),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              2.w)),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Icon(
                                                        Icons.info_outline,
                                                        size: 2.6.h,
                                                        color:
                                                            HexColor("F2622A"),
                                                      ),
                                                      SizedBox(
                                                        width: 2.w,
                                                      ),
                                                      TextWidget(
                                                        text:
                                                            "Doc’s confirmation pending from admin",
                                                        size: 9.sp,
                                                        bold: FontWeight.w500,
                                                        color:
                                                            HexColor("F2622A"),
                                                      ),
                                                    ],
                                                  ))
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
                                            height: 1.h,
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
                                                    TextWidget(
                                                      text: "Length : ",
                                                      size: 9.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.30),
                                                    ),
                                                    TextWidget(
                                                      text:
                                                          myTrucksScreenController
                                                                  .refinedList[
                                                                      index]
                                                                  .truckLength ??
                                                              "",
                                                      size: 9.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.30),
                                                    ),
                                                  ],
                                                ),
                                                Container(
                                                  height: 4.h,
                                                  width: 0.2.w,
                                                  color: Colors.grey
                                                      .withOpacity(0.30),
                                                ),
                                                Row(
                                                  children: [
                                                    TextWidget(
                                                      text: "Width : ",
                                                      size: 9.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.30),
                                                    ),
                                                    TextWidget(
                                                      text:
                                                          myTrucksScreenController
                                                                  .refinedList[
                                                                      index]
                                                                  .truckWidth ??
                                                              "",
                                                      size: 9.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.30),
                                                    ),
                                                  ],
                                                ),
                                                Container(
                                                  height: 4.h,
                                                  width: 0.2.w,
                                                  color: Colors.grey
                                                      .withOpacity(0.30),
                                                ),
                                                Row(
                                                  children: [
                                                    TextWidget(
                                                      text: "Height : ",
                                                      size: 9.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.30),
                                                    ),
                                                    TextWidget(
                                                      text:
                                                          myTrucksScreenController
                                                                  .refinedList[
                                                                      index]
                                                                  .truckHeight ??
                                                              "",
                                                      size: 9.sp,
                                                      bold: FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.30),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      )),
                                );
                              },
                            ),
            ),
          );
        });
  }
}
