import 'dart:developer';

import 'package:cargopas_driver_v1/app/api_models/preferences_model/PreferencesRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/preferences_model/PrefreencesResponse.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/individualProfile_model/IndividualProfileResponse.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class PreferencesScreenController extends GetxController {
  bool locationToggleValue = false;
  bool onlineToggleValue = false;
  bool drivingTimeToggleValue = false;
  bool radiusToggleValue = false;
  bool selectRadius = false;

  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  TextEditingController radiusController = TextEditingController();

  @override
  void onInit() {
    getMyDetailsApi();
    super.onInit();
  }

  ///Time Picker
  TimeOfDay selectedStartTime = TimeOfDay.now();
  TimeOfDay selectedEndTime = TimeOfDay.now();

  Future<void> selectStartTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedStartTime,
    );
    selectedStartTime = picked!;
    startTimeController.text = formatTime(selectedStartTime);
    update();
  }

  Future<void> selectEndTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedEndTime,
    );
    selectedEndTime = picked!;
    endTimeController.text = formatTime(selectedEndTime);
    update();
  }

  String formatTime(TimeOfDay time) {
    // Convert TimeOfDay to a 24-hour format string
    String hour = time.hour.toString().padLeft(2, '0');
    String minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  bool isLoading = false;
  PreferencesResponse preferencesResponse = PreferencesResponse();
  preferencesApi() async {
    final request = PreferencesRequest(
        drivingEndTime: endTimeController.text,
        drivingStartTime: startTimeController.text,
        drivingStatus:
            individualProfileResponse.body?.driving_status == 0 ? "0" : "1",
        is_driving_time:
            individualProfileResponse.body?.is_driving_time == 0 ? "0" : "1");
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.preferences, request.toJson());
    print("response---->>>${response.toString()}");
    preferencesResponse = PreferencesResponse.fromJson(response!.data);
    if (preferencesResponse.code == 200) {
      log("response---->>>${preferencesResponse.code}");
      DioClient.get().toast("");
      print("SUCCESS}");
      Get.back();
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(preferencesResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  IndividualProfileResponse individualProfileResponse =
      IndividualProfileResponse();

  Future<void> getMyDetailsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.userProfile);
    individualProfileResponse =
        IndividualProfileResponse.fromJson(response!.data);
    if (individualProfileResponse.code == 200) {
      individualProfileResponse.body?.is_driving_time == 1
          ? drivingTimeToggleValue = true
          : drivingTimeToggleValue = false;
      individualProfileResponse.body?.is_driving_time != 0
          ? startTimeController.text =
              individualProfileResponse.body?.driving_start_time ?? ""
          : "";
      individualProfileResponse.body?.is_driving_time != 0
          ? endTimeController.text =
              individualProfileResponse.body?.driving_end_time ?? ""
          : "";
    }
    update();
  }
}
