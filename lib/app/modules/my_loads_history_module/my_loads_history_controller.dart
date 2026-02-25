import 'dart:developer';

import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/getBookingStatus_model/getBookingStatusResponse.dart';
import '../../api_models/getMyLoads_model/GetMyLoadsResponse.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyLoadsHistoryController extends GetxController {
  @override
  void onInit() {
    getLoadsApi();
    super.onInit();
  }

  var formattedRatings = 0;
  GetMyLoadsResponse getMyLoadsResponse = GetMyLoadsResponse();
  Future getLoadsApi() async {
    var response =
        await DioClient.get().dioGetMethod("${ApiUrl.myLoads}?type=3");
    getMyLoadsResponse = GetMyLoadsResponse.fromJson(response!.data);
    if (getMyLoadsResponse.code == 200) {
      getMyLoadsResponse.body?.forEach((element) {
        print("status${element.status}");

        getBookingStatusApi(element.status);
      });

      print("getMyLoads::::${getMyLoadsResponse.toJson()}");
    }
    update();
  }

  //bookingStatusApi

  GetBookingStatusResponse getBookingStatusResponse =
      GetBookingStatusResponse();
  Future<void> getBookingStatusApi(bookingId) async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.getBookingStatus}?id=$bookingId");
    print("${ApiUrl.getBookingStatus}?id=$bookingId");
    getBookingStatusResponse =
        GetBookingStatusResponse.fromJson(response!.data);
    log("getBookingStatusResponse::::${getBookingStatusResponse.toJson()}");
    if (getBookingStatusResponse.code == 200) {
      print("SUCCESS");
    }
    update();
  }
}
