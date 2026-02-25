import 'dart:async';

import 'package:cargopas_driver_v1/app/api_models/AcceptRejectLoad_model/AcceptRejectLoadRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/AcceptRejectLoad_model/AcceptRejectLoadResponse.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/getMyLoads_model/GetMyLoadsResponse.dart';

class MyLoadsRequestController extends GetxController {
  @override
  void onInit() {
    loadSocket();
    loadEmit(InitialTypeHelper.userId.toString());
    getLoadsApi();
    super.onInit();
  }

  GetMyLoadsResponse getMyLoadsResponse = GetMyLoadsResponse();
  Socket? socket;

  Future getLoadsApi() async {
    var response =
        await DioClient.get().dioGetMethod("${ApiUrl.myLoads}?type=1");
    getMyLoadsResponse = GetMyLoadsResponse.fromJson(response!.data);
    if (getMyLoadsResponse.code == 200) {
      print("getMyLoads::::${getMyLoadsResponse.toJson()}");
    }
    update();
  }

  void loadSocket() async {
    socket = io("http://45.33.118.219:4371", <String, dynamic>{
      'autoConnect': true,
      'transports': ['websocket'],
    });
    socket?.connect();
    socket?.onConnect((_) {
      print('New Connection established');
      print("New connection status ${socket?.connected}");
      update();
    });
    socket?.onConnectError((err) => print(err));
    socket?.onError((err) => print(err));
  }

  void loadEmit(String id) {
    socket?.on("newRequest$id", (data) async {
      if (data != null) {
        print("returnSendMessageEmit----->>>$data");
        getMyLoadsResponse.body?.add(Body(
            status: data["status"],
            id: data["id"],
            distance: data["distance"],
            dropDate: data["drop_date"],
            dropTime: data["drop_time"],
            dropAddress: data["drop_address"],
            isPaid: data["is_paid"],
            pickupAddress: data["pickup_address"],
            pickupDate: data["pickup_date"],
            pickupTime: data["pickup_time"],
            price: data["price"],
            time: data["time"],
            truckId: data["truck_id"],
            userId: data["user_id"]));
        print("getMyLoadsResponse.body----->>>${getMyLoadsResponse.body}");
        update();
      }
    });
  }

  //acceptRejectLoad
  bool isLoading = false;
  int onAcceptIndex = -1;
  int onDeclineIndex = -1;

  AcceptRejectLoadResponse acceptRejectLoadResponse =
      AcceptRejectLoadResponse();

  acceptRejectLoadApi(int index, String loadId, String type) async {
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
        acceptRejectLoadResponse.body == "0"
            ? onDeclineIndex = -1
            : onDeclineIndex = -1;
        // DioClient.get().toAst(acceptRejectLoadResponse.message.toString());
        update();
      } else {
        DioClient.get().toast(acceptRejectLoadResponse.message.toString());
        isLoading = false;
        acceptRejectLoadResponse.body == "0"
            ? onDeclineIndex = -1
            : onDeclineIndex = -1;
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
