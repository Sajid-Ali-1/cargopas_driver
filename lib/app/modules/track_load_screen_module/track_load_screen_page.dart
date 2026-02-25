import 'package:cargopas_driver_v1/app/modules/track_load_screen_module/track_load_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'dart:typed_data';
import '../../helper_widgets/initialHelper.dart';
import '../../theme/app_colors.dart';
import 'package:flutter_svg/svg.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/CustomDivider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class TrackLoadScreenPage extends GetView<TrackLoadScreenController> {
  final TrackLoadScreenController trackLoadScreenController =
      Get.find<TrackLoadScreenController>();
  TrackLoadScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: trackLoadScreenController,
        builder: (logic) {
          return ScreenSafeArea(
              resizeToAvoidBottomInset: false,
              appBar: AppBar(
                  elevation: 0.0,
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
                        elevation:
                            0.2.w, // Adjust the elevation value as needed
                        shape: const CircleBorder(),
                        child: CircleAvatar(
                          radius: 2.h,
                          backgroundColor: Colors.white,
                          child:
                              SvgPicture.asset("assets/images/back_icon.svg"),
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
              child: Stack(children: [
                GestureDetector(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                    },
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height / 1.2,
                      width: MediaQuery.of(context).size.width,
                      child: Center(
                        child: GoogleMap(
                          myLocationButtonEnabled: false,
                          myLocationEnabled: false,
                          zoomControlsEnabled: false,
                          onMapCreated: trackLoadScreenController.onMapCreated,
                          initialCameraPosition: CameraPosition(
                            target: InitialTypeHelper.currentPosition ??
                                LatLng(InitialTypeHelper.initialLat ?? 0,
                                    InitialTypeHelper.initialLng ?? 0),
                            zoom: 10.6,
                          ),
                          markers: {
                            Marker(
                              markerId: const MarkerId("pickupLocation"),
                              position: trackLoadScreenController.pickupData ??
                                  LatLng(
                                    double.parse(trackLoadScreenController
                                            .loadDetailResponse
                                            .body
                                            ?.pickupLat ??
                                        "0"),
                                    double.parse(trackLoadScreenController
                                            .loadDetailResponse
                                            .body
                                            ?.pickupLong ??
                                        "0"),
                                  ),
                              icon: trackLoadScreenController.pickupIcon != null
                                  ? BitmapDescriptor.fromBytes(
                                      trackLoadScreenController.pickupIcon!)
                                  : BitmapDescriptor.defaultMarker,
                            ),
                            Marker(
                              markerId: const MarkerId("destinationLocation"),
                              position:
                                  trackLoadScreenController.destinationData ??
                                      LatLng(
                                        double.parse(trackLoadScreenController
                                                .loadDetailResponse
                                                .body
                                                ?.dropLat ??
                                            "0"),
                                        double.parse(trackLoadScreenController
                                                .loadDetailResponse
                                                .body
                                                ?.dropLong ??
                                            "0"),
                                      ),
                              icon: trackLoadScreenController.destinationIcon !=
                                      null
                                  ? BitmapDescriptor.fromBytes(
                                      trackLoadScreenController
                                          .destinationIcon!)
                                  : BitmapDescriptor.defaultMarker,
                            ),
                            if (trackLoadScreenController.driverMarker != null)
                              trackLoadScreenController.driverMarker!,
                          },
                          polylines: {
                            Polyline(
                              polylineId: const PolylineId("route"),
                              points:
                                  trackLoadScreenController.polylineCoordinates,
                              color: primaryBlueColor,
                              visible: true,
                              width: 4,
                              patterns: [
                                PatternItem.dash(20.0),
                                PatternItem.gap(8.0)
                              ],
                            ),
                          },
                        ),
                      ),
                    )),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 4.w,
                      right: 4.w,
                    ),
                    clipBehavior: Clip.hardEdge,
                    height: 26.h,
                    decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 8,
                            blurRadius: 12,
                            offset: const Offset(
                                0, 4), // changes position of shadow
                          ),
                        ],
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(4.h),
                          topRight: Radius.circular(4.h),
                        )),
                    width: double.maxFinite,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 1.6.h),
                        TextWidget(
                          text: "Load No : 5F25645",
                          size: 14.sp,
                          bold: FontWeight.w600,
                          color: Colors.black,
                        ),
                        SizedBox(
                          height: 1.6.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Column(
                                  children: [
                                    CircleAvatar(
                                      radius: 0.8.h,
                                      backgroundColor: HexColor("006763"),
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
                                SizedBox(
                                  width: 26.w,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: TextWidget(
                                      text: trackLoadScreenController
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
                              width: 20.w,
                              child: CustomPaint(
                                painter: DottedLinePainter(isVertical: false),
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
                                SizedBox(
                                  width: 26.w,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: TextWidget(
                                      text: trackLoadScreenController
                                              .loadDetailResponse
                                              .body
                                              ?.dropAddress ??
                                          "",
                                      size: 10.sp,
                                      bold: FontWeight.w400,
                                      color: Colors.black,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                        Row(
                          children: [
                            TextWidget(
                              text: trackLoadScreenController
                                      .loadDetailResponse.body?.pickupTime ??
                                  "",
                              size: 10.sp,
                              bold: FontWeight.w400,
                              color: Colors.black.withOpacity(0.50),
                            ),
                            SizedBox(
                              width: 54.w,
                            ),
                            TextWidget(
                              text: trackLoadScreenController
                                      .loadDetailResponse.body?.drop_time ??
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget(
                              text: "Trip Rate",
                              size: 10.sp,
                              bold: FontWeight.w600,
                              color: primaryBlueColor,
                            ),
                            TextWidget(
                              text:
                                  "₦ ${trackLoadScreenController.loadDetailResponse.body?.price ?? ""}",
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset("assets/images/Location.svg"),
                                SizedBox(
                                  width: 1.w,
                                ),
                                TextWidget(
                                  text:
                                      "${trackLoadScreenController.loadDetailResponse.body?.distance ?? ""} km",
                                  size: 9.sp,
                                  bold: FontWeight.w400,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                SvgPicture.asset("assets/images/Clock.svg"),
                                SizedBox(
                                  width: 1.w,
                                ),
                                TextWidget(
                                  text:
                                      "${trackLoadScreenController.loadDetailResponse.body?.time ?? ""} mins",
                                  size: 9.sp,
                                  bold: FontWeight.w400,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                SvgPicture.asset("assets/images/Calender.svg"),
                                SizedBox(
                                  width: 1.w,
                                ),
                                TextWidget(
                                  text: trackLoadScreenController
                                          .loadDetailResponse
                                          .body
                                          ?.pickupDate ??
                                      "",
                                  size: 9.sp,
                                  bold: FontWeight.w400,
                                  color: Colors.black.withOpacity(0.30),
                                ),
                              ],
                            )
                          ],
                        ),
                        SizedBox(height: 1.h),
                      ],
                    ),
                  ),
                )
              ]));
        });
  }
}
