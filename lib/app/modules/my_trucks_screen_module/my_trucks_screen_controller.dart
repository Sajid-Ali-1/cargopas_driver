import 'dart:developer';

import 'package:cargopas_driver_v1/app/api_models/getMyTruck_model/GetMyTruckResponse.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyTrucksScreenController extends GetxController {
  @override
  void onInit() {
    getTrucksApi();
    super.onInit();
  }

  List<Body> refinedList = [];

  //getMyTruckApi
  GetMyTruckResponse getMyTruckResponse = GetMyTruckResponse();

  Future<void> getTrucksApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.myTrucks);
    getMyTruckResponse = GetMyTruckResponse.fromJson(response!.data);
    log("getMyTruckResponse::::${getMyTruckResponse.toJson()}");
    if (getMyTruckResponse.code == 200) {
      refinedList.clear();
      refinedList.addAll(getMyTruckResponse.body ?? []);
      print("SUCCESS");
    }
    update();
  }
}
