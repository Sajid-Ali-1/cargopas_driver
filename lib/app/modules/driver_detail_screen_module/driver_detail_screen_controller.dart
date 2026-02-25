import 'package:cargopas_driver_v1/app/api_models/getDriverDetails_model/GetDriverDetailResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/removeDriver_model/RemoveDriverResponse.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class DriverDetailScreenController extends GetxController {
  var driverId = Get.arguments;
  @override
  void onInit() {
    print("driverId$driverId");
    getDriverDetailApi();
    super.onInit();
  }

  GetDriverDetailResponse getDriverDetailResponse = GetDriverDetailResponse();
  Future getDriverDetailApi() async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.getDriverDetails}?id=$driverId");
    getDriverDetailResponse = GetDriverDetailResponse.fromJson(response!.data);
    if (getDriverDetailResponse.code == 200) {
      print("getDriverDetailResponse::::${getDriverDetailResponse.toJson()}");
    }
    update();
  }

  RemoveDriverResponse removeDriverResponse = RemoveDriverResponse();
  Future removeDriverApi() async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.removeDriver}?id=$driverId");
    removeDriverResponse = RemoveDriverResponse.fromJson(response!.data);
    if (removeDriverResponse.code == 200) {
      Get.back();
      update();
      print("getDriverDetailResponse::::${removeDriverResponse.toJson()}");
    }
    update();
  }
}
