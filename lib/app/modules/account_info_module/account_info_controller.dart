import 'dart:async';
import 'package:cargopas_driver_v1/app/api_models/addBank_model/add_bank_request.dart';
import 'package:cargopas_driver_v1/app/api_models/bankList_model/bank_list_response.dart';
import 'package:cargopas_driver_v1/app/api_models/changePassword_model/ChangePasswordResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/getBankAcc_model/get_bank_acc_response.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';

class AccountInfoController extends GetxController {
  @override
  void onInit() {
    getBankList();
    getBankAccInfo();
    super.onInit();
  }

  TextEditingController businessNameController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  BankListResponse bankListResponse = BankListResponse();
  ChangePasswordResponse changePasswordResponse = ChangePasswordResponse();
  GetBankAccResponse getBankAccResponse = GetBankAccResponse();
  bool isLoading = false;

  Future<void> getBankList() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.bankList);
    bankListResponse = BankListResponse.fromJson(response!.data);
    if (bankListResponse.code == 200) {
      print("SUCCESS--->${bankListResponse.body?.length}");
    }
    update();
  }

  Future<void> getBankAccInfo() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.getBankAcc);
    getBankAccResponse = GetBankAccResponse.fromJson(response!.data);
    if (getBankAccResponse.code == 200) {
      businessNameController.text = getBankAccResponse.body?.businessName ?? "";
      bankNameController.text = getBankAccResponse.body?.bankName ?? "";
      accountNumberController.text =
          getBankAccResponse.body?.accountNumber ?? "";
    }
    update();
  }

  addBankInfo() async {
    isLoading = true;
    update();
    try {
      final request = AddBankRequest(
          accountNumber: accountNumberController.text,
          bankName: bankNameController.text,
          businessName: businessNameController.text);
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.addBankAcc, request.toJson());
      print("response---->>>${response.toString()}");
      changePasswordResponse = ChangePasswordResponse.fromJson(response!.data);
      if (changePasswordResponse.code == 200) {
        DioClient.get().toast(changePasswordResponse.message.toString());
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(changePasswordResponse.message.toString());
        isLoading = false;
        update();
      }
    } catch (e) {
      Timer(const Duration(seconds: 1), () {
        isLoading = false;
        update();
      });
      DioClient.get().toast("Something went wrong. Please try again later.");
    }
  }

  editBankInfo() async {
    isLoading = true;
    update();
    try {
      final request = AddBankRequest(
          accountNumber: accountNumberController.text,
          bankName: bankNameController.text,
          businessName: businessNameController.text);
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.editBankAcc, request.toJson());
      print("response---->>>${response.toString()}");
      changePasswordResponse = ChangePasswordResponse.fromJson(response!.data);
      if (changePasswordResponse.code == 200) {
        DioClient.get().toast(changePasswordResponse.message.toString());
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(changePasswordResponse.message.toString());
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
