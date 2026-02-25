import 'package:cargopas_driver_v1/app/api_models/getCurrentLoads_model/GetCurrentLoadsResponse.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';

class SeeAllCurrentLoadsController extends GetxController {
  @override
  void onInit() {
    getLoadsApi();
    super.onInit();
  }

  GetCurrentLoadsResponse getCurrentLoadsResponse = GetCurrentLoadsResponse();

  Future getLoadsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.currentLoad);
    getCurrentLoadsResponse = GetCurrentLoadsResponse.fromJson(response!.data);
    if (getCurrentLoadsResponse.code == 200) {
      print("getMyLoads::::${getCurrentLoadsResponse.toJson()}");
    }
    update();
  }
}
