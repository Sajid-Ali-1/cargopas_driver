import 'dart:async';
import 'dart:developer';

import 'package:cargopas_driver_v1/app/api_models/addTruck_model/AddTruckResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/assignTruckToLoad_model/AssignTruckRequest.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/getCompatibleTruck_model/GetCompatibleTruckResponse.dart';
import '../../api_models/getMyLoads_model/GetMyLoadsResponse.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyUpcomingLoadsController extends GetxController {
  @override
  void onInit() {
    getLoadsApi();
    super.onInit();
  }

  GetMyLoadsResponse getMyLoadsResponse = GetMyLoadsResponse();
  Future getLoadsApi() async {
    var response =
        await DioClient.get().dioGetMethod("${ApiUrl.myLoads}?type=2");
    getMyLoadsResponse = GetMyLoadsResponse.fromJson(response!.data);
    if (getMyLoadsResponse.code == 200) {
      print("getMyLoads::::${getMyLoadsResponse.toJson()}");
    }
    update();
  }

  GetCompatibleTruckResponse getCompatibleTruckResponse =
      GetCompatibleTruckResponse();
  Future<void> getCompatibleTrucksApi(id) async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.getCompatibleTrucks}?load_id=$id");
    getCompatibleTruckResponse =
        GetCompatibleTruckResponse.fromJson(response!.data);
    log("getMyTruckResponse::::${getCompatibleTruckResponse.toJson()}");
    if (getCompatibleTruckResponse.code == 200) {
      assignTruckDialog(Get.context, id);
      print("SUCCESS");
    }
    update();
  }

  bool isLoading = false;
  AddTruckResponse addTruckResponse = AddTruckResponse();
  assignTruckApi(int index, int loadId, int truckId) async {
    try {
      final request = AssignTruckRequest(
        loadId: loadId.toString(),
        truckId: truckId.toString(),
      );
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.assignTruckToLoad, request.toJson());
      print("response---->>>${response.toString()}");
      addTruckResponse = AddTruckResponse.fromJson(response!.data);
      if (addTruckResponse.code == 200) {
        log("response---->>>${addTruckResponse.code}");
        Get.back();
        confirmationDialog(Get.context);
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(addTruckResponse.message.toString());
        isLoading = false;
        update();
      }
    } catch (e) {
      Timer(const Duration(seconds: 1), () {
        isLoading = false;
        update();
      });
      //DioClient.get().toAst(loginResponse.message.toString());
    }
  }

  void assignTruckDialog(context, loadId) {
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
                    child: getCompatibleTruckResponse.body?.isEmpty == true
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
                            itemCount:
                                getCompatibleTruckResponse.body?.length ?? 0,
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
                                        getCompatibleTruckResponse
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
                                                        getCompatibleTruckResponse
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
                                                  // backgroundImage: NetworkImage(getDriversResponse.body?[index].profile??''),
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
                                                  "${getCompatibleTruckResponse.body?[index].truckNo}",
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
                                                      "${getCompatibleTruckResponse.body?[index].truckType}",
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
                                          assignTruckApi(
                                              index,
                                              loadId,
                                              getCompatibleTruckResponse
                                                      .body?[index].id ??
                                                  0);
                                          update();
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
    );
    // )?.then((value) =>getDriversApi());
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
                              "assets/images/bookingConfirm.png"),
                          height: 18.h),
                      SizedBox(
                        height: 4.8.h,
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
    ).then((value) => getLoadsApi());
  }
}
