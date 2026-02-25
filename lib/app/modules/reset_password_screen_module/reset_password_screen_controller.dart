import 'dart:async';

import 'package:cargopas_driver_v1/app/api_models/resetPassword_model/ResetPasswordRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/resetPassword_model/ResetPasswordResponse.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../routes/app_pages.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ResetPasswordScreenController extends GetxController {
  RxBool isObscure = true.obs;
  RxBool isConfirmObscure = true.obs;
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  var email = Get.arguments;
  bool isLoading = false;
  ResetPasswordResponse resetPasswordResponse = ResetPasswordResponse();

  resetPasswordApi() async {
    try {
      final request =
          ResetPasswordRequest(email: email, password: passwordController.text);
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.resetPassword, request.toJson());
      print("response---->>>${response.toString()}");
      resetPasswordResponse = ResetPasswordResponse.fromJson(response!.data);
      if (resetPasswordResponse.code == 200) {
        Get.offAllNamed(Routes.LOGIN_SCREEN);
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(resetPasswordResponse.message.toString());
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
