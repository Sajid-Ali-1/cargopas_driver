import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/withdrawPayment_model/WithdrawPaymentRequest.dart';
import '../../api_models/withdrawPayment_model/WithdrawPaymentResponse.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';

class WithdrawScreenController extends GetxController {
  TextEditingController amountController = TextEditingController();
  double totalAmount = 0;
  var cargopasCharges = 0.0;
  var recievedPay;
  bool isLoading = false;
  WithdrawPaymentResponse withdrawPaymentResponse = WithdrawPaymentResponse();

  withdrawPay() async {
    try {
      final request = WithdrawPaymentRequest(amount: recievedPay.toString());
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.withdrawPay, request.toJson());
      print("response---->>>${response.toString()}");
      withdrawPaymentResponse =
          WithdrawPaymentResponse.fromJson(response!.data);
      if (withdrawPaymentResponse.code == 200) {
        log("response---->>>${withdrawPaymentResponse.code}");
        Get.back();
        paymentSuccessDialog(Get.context);
        // getWalletInfo();
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(withdrawPaymentResponse.message.toString());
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

  void paymentSuccessDialog(context) {
    showDialog(
      // barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.8),
      context: context,
      builder: (_) {
        return StatefulBuilder(builder: (builder, setState) {
          return AlertDialog(
              insetPadding: EdgeInsets.zero,

              // contentPadding: EdgeInsets.zero,
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2.h)),
              content: Container(
                padding: EdgeInsets.all(2.h),
                // margin: EdgeInsets.symmetric(horizontal: 6.w),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(2.h)),
                child: SingleChildScrollView(
                    child: Column(
                  children: [
                    SizedBox(
                      height: 1.h,
                    ),
                    SvgPicture.asset(
                      "assets/images/verification.svg",
                      height: 20.h,
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    TextWidget(
                      text: "Congratulations",
                      size: 14.sp,
                      bold: FontWeight.bold,
                      color: primaryBlueColor,
                      alignment: TextAlign.center,
                    ),
                    SizedBox(
                      height: 0.6.h,
                    ),
                    TextWidget(
                      text: "You'll receive your payment shortly",
                      size: 11.sp,
                      bold: FontWeight.w600,
                      color: Colors.black,
                      alignment: TextAlign.center,
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    SubmitButtonHelper(
                        text: "Okay",
                        onTap: () {
                          Get.back();
                        }),
                  ],
                )),
              ));
        });
      },
    );
  }
}
