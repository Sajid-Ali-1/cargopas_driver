import 'dart:async';
import 'dart:developer';

import 'package:cargopas_driver_v1/app/api_models/getDrivers_model/GetMyDriversResponse.dart'
    as driver;
import 'package:cargopas_driver_v1/app/api_models/getUnassignedTruck_model/GetUnassignedTrucks.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/assignDriver_model/AssignDriverRequest.dart';
import '../../api_models/assignDriver_model/AssignDriverResponse.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyDriverScreenController extends GetxController {
  @override
  void onInit() {
    // print("TRUCKiD::::${truckId}");
    getDriversApi();
    getUnassignedTrucksApi();
    super.onInit();
  }

  List<driver.Body> refinedList = [];

  //getMyTruckApi
  driver.GetDriversResponse getDriversResponse = driver.GetDriversResponse();

  Future<void> getDriversApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.myDrivers);
    getDriversResponse = driver.GetDriversResponse.fromJson(response!.data);
    log("getMyTruckResponse::::${getDriversResponse.toJson()}");
    if (getDriversResponse.code == 200) {
      refinedList.clear();
      refinedList.addAll(getDriversResponse.body ?? []);
      print("SUCCESS");
    }
    update();
  }

  GetUnassignedTrucks getUnassignedTrucks = GetUnassignedTrucks();
  Future<void> getUnassignedTrucksApi() async {
    var response =
        await DioClient.get().dioGetMethod(ApiUrl.getUnassignedTruck);
    getUnassignedTrucks = GetUnassignedTrucks.fromJson(response!.data);
    log("getMyTruckResponse::::${getUnassignedTrucks.toJson()}");
    if (getUnassignedTrucks.code == 200) {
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
}
