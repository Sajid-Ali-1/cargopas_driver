import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:cargopas_driver_v1/app/api_models/createRoom/create_room_response.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/AcceptRejectLoad_model/AcceptRejectLoadRequest.dart';
import '../../api_models/AcceptRejectLoad_model/AcceptRejectLoadResponse.dart';
import '../../api_models/GetLoadDetail_model/GetLoadDetailResponse.dart';
import '../../api_models/getMyLoads_model/GetMyLoadsResponse.dart';
import '../../api_models/respond_to_counter/respond_to_counter_request.dart' as counter_req;
import '../../api_models/respond_to_counter/respond_to_counter_response.dart' as counter_res;

/// GetX Template Generator - fb.com/htngu.99
///

class RequestedLoadDetailController extends GetxController {
  int loadId = Get.arguments['id'];
  List<FareQuotesDetails> fareQuotesDetails =
      Get.arguments['fare_quotes_details'];
  @override
  void onInit() {
    loadDetailApi();
    print("loadId$loadId");
    super.onInit();
  }

  final RxBool isRespondingToCounter = false.obs;

  //getMyTruckApi
  LoadDetailResponse loadDetailResponse = LoadDetailResponse();

  counter_res.RespondToCounterResponse respondToCounterResponse =
      counter_res.RespondToCounterResponse();

  Future<void> respondToCounterOffer({
    required counter_req.RespondToCounterOfferAction action,
    String? fareAmount,
  }) async {
    isRespondingToCounter.value = true;
    try {
      final request = counter_req.RespondToCounterRequest(
        action: action.value,
        fareAmount: fareAmount,
      );

      var response = await DioClient.get().dioPostMethod(
        ApiUrl.respondToCounter(
            fareQuotesDetails.last.counterOffersDetails?.last.id ?? 0),
        request.toJson(),
      );

      log("respondToCounterOffer response => ${jsonEncode(response?.data)}");
      respondToCounterResponse =
          counter_res.RespondToCounterResponse.fromJson(response?.data);

      if (respondToCounterResponse.code == 200) {
        DioClient.get().toast(respondToCounterResponse.message ?? "Success");
        await loadDetailApi();
        Get.back();
      } else {
        DioClient.get()
            .toast(respondToCounterResponse.message ?? "Failed to respond.");
      }
      update();
    } catch (e) {
      DioClient.get().toast("Something went wrong.");
      log("respondToCounterOffer error => $e");
    } finally {
      isRespondingToCounter.value = false;
    }
  }

  Future<void> loadDetailApi() async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.getLoadDetails}?load_id=$loadId");
    loadDetailResponse = LoadDetailResponse.fromJson(response!.data);
    log("loadDetailResponse::::${loadDetailResponse.body?.status}");
    if (loadDetailResponse.code == 200) {
      // getBookingStatusApi(loadDetailResponse.body?.status??0);
      print("SUCCESS");
    }
    update();
  }

  CreateRoomResponse createRoomResponse = CreateRoomResponse();

  Future<dynamic> createChatRoom(String userId) async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.createChatRoom}?receiver_id=$userId");
    print("res--->${response.toString()}");
    createRoomResponse = CreateRoomResponse.fromJson(response!.data);
    if (createRoomResponse.code == 200) {
      print("res--->${createRoomResponse.toJson()}");
    }
    update();
    return response;
  }

  //acceptRejectLoad
  bool isLoading = false;

  AcceptRejectLoadResponse acceptRejectLoadResponse =
      AcceptRejectLoadResponse();

  acceptRejectLoadApi(String loadId, String type) async {
    isLoading = true;
    update();
    try {
      final request = AcceptRejectLoadRequest(
        type: type.toString(),
        loadId: loadId,
      );
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.acceptRejectLoad, request.toJson());
      print("response---->>>${response.toString()}");
      acceptRejectLoadResponse =
          AcceptRejectLoadResponse.fromJson(response!.data);
      if (acceptRejectLoadResponse.code == 200) {
        isLoading = false;
        Get.back();

        // DioClient.get().toAst(acceptRejectLoadResponse.message.toString());
        update();
      } else {
        DioClient.get().toast(acceptRejectLoadResponse.message.toString());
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
