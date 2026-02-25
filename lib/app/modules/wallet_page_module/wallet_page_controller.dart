import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:cargopas_driver_v1/app/api_models/getWalletInfo_model/GetWalletInfoResponse.dart';
import 'package:cargopas_driver_v1/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/withdrawPayment_model/WithdrawPaymentResponse.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';

class WalletPageController extends GetxController {
  TextEditingController amountController = TextEditingController();
  GetWalletInfoResponse getWalletInfoResponse = GetWalletInfoResponse();
  Rx<bool> isLoading = false.obs;
  WithdrawPaymentResponse withdrawPaymentResponse = WithdrawPaymentResponse();

  @override
  void onInit() {
    getWalletInfo();
    super.onInit();
  }

  Future<void> getWalletInfo() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.walletInfo);
    log("wallet----->%${jsonEncode(response!.data)}");
    getWalletInfoResponse = GetWalletInfoResponse.fromJson(response.data);
    if (getWalletInfoResponse.code == 200) {
      print("getWalletInfoResponse${getWalletInfoResponse.body?.toJson()}");
    }
    update();
  }

  void addPaymentInfo(context) {
    showDialog(
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.8),
      context: context,
      builder: (_) {
        return StatefulBuilder(builder: (builder, setState) {
          return AlertDialog(
              insetPadding: EdgeInsets.zero,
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
                    SizedBox(height: 1.h),
                    Image.asset(
                      "assets/images/no_bank.png",
                      height: 30.h,
                    ),
                    SizedBox(height: 2.h),
                    TextWidget(
                      text: "Add Payment Info",
                      size: 14.sp,
                      bold: FontWeight.bold,
                      color: primaryBlueColor,
                      alignment: TextAlign.center,
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    TextWidget(
                      text:
                          "Firstly add your payment info to make any transaction",
                      size: 11.sp,
                      bold: FontWeight.w600,
                      color: Colors.black,
                      alignment: TextAlign.center,
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    SubmitButtonHelper(
                        text: "Add",
                        onTap: () {
                          Get.back();
                          Get.toNamed(Routes.ACCOUNT_INFO)
                              ?.then((value) => getWalletInfo());
                        })
                  ],
                )),
              ));
        });
      },
    );
  }
}
