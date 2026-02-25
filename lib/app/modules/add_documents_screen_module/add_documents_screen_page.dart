import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';
import 'add_documents_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class AddDocumentsScreenPage extends GetView<AddDocumentsScreenController> {
  final AddDocumentsScreenController addDocumentsScreenController =
      Get.find<AddDocumentsScreenController>();

  AddDocumentsScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: addDocumentsScreenController,
        builder: (_) {
          return ScreenSafeArea(
              appBar: customAppBar(
                color: Colors.black,
                title: "Documents",
                weight: FontWeight.w600,
                onTap: () {
                  Get.back();
                },
              ),
              child: Padding(
                padding: EdgeInsets.only(
                    top: 2.h, left: 4.w, right: 4.w, bottom: 6.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            addDocumentsScreenController.showPicker(context);
                            addDocumentsScreenController.update();
                          },
                          child: DottedBorder(
                              options: RectDottedBorderOptions(
                                dashPattern: const [6, 4],
                                color: hintTextColor,
                                strokeWidth: 0.2.w,
                              ),
                              child: SizedBox(
                                height: 7.h,
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    SizedBox(width: 5.w),
                                    SvgPicture.asset(
                                        "assets/images/add_icon.svg"),
                                    SizedBox(width: 4.w),
                                    SizedBox(
                                      width: 70.w,
                                      child: TextWidget(
                                          text: addDocumentsScreenController
                                                  .selectedImagePath ??
                                              "Vehicle Registration",
                                          overflow: TextOverflow.ellipsis,
                                          size: 10.sp,
                                          alignment: TextAlign.start,
                                          color: subTextColor,
                                          bold: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              )),
                        ),
                        TextWidget(
                            text: "Note : Please upload jpg, jpeg",
                            size: 8.sp,
                            alignment: TextAlign.start,
                            style: FontStyle.italic,
                            color: subTextColor,
                            bold: FontWeight.w400),
                        SizedBox(
                          height: 2.8.h,
                        ),
                        GestureDetector(
                          onTap: () {
                            addDocumentsScreenController
                                .showInsaurencePicker(context);
                            addDocumentsScreenController.update();
                          },
                          child: DottedBorder(
                              options: RectDottedBorderOptions(
                                dashPattern: const [6, 4],
                                color: hintTextColor,
                                strokeWidth: 0.2.w,
                              ),
                              child: SizedBox(
                                height: 7.h,
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    SizedBox(width: 5.w),
                                    SvgPicture.asset(
                                        "assets/images/add_icon.svg"),
                                    SizedBox(width: 4.w),
                                    SizedBox(
                                      width: 70.w,
                                      child: TextWidget(
                                          text: addDocumentsScreenController
                                                  .selectedInsauranceImagePath ??
                                              "GIT insurance (Optional)",
                                          size: 10.sp,
                                          overflow: TextOverflow.ellipsis,
                                          alignment: TextAlign.start,
                                          color: subTextColor,
                                          bold: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              )),
                        ),
                        TextWidget(
                            text: "Note : Please upload jpg, jpeg",
                            size: 8.sp,
                            alignment: TextAlign.start,
                            style: FontStyle.italic,
                            color: subTextColor,
                            bold: FontWeight.w400),
                        SizedBox(
                          height: 2.8.h,
                        ),
                        GestureDetector(
                          onTap: () {
                            addDocumentsScreenController
                                .w9DocumentSelectionPicker(context);
                            addDocumentsScreenController.update();
                          },
                          child: DottedBorder(
                              options: RectDottedBorderOptions(
                                dashPattern: const [6, 4],
                                color: hintTextColor,
                                strokeWidth: 0.2.w,
                              ),
                              child: SizedBox(
                                height: 7.h,
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    SizedBox(width: 5.w),
                                    SvgPicture.asset(
                                        "assets/images/add_icon.svg"),
                                    SizedBox(width: 4.w),
                                    SizedBox(
                                      width: 70.w,
                                      child: TextWidget(
                                          text: addDocumentsScreenController
                                                  .w9DocumentImagePath ??
                                              "Proof of Address",
                                          size: 10.sp,
                                          overflow: TextOverflow.ellipsis,
                                          alignment: TextAlign.start,
                                          color: subTextColor,
                                          bold: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              )),
                        ),
                        TextWidget(
                            text: "Note : Please upload jpg, jpeg",
                            size: 8.sp,
                            alignment: TextAlign.start,
                            style: FontStyle.italic,
                            color: subTextColor,
                            bold: FontWeight.w400),
                        SizedBox(
                          height: 2.8.h,
                        ),
                        GestureDetector(
                          onTap: () {
                            addDocumentsScreenController
                                .noticeSelectionPicker(context);
                            addDocumentsScreenController.update();
                          },
                          child: DottedBorder(
                              options: RectDottedBorderOptions(
                                dashPattern: const [6, 4],
                                color: hintTextColor,
                                strokeWidth: 0.2.w,
                              ),
                              child: SizedBox(
                                height: 7.h,
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    SizedBox(width: 5.w),
                                    SvgPicture.asset(
                                        "assets/images/add_icon.svg"),
                                    SizedBox(width: 4.w),
                                    SizedBox(
                                      width: 70.w,
                                      child: TextWidget(
                                          text: addDocumentsScreenController
                                                  .noticeImagePath ??
                                              "Vehicle Inspection Report (Optional)",
                                          size: 10.sp,
                                          overflow: TextOverflow.ellipsis,
                                          alignment: TextAlign.start,
                                          color: subTextColor,
                                          bold: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              )),
                        ),
                        TextWidget(
                            text: "Note : Please upload jpg, jpeg",
                            size: 8.sp,
                            alignment: TextAlign.start,
                            style: FontStyle.italic,
                            color: subTextColor,
                            bold: FontWeight.w400),
                      ],
                    ),
                    addDocumentsScreenController.isLoading == true
                        ? Center(
                            child: CircularProgressIndicator(
                            color: primaryBlueColor,
                          ))
                        : SubmitButtonHelper(
                            text: addDocumentsScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.vehicleInformation
                                        ?.truckMcDot !=
                                    null
                                ? "Save"
                                : "Submit",
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              if (addDocumentsScreenController
                                      .individualProfileResponse
                                      .body
                                      ?.vehicleInformation
                                      ?.truckMcDot
                                      ?.isEmpty !=
                                  null) {
                                if (addDocumentsScreenController
                                        .isMcImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else if (addDocumentsScreenController
                                        .isInsauranceImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else if (addDocumentsScreenController
                                        .isw9ImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else if (addDocumentsScreenController
                                        .isNoticeImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                }
                                addDocumentsScreenController.editTruckApi();
                                addDocumentsScreenController.update();
                              } else {
                                if (addDocumentsScreenController.mcDotImage ==
                                    null) {
                                  DioClient.get().toast(
                                      "Please upload Vehicle registration document");
                                } else if (addDocumentsScreenController
                                        .w9DocumentImage ==
                                    null) {
                                  DioClient.get()
                                      .toast("Please Proof of Address");
                                } else if (addDocumentsScreenController
                                        .isMcImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else if (addDocumentsScreenController
                                        .isInsauranceImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else if (addDocumentsScreenController
                                        .isw9ImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else if (addDocumentsScreenController
                                        .isNoticeImageApiHit ==
                                    true) {
                                  DioClient.get().toast("Loading...");
                                  return;
                                } else {
                                  addDocumentsScreenController
                                      .addDocumentsApi();
                                  addDocumentsScreenController.update();
                                }
                              }
                            })
                  ],
                ),
              ));
        });
  }
}
