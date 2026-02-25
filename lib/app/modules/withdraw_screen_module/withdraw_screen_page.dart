import 'package:cargopas_driver_v1/app/modules/withdraw_screen_module/withdraw_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class WithdrawScreenPage extends GetView<WithdrawScreenController> {
  final WithdrawScreenController withdrawScreenController =
      Get.find<WithdrawScreenController>();

  WithdrawScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: withdrawScreenController,
        builder: (_) {
          return ScreenSafeArea(
              backgroundColor: Colors.white,
              appBar: customAppBar(
                  color: Colors.black,
                  title: "Withdraw",
                  weight: FontWeight.w600,
                  onTap: () {
                    Get.back();
                  }),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: ListView(
                  physics: const ClampingScrollPhysics(),
                  children: [
                    SvgPicture.asset(
                      "assets/images/Money_Income.svg",
                      height: 26.h,
                    ),
                    SizedBox(height: 4.h),
                    TextFieldWidget(
                        labelTextFontWeight: FontWeight.w600,
                        hintText: "Enter Amount",
                        labelText: "Amount",
                        controller: withdrawScreenController.amountController,
                        onChanged: (val) {
                          if (val.isEmpty == true) {
                            withdrawScreenController.totalAmount = 0;
                            withdrawScreenController.cargopasCharges = 0;
                            withdrawScreenController.recievedPay = 0;
                            withdrawScreenController.update();
                          } else {
                            withdrawScreenController.totalAmount =
                                double.parse(val);
                            withdrawScreenController.cargopasCharges =
                                withdrawScreenController.totalAmount * 0.20;
                            withdrawScreenController.update();
                            withdrawScreenController.recievedPay =
                                withdrawScreenController.totalAmount -
                                    withdrawScreenController.cargopasCharges;
                          }
                        },
                        textInputFormatter: [
                          LengthLimitingTextInputFormatter(7),
                          // FilteringTextInputFormatter.deny((RegExp(r'[^a-zA-Z\s]')))
                        ],
                        contentPadding:
                            EdgeInsets.only(top: 1.8.h, bottom: 1.8.h),
                        hintStyle:
                            TextStyle(color: hintTextColor, fontSize: 10.sp),
                        style: TextStyle(color: blackColor, fontSize: 12.sp),
                        prefixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset("assets/images/amount.svg"),
                            SizedBox(width: 4.w),
                            Container(
                              height: 2.8.h,
                              width: 0.2.w,
                              color: HexColor("#45648B"),
                            )
                          ],
                        ),
                        borderRadius: 2.w,
                        textInputType: TextInputType.number,
                        textInputAction: TextInputAction.done),
                    SizedBox(height: 4.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          text: "Service Fee",
                          size: 10.sp,
                          bold: FontWeight.bold,
                          color: HexColor("#A4ABA7"),
                          alignment: TextAlign.center,
                        ),
                        TextWidget(
                          text:
                              "- ₦ ${withdrawScreenController.cargopasCharges.toStringAsFixed(2)}",
                          size: 14.sp,
                          bold: FontWeight.bold,
                          overflow: TextOverflow.ellipsis,
                          color: HexColor("#000000"),
                          alignment: TextAlign.center,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 0.4.h,
                    ),
                    Divider(
                      color: HexColor("#EDEFEF"),
                      thickness: 0.1.h,
                    ),
                    SizedBox(
                      height: 0.4.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          text: "Net Amount",
                          size: 10.sp,
                          bold: FontWeight.bold,
                          color: HexColor("#000000"),
                          alignment: TextAlign.center,
                        ),
                        TextWidget(
                          text: withdrawScreenController.recievedPay == null
                              ? "₦ 0.0"
                              : "₦ ${withdrawScreenController.recievedPay.toStringAsFixed(2)}",
                          size: 14.sp,
                          bold: FontWeight.bold,
                          color: Colors.black,
                          alignment: TextAlign.center,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 18.h,
                    ),
                    withdrawScreenController.isLoading == true
                        ? Center(
                            child: CircularProgressIndicator(
                            color: primaryBlueColor,
                          ))
                        : SubmitButtonHelper(
                            text: "Withdraw",
                            onTap: () {
                              if (withdrawScreenController
                                      .amountController.text.isEmpty ==
                                  true) {
                                DioClient.get().toast("Please enter amount");
                                return;
                              }
                              if (int.parse(withdrawScreenController
                                      .amountController.text
                                      .toString()) <
                                  100) {
                                DioClient.get()
                                    .toast("Amount can't be less than 100");
                                return;
                              }
                              withdrawScreenController.isLoading = true;
                              withdrawScreenController.withdrawPay();
                              withdrawScreenController.update();
                            })
                  ],
                ),
              ));
        });
  }
}
