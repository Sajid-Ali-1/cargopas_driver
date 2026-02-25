import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import 'my_driver_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyDriverScreenPage extends GetView<MyDriverScreenController> {
  final MyDriverScreenController myDriverScreenController =
      Get.find<MyDriverScreenController>();

  MyDriverScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: myDriverScreenController,
        builder: (_) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: ScreenSafeArea(
              resizeToAvoidBottomInset: false,
              appBar: customAppBar(
                color: Colors.black,
                title: "My Drivers",
                weight: FontWeight.w600,
                onTap: () {
                  Get.back();
                },
                bottom: PreferredSize(
                  preferredSize: Size(double.maxFinite, 6.h),
                  child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: TextFormField(
                        cursorColor: Colors.black,
                        onChanged: (value) {
                          if (value.isNotEmpty == true) {
                            myDriverScreenController.refinedList.clear();
                            var matchingElements = myDriverScreenController
                                .getDriversResponse.body
                                ?.where((element) =>
                                    element.firstName?.contains(value) ??
                                    false);
                            myDriverScreenController.refinedList
                                .addAll(matchingElements ?? []);
                          } else {
                            myDriverScreenController.refinedList.clear();
                            myDriverScreenController.refinedList.addAll(
                                myDriverScreenController
                                        .getDriversResponse.body ??
                                    []);
                          }
                          myDriverScreenController.update();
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
                  Get.toNamed(Routes.ADD_DRIVER)?.then(
                      (value) => myDriverScreenController.getDriversApi());
                },
                child: CircleAvatar(
                  radius: 4.h,
                  backgroundColor: primaryBlueColor,
                  child: Icon(Icons.add, color: whiteColor, size: 4.h),
                ),
              ),
              child: myDriverScreenController.getDriversResponse.body?.isEmpty ==
                      true
                  ? Column(
                      children: [
                        SizedBox(height: 4.h),
                        Image.asset("assets/images/no_driver_added.png",
                            height: 40.h, width: double.infinity),
                        SizedBox(height: 4.h),
                        TextWidget(
                          text: "No Driver Added Yet",
                          size: 12.sp,
                          bold: FontWeight.w400,
                          color: subTextColor,
                          alignment: TextAlign.center,
                        ),
                      ],
                    )
                  : myDriverScreenController.getDriversResponse.body != null &&
                          myDriverScreenController.refinedList.isEmpty == true
                      ? Column(
                          children: [
                            SizedBox(height: 4.h),
                            Image.asset("assets/images/no_driver_added.png",
                                height: 40.h, width: double.infinity),
                            SizedBox(height: 4.h),
                            TextWidget(
                              text: "No driver found",
                              size: 12.sp,
                              bold: FontWeight.w400,
                              color: subTextColor,
                              alignment: TextAlign.center,
                            ),
                          ],
                        )
                      : myDriverScreenController.getDriversResponse.body == null
                          ? Shimmer.fromColors(
                              baseColor: Colors.grey.shade400.withOpacity(0.5),
                              highlightColor: Colors.grey.shade100,
                              child: ListView.separated(
                                itemCount: 1,
                                padding: EdgeInsets.symmetric(vertical: 2.h),
                                itemBuilder: (context, index) {
                                  return Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 4.w),
                                    height: 10.h,
                                    width: double.infinity,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            myDriverScreenController
                                                        .getDriversResponse
                                                        .body?[index]
                                                        .profile ==
                                                    null
                                                ? CircleAvatar(
                                                    radius: 3.2.h,
                                                    backgroundColor: Colors.grey
                                                        .withOpacity(0.30),
                                                    child: SvgPicture.asset(
                                                        "assets/images/drawerProfile.svg"))
                                                : CircleAvatar(
                                                    radius: 3.2.h,
                                                    backgroundColor: Colors
                                                        .black
                                                        .withOpacity(0.30),
                                                    backgroundImage: NetworkImage(
                                                        myDriverScreenController
                                                                .getDriversResponse
                                                                .body?[index]
                                                                .profile ??
                                                            ''),
                                                  ),
                                            SizedBox(width: 4.w),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                TextWidget(
                                                  text: "Loading",
                                                  size: 11.sp,
                                                  bold: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(
                                                  height: 1.h,
                                                ),
                                                Container(
                                                    height: 2.h,
                                                    width: 18.w,
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          subPrimaryBlueColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              0.4.h),
                                                    ),
                                                    child: TextWidget(
                                                      alignment:
                                                          TextAlign.center,
                                                      text:
                                                          "${myDriverScreenController.getDriversResponse.body?[index].driverDetails?.driverExperience ?? ''} years",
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
                                        Container(
                                            height: 2.h,
                                            width: 18.w,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: primaryBlueColor,
                                              borderRadius:
                                                  BorderRadius.circular(0.4.h),
                                            ),
                                            child: TextWidget(
                                              alignment: TextAlign.center,
                                              text: "Assign",
                                              size: 8.sp,
                                              bold: FontWeight.bold,
                                              color: whiteColor,
                                            ))
                                      ],
                                    ),
                                  );
                                },
                                separatorBuilder: (context, i) {
                                  return Container(
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 4.w),
                                    width: double.infinity,
                                    height: 0.1.h,
                                    color: hintTextColor.withOpacity(0.4),
                                  );
                                },
                              ),
                            )
                          : ListView.separated(
                              itemCount:
                                  myDriverScreenController.refinedList.length,
                              padding: EdgeInsets.symmetric(vertical: 2.h),
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed(Routes.DRIVER_DETAIL_SCREEN,
                                            arguments: myDriverScreenController
                                                .refinedList[index].id)
                                        ?.then((value) =>
                                            myDriverScreenController
                                                .getDriversApi());
                                  },
                                  child: Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 4.w),
                                    margin: EdgeInsets.symmetric(vertical: 1.h),
                                    width: double.maxFinite,
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                myDriverScreenController
                                                            .refinedList[index]
                                                            .profile ==
                                                        null
                                                    ? CircleAvatar(
                                                        radius: 3.3.h,
                                                        backgroundColor:
                                                            Colors.white,
                                                        child: CircleAvatar(
                                                            radius: 3.2.h,
                                                            backgroundColor:
                                                                Colors.grey
                                                                    .withOpacity(
                                                                        0.30),
                                                            child: SvgPicture.asset(
                                                                "assets/images/drawerProfile.svg")),
                                                      )
                                                    : CircleAvatar(
                                                        radius: 3.3.h,
                                                        backgroundColor:
                                                            Colors.white,
                                                        child: CircleAvatar(
                                                          radius: 3.2.h,
                                                          backgroundColor:
                                                              Colors.black
                                                                  .withOpacity(
                                                                      0.30),
                                                          child: ClipOval(
                                                            child: Container(
                                                              height: double
                                                                  .infinity,
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  const BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              child:
                                                                  Image.network(
                                                                myDriverScreenController
                                                                        .refinedList[
                                                                            index]
                                                                        .profile ??
                                                                    '',
                                                                fit: BoxFit
                                                                    .cover,
                                                                loadingBuilder: (BuildContext
                                                                        context,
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
                                                                      baseColor: Colors
                                                                          .grey
                                                                          .shade400
                                                                          .withOpacity(
                                                                              0.5),
                                                                      highlightColor: Colors
                                                                          .grey
                                                                          .shade100,
                                                                      child:
                                                                          Container(
                                                                        decoration: const BoxDecoration(
                                                                            color:
                                                                                Colors.white,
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
                                                          "${myDriverScreenController.refinedList[index].firstName ?? ''} ${myDriverScreenController.refinedList[index].lastName ?? ''}",
                                                      size: 11.sp,
                                                      bold: FontWeight.w600,
                                                      color: Colors.black,
                                                    ),
                                                    SizedBox(
                                                      height: 1.h,
                                                    ),
                                                    Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 2.w,
                                                                vertical:
                                                                    0.5.h),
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
                                                              "${myDriverScreenController.refinedList[index].driverDetails?.driverExperience ?? ''} years",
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
                                            myDriverScreenController
                                                        .refinedList[index]
                                                        .driverDetails
                                                        ?.is_approved ==
                                                    0
                                                ? const SizedBox.shrink()
                                                : myDriverScreenController
                                                            .refinedList[index]
                                                            .vehicleInformation ==
                                                        null
                                                    ? GestureDetector(
                                                        onTap: () {
                                                          print("index$index");
                                                          print("apiHit");
                                                          myDriverScreenController
                                                              .isLoading = true;
                                                          assignTruckDialog(
                                                              context,
                                                              myDriverScreenController
                                                                      .refinedList[
                                                                          index]
                                                                      .id ??
                                                                  0);
                                                          // myDriverScreenController.assignDriverApi(index,myDriverScreenController.getDriversResponse.body?[index].id??0);
                                                          myDriverScreenController
                                                              .update();
                                                        },
                                                        child: Container(
                                                            height: 3.h,
                                                            width: 18.w,
                                                            alignment: Alignment
                                                                .center,
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  primaryBlueColor,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          0.4.h),
                                                            ),
                                                            child: TextWidget(
                                                              alignment:
                                                                  TextAlign
                                                                      .center,
                                                              text: "Assign",
                                                              size: 8.sp,
                                                              bold: FontWeight
                                                                  .bold,
                                                              color: whiteColor,
                                                            )))
                                                    : TextWidget(
                                                        alignment:
                                                            TextAlign.center,
                                                        text: myDriverScreenController
                                                                .refinedList[
                                                                    index]
                                                                .vehicleInformation
                                                                ?.truckNo ??
                                                            "",
                                                        size: 10.sp,
                                                        bold: FontWeight.bold,
                                                        color: Colors.black,
                                                      )
                                          ],
                                        ),
                                        myDriverScreenController
                                                    .refinedList[index]
                                                    .driverDetails
                                                    ?.is_approved ==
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
                                                ))
                                            : const SizedBox.shrink()
                                      ],
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (context, i) {
                                return Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                                  width: double.infinity,
                                  height: 0.1.h,
                                  color: hintTextColor.withOpacity(0.4),
                                );
                              },
                            ),
            ),
          );
        });
  }

  void assignTruckDialog(BuildContext context, driverId) {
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
                            "Available Trucks",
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
                    height: 1.h,
                  ),
                  SizedBox(
                    width: double.maxFinite,
                    height: 36.h,
                    child: myDriverScreenController
                                .getUnassignedTrucks.body?.isEmpty ==
                            true
                        ? Column(
                            children: [
                              SizedBox(height: 4.h),
                              Image.asset("assets/images/no_driver_added.png",
                                  height: 20.h, width: double.infinity),
                              SizedBox(height: 2.h),
                              TextWidget(
                                text: "No truck found",
                                size: 12.sp,
                                bold: FontWeight.w400,
                                color: subTextColor,
                                alignment: TextAlign.center,
                              ),
                            ],
                          )
                        : ListView.separated(
                            itemCount: myDriverScreenController
                                    .getUnassignedTrucks.body?.length ??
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
                                        myDriverScreenController
                                                    .getUnassignedTrucks
                                                    .body?[index]
                                                    .truckImages
                                                    ?.first
                                                    .truckImage ==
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
                                                        myDriverScreenController
                                                                .getUnassignedTrucks
                                                                .body?[index]
                                                                .truckImages
                                                                ?.first
                                                                .truckImage ??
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
                                                  // backgroundImage: NetworkImage( myDriverScreenController.getDriversResponse.body?[index].profile??''),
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
                                                  "${myDriverScreenController.getUnassignedTrucks.body?[index].truckNo}",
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
                                                      "${myDriverScreenController.getUnassignedTrucks.body?[index].truckType}",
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
                                          print("index$index");
                                          print("apiHit");
                                          myDriverScreenController
                                              .assignDriverApi(
                                                  index,
                                                  driverId,
                                                  myDriverScreenController
                                                          .getUnassignedTrucks
                                                          .body?[index]
                                                          .id ??
                                                      0);
                                          myDriverScreenController.update();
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
    ).then((value) {
      myDriverScreenController.getDriversApi();
      myDriverScreenController.getUnassignedTrucksApi();
    });
  }
}
