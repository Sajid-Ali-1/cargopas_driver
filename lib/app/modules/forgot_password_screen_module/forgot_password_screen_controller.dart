import 'dart:async';

import 'package:cargopas_driver_v1/app/api_models/forgotPassword_model/ForgotPasswordRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/forgotPassword_model/ForgotPasswordResponse.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../routes/app_pages.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ForgotPasswordScreenController extends GetxController {
  TextEditingController emailController = TextEditingController();

  bool isLoading = false;
  ForgotPasswordResponse forgotPasswordResponse = ForgotPasswordResponse();

  forgotPasswordApi() async {
    try {
      final request =
          ForgotPasswordRequest(email: emailController.text, type: "1");
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.forgotPassword, request.toJson());
      print("response---->>>${response.toString()}");
      forgotPasswordResponse = ForgotPasswordResponse.fromJson(response!.data);
      if (forgotPasswordResponse.code == 200) {
        Get.toNamed(Routes.FORGOT_VERIFICATION,
            arguments: emailController.text);
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(forgotPasswordResponse.message.toString());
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
