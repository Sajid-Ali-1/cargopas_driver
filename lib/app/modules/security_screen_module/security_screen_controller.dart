import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/changePassword_model/ChangePasswordRequest.dart';
import '../../api_models/changePassword_model/ChangePasswordResponse.dart';

class SecurityScreenController extends GetxController {
  ChangePasswordResponse changePasswordResponse = ChangePasswordResponse();
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool isObscure = true;
  bool isOldPassObscure = true;
  bool isConfirmObscure = true;
  final passwordFormKey = GlobalKey<FormState>();
  bool userInteraction = false;
  bool isPassLoading = false;

  changePasswordApi() async {
    final request = ChangePasswordRequest(
        newPassword: passwordController.text,
        oldPassword: oldPasswordController.text);
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.changePassword, request.toJson());
    print("response---->>>${response.toString()}");
    changePasswordResponse = ChangePasswordResponse.fromJson(response!.data);
    if (changePasswordResponse.code == 200) {
      Get.back();
      DioClient.get().toast("Password changed successfully");
      print("SUCCESS}");
      isPassLoading = false;
      update();
    } else {
      DioClient.get().toast(changePasswordResponse.message.toString());
      isPassLoading = false;
      update();
    }
  }
}
