import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/validators.dart';
import '../../theme/app_colors.dart';
import 'edit_truck_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class EditTruckPage extends GetView<EditTruckController> {
  final EditTruckController editTruckController =
      Get.find<EditTruckController>();

  EditTruckPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: editTruckController,
        builder: (_) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: ScreenSafeArea(
              backgroundColor: Colors.white,
              appBar: customAppBar(
                  color: Colors.black,
                  weight: FontWeight.w600,
                  title: "Edit Truck",
                  onTap: () {
                    Get.back();
                  }),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 3.w),
                child: ListView(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 14.h,
                          width: double.infinity,
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                    right: 4.w, top: 1.h, left: 2.w),
                                child: GestureDetector(
                                  onTap: () {
                                    editTruckController
                                        .showPickerTruck(context);
                                  },
                                  child: DottedBorder(
                                      options: RectDottedBorderOptions(
                                        dashPattern: const [6, 4],
                                        color: hintTextColor,
                                        strokeWidth: 0.2.w,
                                      ),
                                      child: SizedBox(
                                        width: 26.w,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(
                                                "assets/images/camera_icon.svg"),
                                            SizedBox(height: 1.h),
                                            TextWidget(
                                                text: "Add truck images",
                                                size: 8.sp,
                                                alignment: TextAlign.center,
                                                color: subTextColor,
                                                bold: FontWeight.w400),
                                          ],
                                        ),
                                      )),
                                ),
                              ),
                              SizedBox(
                                width: 58.w,
                                child: ListView.builder(
                                  itemCount:
                                      editTruckController.truckImagesUrl.length,
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  itemBuilder: (context, i) {
                                    final truckImage =
                                        editTruckController.truckImagesUrl[i];
                                    return Padding(
                                      padding: EdgeInsets.only(right: 1.4.w),
                                      child: Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          Container(
                                            width: 26.w,
                                            height: 16.h,
                                            margin: EdgeInsets.only(
                                                right: 2.w, top: 1.h),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(1.h),
                                              // image: DecorationImage(image: NetworkImage(truckImage?.truckImage ?? ""), fit: BoxFit.fill),
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(1.h),
                                              child: Image.network(
                                                truckImage,
                                                fit: BoxFit.fill,
                                                loadingBuilder:
                                                    (BuildContext context,
                                                        Widget child,
                                                        ImageChunkEvent?
                                                            loadingProgress) {
                                                  if (loadingProgress == null) {
                                                    return child; // If the image is fully loaded, display it
                                                  } else {
                                                    return Shimmer.fromColors(
                                                      baseColor: Colors
                                                          .grey.shade400
                                                          .withOpacity(0.5),
                                                      highlightColor:
                                                          Colors.grey.shade100,
                                                      child: Container(
                                                        decoration:
                                                            const BoxDecoration(
                                                                color: Colors
                                                                    .white,
                                                                shape: BoxShape
                                                                    .rectangle),
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              editTruckController.truckImagesUrl
                                                  .removeAt(i);
                                              editTruckController.update();
                                            },
                                            child: SvgPicture.asset(
                                                "assets/images/cross_icon.svg"),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Truck No.",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(15),
                            FilteringTextInputFormatter.deny(RegExp(
                                r'[^\w\s]')), // Deny special characters and emoji
                          ],
                          controller: editTruckController.truckNumberController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/truck_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: DropdownButton<String>(
                              icon: const SizedBox.shrink(),
                              isExpanded: true,
                              underline: const SizedBox.shrink(),
                              items: editTruckController
                                  .getTruckTypeResponse.body
                                  ?.map((value) {
                                return DropdownMenuItem(
                                  value: value.name,
                                  child: Text(value.name.toString(),
                                      style: TextStyle(
                                          color: HexColor("464651"),
                                          fontSize: 12.sp,
                                          overflow: TextOverflow.ellipsis)),
                                );
                              }).toList(),
                              hint: TextFieldWidget(
                                labelTextFontWeight: FontWeight.w600,
                                hintText: "Select",
                                labelText: "Type",
                                controller: editTruckController.typeController,
                                contentPadding:
                                    EdgeInsets.only(top: 2.h, bottom: 2.h),
                                hintStyle: TextStyle(
                                    color: hintTextColor, fontSize: 10.sp),
                                readonly: true,
                                suffixIcon: editTruckController.isTruckType
                                    ? Padding(
                                        padding: EdgeInsets.only(left: 20.w),
                                        child: Icon(
                                          Icons.keyboard_arrow_up_outlined,
                                          color: Colors.black,
                                          size: 3.h,
                                        ),
                                      )
                                    : Padding(
                                        padding: EdgeInsets.only(left: 20.w),
                                        child: Icon(
                                          Icons.keyboard_arrow_down_outlined,
                                          color: Colors.black,
                                          size: 3.h,
                                        ),
                                      ),
                                style: TextStyle(
                                    color: blackColor, fontSize: 12.sp),
                                prefixIcon: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SvgPicture.asset(
                                        "assets/images/truck_textfield.svg"),
                                    SizedBox(width: 4.w),
                                    Container(
                                      height: 2.8.h,
                                      width: 0.2.w,
                                      color: HexColor("#45648B"),
                                    )
                                  ],
                                ),
                                borderRadius: 2.w,
                                textInputAction: TextInputAction.next,
                              ),
                              itemHeight: 8.h,
                              menuMaxHeight: 30.h,
                              onChanged: (value) {
                                editTruckController.typeController.text =
                                    value ?? "";
                                editTruckController.isTruckType = false;
                                editTruckController.update();
                              }),
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Length(inches)",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(5),
                          ],
                          textInputType: TextInputType.number,
                          controller: editTruckController.lengthController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/dimens_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Width(inches)",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(4),
                          ],
                          textInputType: TextInputType.number,
                          controller: editTruckController.widthController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/dimens_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Height(inches)",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(4),
                          ],
                          textInputType: TextInputType.number,
                          controller: editTruckController.heightController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/dimens_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Weight Capacity(kg)",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(6),
                          ],
                          textInputType: TextInputType.number,
                          controller: editTruckController.weightController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/weight_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        TextFieldWidget(
                          labelTextFontWeight: FontWeight.w600,
                          hintText: "Enter here",
                          labelText: "Price/Km(₦)",
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(9),
                          ],
                          textInputType: TextInputType.number,
                          controller: editTruckController.priceController,
                          contentPadding:
                              EdgeInsets.only(top: 2.h, bottom: 2.h),
                          hintStyle:
                              TextStyle(color: hintTextColor, fontSize: 10.sp),
                          style: TextStyle(color: blackColor, fontSize: 12.sp),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/price_textfield.svg"),
                              SizedBox(width: 4.w),
                              Container(
                                height: 2.8.h,
                                width: 0.2.w,
                                color: HexColor("#45648B"),
                              )
                            ],
                          ),
                          borderRadius: 2.w,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(
                          height: 2.8.h,
                        ),
                        GestureDetector(
                          onTap: () {
                            editTruckController.showPicker(context);
                            editTruckController.update();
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
                                          text: editTruckController
                                                  .selectedImagePath ??
                                              editTruckController
                                                  .getTruckDetailResponse
                                                  .body
                                                  ?.truckMcDot ??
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
                            editTruckController.showInsaurencePicker(context);
                            editTruckController.update();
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
                                          text: editTruckController
                                                  .selectedInsauranceImagePath ??
                                              editTruckController
                                                  .getTruckDetailResponse
                                                  .body
                                                  ?.truckInsurance ??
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
                            editTruckController
                                .w9DocumentSelectionPicker(context);
                            editTruckController.update();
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
                                          text: editTruckController
                                                  .w9DocumentImagePath ??
                                              editTruckController
                                                  .getTruckDetailResponse
                                                  .body
                                                  ?.truckW9Document ??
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
                            editTruckController.noticeSelectionPicker(context);
                            editTruckController.update();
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
                                          text: editTruckController
                                                  .noticeImagePath ??
                                              (editTruckController
                                                          .getTruckDetailResponse
                                                          .body
                                                          ?.truckNoticeOfAssignment ==
                                                      "null"
                                                  ? "Vehicle Inspection Report (Optional)"
                                                  : editTruckController
                                                          .getTruckDetailResponse
                                                          .body
                                                          ?.truckNoticeOfAssignment ??
                                                      "Vehicle Inspection Report (Optional)"),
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
                          height: 4.h,
                        ),
                        editTruckController.isLoading == true
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: primaryBlueColor,
                                ),
                              )
                            : SubmitButtonHelper(
                                text: "Submit",
                                onTap: () {
                                  if (Validators().validateTruckNo(
                                          editTruckController
                                              .truckNumberController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateTruckNo(editTruckController
                                            .truckNumberController.text)
                                        .toString());
                                    return;
                                  }
                                  if (Validators().validateType(
                                          editTruckController
                                              .typeController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateType(editTruckController
                                            .typeController.text)
                                        .toString());
                                    return;
                                  }
                                  if (Validators().validateLength(
                                          editTruckController
                                              .lengthController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateLength(editTruckController
                                            .lengthController.text)
                                        .toString());
                                    return;
                                  }
                                  if (Validators().validateWidth(
                                          editTruckController
                                              .widthController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateWidth(editTruckController
                                            .widthController.text)
                                        .toString());
                                    return;
                                  }
                                  if (Validators().validateHeight(
                                          editTruckController
                                              .heightController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateHeight(editTruckController
                                            .heightController.text)
                                        .toString());
                                    return;
                                  }
                                  if (Validators().validateWeight(
                                          editTruckController
                                              .weightController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateWeight(editTruckController
                                            .weightController.text)
                                        .toString());
                                    return;
                                  }
                                  if (Validators().validatePrice(
                                          editTruckController
                                              .priceController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validatePrice(editTruckController
                                            .priceController.text)
                                        .toString());
                                    return;
                                  } else if (editTruckController
                                          .isImageApiHit ==
                                      true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else if (editTruckController
                                          .isMcImageApiHit ==
                                      true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else if (editTruckController
                                          .isInsauranceImageApiHit ==
                                      true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else if (editTruckController
                                          .isw9ImageApiHit ==
                                      true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else if (editTruckController
                                          .isNoticeImageApiHit ==
                                      true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  }
                                  if (editTruckController
                                          .truckImagesUrl.isEmpty ==
                                      true) {
                                    DioClient.get()
                                        .toast("Please add truck images");
                                    return;
                                  } else {
                                    editTruckController.isLoading = true;
                                    editTruckController.editTruckApi();
                                    editTruckController.update();
                                  }
                                })
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}
