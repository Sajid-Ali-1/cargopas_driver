import 'package:cargopas_driver_v1/api_collection/dio_api_method.dart';
import 'package:cargopas_driver_v1/app/modules/wallet_page_module/wallet_page_controller.dart';
import 'package:cargopas_driver_v1/app/routes/app_pages.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class WalletPage extends GetView<WalletPageController> {
  final WalletPageController walletPageController =
      Get.find<WalletPageController>();

  WalletPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: walletPageController,
        builder: (_) {
          return ScreenSafeArea(
            appBar: AppBar(
              backgroundColor: primaryBlueColor,
              elevation: 0,
              toolbarHeight: 4.h,
              leading: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Padding(
                  padding: EdgeInsets.only(left: 4.w, right: 2.w),
                  child: CircleAvatar(
                    radius: 0.8.h,
                    backgroundColor: Colors.white,
                    child: Center(
                        child: Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.black,
                      size: 2.4.h,
                    )),
                  ),
                ),
              ),
              centerTitle: true,
              title: TextWidget(
                text: "Wallet",
                size: 14.sp,
                bold: FontWeight.bold,
                color: Colors.white,
                alignment: TextAlign.center,
              ),
            ),
            child: Stack(
              children: [
                Container(
                    width: double.maxFinite,
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                    height: 34.h,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                            image:
                                AssetImage("assets/images/Current Loads.png"),
                            fit: BoxFit.fill)),
                    child: Column(children: [
                      SizedBox(height: 1.h),
                      TextWidget(
                        text: "Total Balance",
                        size: 12.sp,
                        bold: FontWeight.normal,
                        color: Colors.white,
                        alignment: TextAlign.center,
                      ),
                      SizedBox(
                        height: 0.2.h,
                      ),
                      walletPageController
                                  .getWalletInfoResponse.body?.balance ==
                              null
                          ? TextWidget(
                              text: "₦ ${0.00}",
                              size: 24.sp,
                              bold: FontWeight.bold,
                              color: Colors.white,
                              overflow: TextOverflow.ellipsis,
                              alignment: TextAlign.center,
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                SizedBox(
                                  width: 60.w,
                                  child: TextWidget(
                                    text:
                                        "₦ ${walletPageController.getWalletInfoResponse.body?.balance.toString() ?? ""}",
                                    size: 24.sp,
                                    bold: FontWeight.bold,
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis,
                                    alignment: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                      SizedBox(height: 1.4.h),
                      GestureDetector(
                        onTap: () {
                          if (walletPageController
                                  .getWalletInfoResponse.body?.balance ==
                              null) {
                            DioClient.get().toast("Please wait...");
                            return;
                          }
                          if (walletPageController
                                  .getWalletInfoResponse.body?.balance ==
                              0) {
                            DioClient.get().toast(
                                "You don't have enough balance to withdraw");
                            return;
                          }
                          if (walletPageController
                                  .getWalletInfoResponse.body?.isBankAccount ==
                              0) {
                            walletPageController.addPaymentInfo(context);
                            return;
                          }
                          Get.toNamed(Routes.WITHDRAW_SCREEN)?.then(
                              (value) => walletPageController.getWalletInfo());
                          walletPageController.update();
                        },
                        child: Container(
                          width: 28.w,
                          height: 4.6.h,
                          decoration: BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [
                                    HexColor("#FF8551"),
                                    HexColor("#D64610")
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight),
                              borderRadius: BorderRadius.circular(6.w)),
                          child: Center(
                              child: TextWidget(
                            text: "Withdraw",
                            size: 11.sp,
                            bold: FontWeight.w500,
                            color: Colors.white,
                          )),
                        ),
                      ),
                    ])),
                Container(
                  width: double.maxFinite,
                  margin: EdgeInsets.only(top: 22.h),
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(6.w),
                          topLeft: Radius.circular(6.w))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        text: "Transaction history",
                        size: 12.sp,
                        bold: FontWeight.bold,
                        color: Colors.black,
                        alignment: TextAlign.center,
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Expanded(
                          child: walletPageController.getWalletInfoResponse.body
                                      ?.transactions?.isEmpty ==
                                  true
                              ? Center(
                                  child: Image.asset(
                                      "assets/images/withdrawPayment.png",
                                      height: 40.h))
                              : walletPageController.getWalletInfoResponse.body
                                          ?.transactions ==
                                      null
                                  ? Shimmer.fromColors(
                                      baseColor:
                                          Colors.grey.shade400.withOpacity(0.5),
                                      highlightColor: Colors.grey.shade100,
                                      child: ListView.builder(
                                        itemCount: 10,
                                        padding:
                                            EdgeInsets.symmetric(vertical: 2.h),
                                        itemBuilder: (context, index) {
                                          return Container(
                                            padding: EdgeInsets.all(1.h),
                                            margin:
                                                EdgeInsets.only(bottom: 1.h),
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: HexColor("BFBFBF")
                                                        .withOpacity(0.20)),
                                                borderRadius:
                                                    BorderRadius.circular(2.h)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    CircleAvatar(
                                                      radius: 3.h,
                                                      backgroundColor:
                                                          Colors.white,
                                                      child: SvgPicture.asset(
                                                          "assets/images/transaction.svg"),
                                                    ),
                                                    SizedBox(width: 4.w),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          height: 2.h,
                                                          width: 60.w,
                                                          color: Colors.white,
                                                        ),
                                                        SizedBox(height: 1.h),
                                                        Container(
                                                          height: 2.h,
                                                          width: 30.w,
                                                          color: Colors.white,
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                  : ListView.builder(
                                      itemCount: walletPageController
                                              .getWalletInfoResponse
                                              .body
                                              ?.transactions
                                              ?.length ??
                                          0,
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        String utcDateString =
                                            walletPageController
                                                    .getWalletInfoResponse
                                                    .body
                                                    ?.transactions?[index]
                                                    .createdAt ??
                                                "";
                                        DateTime utcDateTime =
                                            DateTime.parse(utcDateString);
                                        DateTime localDateTime =
                                            utcDateTime.toLocal();
                                        String formattedLocalDate =
                                            DateFormat("dd MMM yyyy")
                                                .format(localDateTime);
                                        String formattedLocalTime =
                                            DateFormat("hh:mm a")
                                                .format(localDateTime);
                                        return Container(
                                          padding: EdgeInsets.all(1.h),
                                          margin: EdgeInsets.only(bottom: 1.h),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: HexColor("BFBFBF")
                                                      .withOpacity(0.20)),
                                              borderRadius:
                                                  BorderRadius.circular(2.h)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  CircleAvatar(
                                                    radius: 3.h,
                                                    backgroundColor:
                                                        Colors.white,
                                                    child: SvgPicture.asset(
                                                        "assets/images/transaction.svg"),
                                                  ),
                                                  SizedBox(width: 4.w),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      TextWidget(
                                                        text:
                                                            formattedLocalDate,
                                                        size: 12.sp,
                                                        bold: FontWeight.bold,
                                                        color: Colors.black,
                                                        alignment:
                                                            TextAlign.center,
                                                      ),
                                                      TextWidget(
                                                        text:
                                                            formattedLocalTime,
                                                        size: 10.sp,
                                                        bold: FontWeight.normal,
                                                        color:
                                                            HexColor("#A4ABA7"),
                                                        alignment:
                                                            TextAlign.center,
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  walletPageController
                                                              .getWalletInfoResponse
                                                              .body
                                                              ?.transactions?[
                                                                  index]
                                                              .status ==
                                                          1
                                                      ? Container(
                                                          height: 3.h,
                                                          width: 22.w,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                primaryBlueColor
                                                                    .withOpacity(
                                                                        0.1),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        2.h),
                                                          ),
                                                          child: TextWidget(
                                                            alignment: TextAlign
                                                                .center,
                                                            text: "Completed",
                                                            size: 8.sp,
                                                            bold:
                                                                FontWeight.bold,
                                                            color:
                                                                primaryBlueColor,
                                                          ))
                                                      : Container(
                                                          height: 3.h,
                                                          width: 22.w,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                orangeLabelColor
                                                                    .withOpacity(
                                                                        0.1),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        2.h),
                                                          ),
                                                          child: TextWidget(
                                                            alignment: TextAlign
                                                                .center,
                                                            text: "Pending",
                                                            size: 8.sp,
                                                            bold:
                                                                FontWeight.bold,
                                                            color:
                                                                orangeLabelColor,
                                                          )),
                                                  SizedBox(height: 2.h),
                                                  TextWidget(
                                                    text:
                                                        "₦ ${walletPageController.getWalletInfoResponse.body?.transactions?[index].amount ?? ""}",
                                                    size: 14.sp,
                                                    bold: FontWeight.bold,
                                                    color: primaryBlueColor,
                                                    alignment: TextAlign.center,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ))
                    ],
                  ),
                )
              ],
            ),
          );
        });
  }
}
