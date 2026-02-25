import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:cargopas_driver_v1/app/modules/add_truck_module/add_truck_controller.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/validators.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class AddTruckPage extends GetView<AddTruckController> {
  final AddTruckController addTruckController = Get.find<AddTruckController>();

  AddTruckPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: addTruckController,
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
                  title: "Add Truck",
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
                                    addTruckController.showPickerTruck(context);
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
                                    itemCount: addTruckController
                                            .imageFileList?.length ??
                                        0,
                                    scrollDirection: Axis.horizontal,
                                    shrinkWrap: true,
                                    itemBuilder: (context, i) {
                                      return Padding(
                                        padding: EdgeInsets.only(right: 2.w),
                                        child: Stack(
                                          alignment: Alignment.topRight,
                                          children: [
                                            Container(
                                              width: 26.w,
                                              margin: EdgeInsets.only(
                                                  top: 1.h, right: 2.w),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          1.h),
                                                  image: DecorationImage(
                                                      image: FileImage(File(
                                                          addTruckController
                                                                  .imageFileList?[
                                                                      i]
                                                                  .path ??
                                                              "")),
                                                      fit: BoxFit.fill)),
                                            ),
                                            GestureDetector(
                                                onTap: () {
                                                  addTruckController
                                                      .imageFileList
                                                      ?.removeAt(i);
                                                  addTruckController.update();
                                                },
                                                child: SvgPicture.asset(
                                                    "assets/images/cross_icon.svg"))
                                          ],
                                        ),
                                      );
                                    }),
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
                          controller: addTruckController.truckNoController,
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
                              items: addTruckController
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
                                controller: addTruckController.typeController,
                                contentPadding:
                                    EdgeInsets.only(top: 2.h, bottom: 2.h),
                                hintStyle: TextStyle(
                                    color: hintTextColor, fontSize: 10.sp),
                                readonly: true,
                                suffixIcon: addTruckController.isTruckType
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
                                addTruckController.typeController.text =
                                    value ?? "";
                                addTruckController.isTruckType = false;
                                addTruckController.update();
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
                          controller: addTruckController.lengthController,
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
                          textInputType: TextInputType.number,
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(4),
                          ],
                          controller: addTruckController.widthController,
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
                          textInputType: TextInputType.number,
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(4),
                          ],
                          controller: addTruckController.heightController,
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
                          textInputType: TextInputType.number,
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(6),
                          ],
                          controller:
                              addTruckController.weightCapacityController,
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
                          controller: addTruckController.pricePerMileController,
                          textInputType: TextInputType.number,
                          textInputFormatter: [
                            LengthLimitingTextInputFormatter(9),
                          ],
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
                            addTruckController.showPicker(context);
                            addTruckController.update();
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
                                          text: addTruckController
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
                            addTruckController.showInsaurencePicker(context);
                            addTruckController.update();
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
                                          text: addTruckController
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
                            addTruckController
                                .w9DocumentSelectionPicker(context);
                            addTruckController.update();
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
                                          text: addTruckController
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
                            addTruckController.noticeSelectionPicker(context);
                            addTruckController.update();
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
                                          text: addTruckController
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
                        SizedBox(
                          height: 4.h,
                        ),
                        addTruckController.isLoading == false
                            ? SubmitButtonHelper(
                                text: "Add Truck",
                                onTap: () {
                                  FocusScope.of(context).unfocus();
                                  if (addTruckController.imageFileList?.isEmpty ==
                                      true) {
                                    DioClient.get().toast(
                                        "Please upload at least one image");
                                  } else if (addTruckController.imageFileList!.length
                                      .isGreaterThan(10)) {
                                    DioClient.get()
                                        .toast("You can only upload 10 images");
                                  } else if (Validators().validateTruckNo(
                                          addTruckController
                                              .truckNoController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateTruckNo(addTruckController
                                            .truckNoController.text)
                                        .toString());
                                    return;
                                  } else if (Validators().validateType(addTruckController.typeController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateType(addTruckController
                                            .typeController.text)
                                        .toString());
                                    return;
                                  } else if (Validators().validateLength(
                                          addTruckController
                                              .lengthController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateLength(addTruckController
                                            .lengthController.text)
                                        .toString());
                                    return;
                                  } else if (Validators().validateWidth(addTruckController.widthController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateWidth(addTruckController
                                            .widthController.text)
                                        .toString());
                                    return;
                                  } else if (Validators().validateHeight(
                                          addTruckController.heightController.text) !=
                                      null) {
                                    DioClient.get().toast(Validators()
                                        .validateHeight(addTruckController
                                            .heightController.text)
                                        .toString());
                                    return;
                                  } else if (Validators().validateWeight(addTruckController.weightCapacityController.text) != null) {
                                    DioClient.get().toast(Validators()
                                        .validateWeight(addTruckController
                                            .weightCapacityController.text)
                                        .toString());
                                    return;
                                  } else if (Validators().validatePrice(addTruckController.pricePerMileController.text) != null) {
                                    DioClient.get().toast(Validators()
                                        .validatePrice(addTruckController
                                            .pricePerMileController.text)
                                        .toString());
                                    return;
                                  } else if (addTruckController.mcDotImage == null) {
                                    DioClient.get().toast(
                                        "Please upload Vehicle registration document");
                                  } else if (addTruckController.insauranceDocumentImage == null) {
                                    DioClient.get().toast(
                                        "Please GIT insurance Document (Optional) ");
                                  } else if (addTruckController.w9DocumentImage == null) {
                                    DioClient.get()
                                        .toast("Please Proof of Address");
                                  } else if (addTruckController.isImageApiHit == true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else if (addTruckController.isMcImageApiHit == true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else if (addTruckController.isInsauranceImageApiHit == true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else if (addTruckController.isw9ImageApiHit == true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else if (addTruckController.isNoticeImageApiHit == true) {
                                    DioClient.get().toast("Loading...");
                                    return;
                                  } else {
                                    addTruckController.isLoading = true;
                                    addTruckController.addTruckApi();
                                    addTruckController.update();
                                  }
                                })
                            : Center(
                                child: CircularProgressIndicator(
                                color: primaryBlueColor,
                              )),
                        SizedBox(
                          height: 2.h,
                        ),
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
