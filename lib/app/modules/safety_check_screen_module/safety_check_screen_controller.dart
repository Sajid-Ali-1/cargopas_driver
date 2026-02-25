import 'dart:developer';

import 'package:cargopas_driver_v1/app/api_models/getSafetyItem_model/GetSafetyItemResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/safetyCheck_model/SafetyCheckRequest.dart'
    as req;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/safetyCheck_model/SafetyCheckResponse.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class SafetyCheckScreenController extends GetxController {
  TextEditingController mileageController = TextEditingController();
  TextEditingController vehicleModelController = TextEditingController();
  TextEditingController inspectDateController = TextEditingController();
  TextEditingController lastDateController = TextEditingController();

  List<int> selectedValues =
      List.filled(0, -1); // Initialize with default values
  List<TextEditingController> actionRequiredController =
      List.generate(0, (index) => TextEditingController());
  @override
  void onInit() {
    getSafetyItemApi();
    super.onInit();
  }

  req.SafetyCheckRequest safetyCheckRequest = req.SafetyCheckRequest();

  @override
  void dispose() {
    // Dispose the text editing controllers when the widget is disposed
    for (var controller in actionRequiredController) {
      controller.dispose();
    }
    super.dispose();
  }

  bool isLoading = false;
  SafetyCheckResponse safetyCheckResponse = SafetyCheckResponse();
  safetyCheckApi() async {
    isLoading = true;
    // Create a list to hold ItemChecklist objects
    List<req.ItemChecklist> itemChecklist = [];

    // Populate the list based on the selected values and actionRequiredController
    for (int index = 0; index < selectedValues.length; index++) {
      req.ItemChecklist item = req.ItemChecklist(
        name: getSafetyItemResponse.body?[index].name ?? "",
        status: selectedValues[index].toString(),
        actionRequired: actionRequiredController[index].text,
      );
      itemChecklist.add(item);
    }

    final request = req.SafetyCheckRequest(
        mileage: mileageController.text,
        vehicleModel: vehicleModelController.text,
        dateInspected: inspectDateController.text,
        lastDateOilChange: lastDateController.text,
        itemChecklist: itemChecklist);
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.safetyCheck, request.toJson());
    print("response---->>>${response.toString()}");
    safetyCheckResponse = SafetyCheckResponse.fromJson(response!.data);
    if (safetyCheckResponse.code == 200) {
      log("response---->>>${safetyCheckResponse.code}");
      Get.back();
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(safetyCheckResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  DateTime selectedDate = DateTime.now();
  DateTime selectedLastDate = DateTime.now();

  Future<void> selectDate(context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        selectableDayPredicate: _selectableDayPredicate,
        initialDate: selectedDate,
        firstDate: DateTime(1947, 8),
        lastDate: DateTime(2101));

    if (picked != null && picked != selectedDate) {
      selectedDate = picked;
      String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);
      //  DateDuration duration = AgeCalculator.age(picked);
      inspectDateController.text = formattedDate.toString();
      update();
    }
  }

  Future<void> selectLastDate(context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        selectableDayPredicate: _selectableDayPredicate,
        initialDate: selectedDate,
        firstDate: DateTime(1947, 8),
        lastDate: DateTime(2101));

    if (picked != null && picked != selectedLastDate) {
      selectedLastDate = picked;
      String formattedDate = DateFormat('yyyy-MM-dd').format(selectedLastDate);
      //  DateDuration duration = AgeCalculator.age(picked);
      lastDateController.text = formattedDate.toString();
      update();
    }
  }

  bool _selectableDayPredicate(DateTime day) {
    return !day.isAfter(DateTime.now().add(const Duration(days: 0)));
  }

  //GetSafetyItemApi
  GetSafetyItemResponse getSafetyItemResponse = GetSafetyItemResponse();

  Future<void> getSafetyItemApi() async {
    var response =
        await DioClient.get().dioGetMethod(ApiUrl.getSafetyChecklist);
    getSafetyItemResponse = GetSafetyItemResponse.fromJson(response!.data);
    log("getMyTruckResponse::::${getSafetyItemResponse.toJson()}");
    if (getSafetyItemResponse.code == 200) {
      selectedValues = List.filled(getSafetyItemResponse.body?.length ?? 0, -1);
      actionRequiredController = List.generate(
          getSafetyItemResponse.body?.length ?? 0,
          (index) => TextEditingController());

      print("Length::::${getSafetyItemResponse.body?.length}");
      print("SUCCESS::::${getSafetyItemResponse.body?.first.name}");
    }
    update();
  }
}
