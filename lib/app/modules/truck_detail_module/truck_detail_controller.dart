import 'dart:async';
import 'dart:developer';
import 'package:cargopas_driver_v1/app/api_models/getUnassignedDrivers_model/GetUnassignedDriver.dart';
import 'package:cargopas_driver_v1/app/api_models/truckDetail_model/GetTruckDetailResponse.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/assignDriver_model/AssignDriverRequest.dart';
import '../../api_models/assignDriver_model/AssignDriverResponse.dart';
import '../../api_models/removeTruck_model/RemoveTruckResponse.dart';

class TruckDetailController extends GetxController {
  bool isInsaurenceTap = false;
  bool isW9DocmentTap = false;
  bool isNoticeOfAssignmentTap = false;
  bool isMcDotTap = false;
  int activePage = 1;
  PageController? pageController;
  List<String>? images = [];

  CarouselSliderController carouselController = CarouselSliderController();
  int currentIndex = 0;
  var truckId = Get.arguments;

  @override
  void onInit() {
    print("truckId$truckId");
    getTruckDetailApi();
    getUnassignedDriversApi();
    pageController = PageController(viewportFraction: 0.8);
    super.onInit();
  }

  GetTruckDetailsResponse getTruckDetailResponse = GetTruckDetailsResponse();

  Future<void> getTruckDetailApi() async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.truckDetails}?truck_id=$truckId");
    getTruckDetailResponse = GetTruckDetailsResponse.fromJson(response!.data);
    log("getMyTruckResponse::::${getTruckDetailResponse.toJson()}");
    if (getTruckDetailResponse.code == 200) {
      print("SUCCESS");
    }
    update();
  }

  GetUnassignedDrivers getUnassignedDrivers = GetUnassignedDrivers();
  Future<void> getUnassignedDriversApi() async {
    var response =
        await DioClient.get().dioGetMethod(ApiUrl.getUnassignedDriver);
    getUnassignedDrivers = GetUnassignedDrivers.fromJson(response!.data);
    log("getMyTruckResponse::::${getUnassignedDrivers.toJson()}");
    if (getUnassignedDrivers.code == 200) {
      print("SUCCESS");
    }
    update();
  }

  bool isLoading = false;
  AssignDriverResponse assignDriverResponse = AssignDriverResponse();
  assignDriverApi(int index, int driverId, int truckId) async {
    try {
      final request = AssignDriverRequest(
        driverId: driverId.toString(),
        truckId: truckId.toString(),
      );
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.assignDriver, request.toJson());
      print("response---->>>${response.toString()}");
      assignDriverResponse = AssignDriverResponse.fromJson(response!.data);
      if (assignDriverResponse.code == 200) {
        log("response---->>>${assignDriverResponse.code}");
        DioClient.get().toast("Driver assigned successfully");
        Get.back();
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(assignDriverResponse.message.toString());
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

  RemoveTruckResponse removeTruckResponse = RemoveTruckResponse();
  Future removeTruckApi() async {
    var response =
        await DioClient.get().dioGetMethod("${ApiUrl.deleteTruck}?id=$truckId");
    removeTruckResponse = RemoveTruckResponse.fromJson(response!.data);
    if (removeTruckResponse.code == 200) {
      Get.back();
      update();
      print("removeTruckResponse::::${removeTruckResponse.toJson()}");
    }
    update();
  }
}
