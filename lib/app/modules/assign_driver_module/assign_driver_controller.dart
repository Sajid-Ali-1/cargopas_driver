import 'dart:async';
import 'dart:developer';

import 'package:cargopas_driver_v1/app/api_models/assignDriver_model/AssignDriverRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/assignDriver_model/AssignDriverResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/getDrivers_model/GetMyDriversResponse.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../routes/app_pages.dart';
import '../my_trucks_screen_module/my_trucks_screen_controller.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class AssignDriverController extends GetxController {
  final MyTrucksScreenController myTrucksScreenController =
      Get.put<MyTrucksScreenController>(MyTrucksScreenController());
  List<Body> refinedList = [];
  var truckId = Get.arguments;
  @override
  void onInit() {
    print("TRUCKiD::::$truckId");
    getDriversApi();
    super.onInit();
  }

  //getMyTruckApi
  GetDriversResponse getDriversResponse = GetDriversResponse();

  Future<void> getDriversApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.myDrivers);
    getDriversResponse = GetDriversResponse.fromJson(response!.data);
    log("getMyTruckResponse::::${getDriversResponse.toJson()}");
    if (getDriversResponse.code == 200) {
      refinedList.clear();
      refinedList.addAll(getDriversResponse.body ?? []);
      print("SUCCESS");
    }
    update();
  }

  bool isLoading = false;
  AssignDriverResponse assignDriverResponse = AssignDriverResponse();
  assignDriverApi(int index, int driverId) async {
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
        Get.offAndToNamed(Routes.DRIVER_ASSIGNED_SCREEN)
            ?.then((value) => myTrucksScreenController.getTrucksApi());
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
