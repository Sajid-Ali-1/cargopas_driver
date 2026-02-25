import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/deleteNotification_model/DeleteNotificationRequest.dart';
import '../../api_models/deleteNotification_model/DeleteNotificationResponse.dart';
import '../../api_models/getNotification_model/GetNotificationResponse.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class NotificationScreenController extends GetxController {
  @override
  void onInit() {
    getNotificationsApi();
    super.onInit();
  }

  GetNotificationResponse getNotificationResponse = GetNotificationResponse();

  Future<void> getNotificationsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.getNotifications);
    getNotificationResponse = GetNotificationResponse.fromJson(response!.data);
    print("getMyDetailsResponse.code${getNotificationResponse.code}");
    update();
  }

  bool isLoading = false;
  DeleteNotificationResponse deleteNotificationResponse =
      DeleteNotificationResponse();
  deleteNotificationApi(int delete, String notificationId) async {
    final request = DeleteNotificationRequest(
        deleteAll: delete, notificationId: notificationId);
    log("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.deleteNotifications, request.toJson());
    log("notification response---->>>${jsonEncode(response!.data)}");
    deleteNotificationResponse =
        DeleteNotificationResponse.fromJson(response.data);
    if (deleteNotificationResponse.code == 200) {
      print("response---->>>${deleteNotificationResponse.toJson()}");
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(deleteNotificationResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  clearAllNotificationApi(int delete, String notificationId) async {
    final request = DeleteNotificationRequest(
        deleteAll: delete, notificationId: notificationId);
    log("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.deleteNotifications, request.toJson());
    log("notification response---->>>${jsonEncode(response!.data)}");
    deleteNotificationResponse =
        DeleteNotificationResponse.fromJson(response.data);
    if (deleteNotificationResponse.code == 200) {
      print("response---->>>${deleteNotificationResponse.toJson()}");
      getNotificationResponse.body?.clear();
      update();
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(deleteNotificationResponse.message.toString());
      isLoading = false;
      update();
    }
  }
}
