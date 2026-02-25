import 'dart:developer';

import 'package:cargopas_driver_v1/app/api_models/getMyTruck_model/GetMyTruckResponse.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/initialHelper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyLoadsScreenController extends GetxController
    with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  @override
  void onInit() {
    getMyTrucksApi();
    tabController = TabController(
      initialIndex: 0,
      length: InitialTypeHelper.type == 4 ? 2 : 3,
      vsync: this,
    );
    super.onInit();
  }

  //getMyTruckApi
  GetMyTruckResponse getMyTruckResponse = GetMyTruckResponse();

  Future<void> getMyTrucksApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.myTrucks);
    getMyTruckResponse = GetMyTruckResponse.fromJson(response!.data);
    log("chechResponse:::::${getMyTruckResponse.toJson()}");
    if (getMyTruckResponse.code == 200) {
      print("SUCCESS");
    }
    update();
  }
}
