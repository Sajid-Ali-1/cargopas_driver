import 'dart:async';
import 'package:get/get.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/otpVerify_model/OtpVerificationRequest.dart';
import '../../api_models/otpVerify_model/OtpVerificationResponse.dart';
import '../../api_models/resendOtp_model/ResendOtpRequest.dart';
import '../../api_models/resendOtp_model/ResendOtpResponse.dart';
import '../../routes/app_pages.dart';

class SignUpVerificationController extends GetxController {
  String otpNumber = "";
  var email = Get.arguments;
  bool isLoading = false;
  OtpVerificationResponse otpVerificationResponse = OtpVerificationResponse();

  otpVerifyApi() async {
    try {
      final request = OtpVerificationRequest(email: email, otp: otpNumber);
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.otpVerification, request.toJson());
      print("response---->>>${response.toString()}");
      otpVerificationResponse =
          OtpVerificationResponse.fromJson(response!.data);
      if (otpVerificationResponse.code == 200) {
        Get.offAllNamed(Routes.HOME_SCREEN);
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(otpVerificationResponse.message.toString());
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

  ResendOtpResponse resendOtpResponse = ResendOtpResponse();

  resendOtpApi() async {
    try {
      final request = ResendOtpRequest(
        email: email,
      );
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.resendOtp, request.toJson());
      print("response---->>>${response.toString()}");
      resendOtpResponse = ResendOtpResponse.fromJson(response!.data);
      if (resendOtpResponse.code == 200) {
        DioClient.get().toast("OTP resend successfully");
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(resendOtpResponse.message.toString());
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
