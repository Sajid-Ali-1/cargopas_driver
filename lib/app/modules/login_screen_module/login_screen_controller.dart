import 'dart:io';
import 'package:cargopas_driver_v1/app/api_models/login_model/login_response.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/login_model/login_request.dart';
import '../../helper_widgets/initialHelper.dart';
import '../../routes/app_pages.dart';

class LoginScreenController extends GetxController {
  @override
  void onInit() async {
    await FirebaseMessaging.instance.getAPNSToken().then((value) async {
      print("APNS TOKEN:::${value.toString()}");
      await FirebaseMessaging.instance.getToken().then((token) {
        print("FCM TOKEN::::$token");
        deviceToken = token.toString();
        update();
      });
    });
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);
    super.onInit();
  }

  String deviceToken = "";
  final loginFormKey = GlobalKey<FormState>();
  RxBool isObscure = true.obs;
  bool isLoading = false;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  LoginResponse loginResponse = LoginResponse();

  loginApi() async {
    // try {
    final request = LoginRequest(
        email: emailController.text,
        password: passwordController.text,
        deviceToken: deviceToken,
        device_type: Platform.isAndroid ? "android" : "ios",
        type: "1");
    print("request---->>>${request.toJson()}");
    var response =
        await DioClient.get().dioPostMethod(ApiUrl.logIn, request.toJson());
    print("response---->>>${response.toString()}");
    loginResponse = LoginResponse.fromJson(response!.data);
    if (loginResponse.code == 200) {
      print("response---->>>${loginResponse.code}");
      String token = loginResponse.body?.token ?? "";
      InitialTypeHelper.type = loginResponse.body?.user?.type;
      InitialTypeHelper.userId = loginResponse.body?.user?.id;
      print("type::::${InitialTypeHelper.type}");
      PreferenceManager.get().setAccessToken(token);
      if (loginResponse.body?.user?.otp_verified == 0) {
        Get.toNamed(Routes.SIGN_UP_VERIFICATION,
            arguments: emailController.text);
      } else {
        Get.offAllNamed(Routes.HOME_SCREEN);
      }
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(loginResponse.message.toString());
      isLoading = false;
      update();
    }
  }
  // catch (e) {
  //   Timer(const Duration(seconds: 1), () {
  //     isLoading = false;
  //    update();
  //   });
  //   //DioClient.get().toAst(loginResponse.message.toString());
  // }
}
