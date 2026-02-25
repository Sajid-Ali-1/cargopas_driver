import 'package:cargopas_driver_v1/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:cargopas_driver_v1/app/modules/select_vehicle_type_module/select_vehicle_type_controller.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class SelectVehicleTypePage extends GetView<SelectVehicleTypeController> {
  final SelectVehicleTypeController selectVehicleTypeController =
      Get.find<SelectVehicleTypeController>();

  SelectVehicleTypePage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: selectVehicleTypeController,
      builder: (logic) {
        return FullScreenSafeArea(
          backgroundColor: Colors.white,
          child: Stack(
            children: [
              Container(
                padding: EdgeInsets.only(top: 10.h, left: 5.w),
                height: 60.h,
                width: double.maxFinite,
                decoration: BoxDecoration(
                    color: HexColor("#00BDCD"),
                    image: const DecorationImage(
                        image: AssetImage("assets/gif/Car animate 1.gif"),
                        fit: BoxFit.contain)),
              ),
              Container(
                padding: EdgeInsets.only(top: 4.h, left: 4.w, right: 4.w),
                margin: EdgeInsets.only(top: 46.h),
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(2.h),
                      topRight: Radius.circular(2.h)),
                  color: whiteColor,
                ),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    TextWidget(
                        text: "Select any one to continue sign up process ",
                        size: 12.sp,
                        alignment: TextAlign.center,
                        color: subTextColor,
                        bold: FontWeight.w400),
                    SizedBox(
                      height: 4.h,
                    ),
                    SizedBox(
                      height: 24.h,
                      width: double.infinity,
                      child: ListView.builder(
                          itemCount:
                              selectVehicleTypeController.vehicleData.length,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                selectVehicleTypeController.currentIndex =
                                    index;
                                selectVehicleTypeController.update();
                              },
                              child: Container(
                                margin: EdgeInsets.only(right: 4.w),
                                width: 44.w,
                                decoration: selectVehicleTypeController
                                            .currentIndex ==
                                        index
                                    ? BoxDecoration(
                                        border:
                                            Border.all(color: primaryBlueColor),
                                        color:
                                            primaryBlueColor.withOpacity(0.14),
                                        borderRadius:
                                            BorderRadius.circular(6.w))
                                    : BoxDecoration(
                                        color: HexColor("#F8F8F8"),
                                        borderRadius:
                                            BorderRadius.circular(6.w)),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      selectVehicleTypeController
                                          .vehicleData[index]["image"],
                                      // height: 12.h,
                                    ),
                                    Center(
                                        child: TextWidget(
                                            text: selectVehicleTypeController
                                                    .vehicleData[index]
                                                ["vehicleType"],
                                            size: 14.sp,
                                            alignment: TextAlign.center,
                                            bold: FontWeight.w400,
                                            color: subTextColor))
                                  ],
                                ),
                              ),
                            );
                          }),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    SubmitButtonHelper(
                        text: "Next",
                        onTap: () {
                          if (selectVehicleTypeController.currentIndex == -1) {
                            DioClient.get().toast("Please select any one");
                          } else if (selectVehicleTypeController.currentIndex ==
                              0) {
                            Get.toNamed(Routes.SIGN_UP_FORM);
                          } else {
                            Get.toNamed(Routes.COMPANY_SIGN_UP);
                          }
                          print(
                              "index::::${selectVehicleTypeController.currentIndex}");
                        }),
                    SizedBox(
                      height: 4.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextWidget(
                            text: "Already have any account? ",
                            size: 12.sp,
                            alignment: TextAlign.center,
                            color: subTextColor,
                            bold: FontWeight.w400),
                        GestureDetector(
                          onTap: () {
                            Get.offAllNamed(Routes.LOGIN_SCREEN);
                          },
                          child: TextWidget(
                              text: "Login",
                              size: 12.sp,
                              alignment: TextAlign.center,
                              color: primaryBlueColor,
                              bold: FontWeight.bold),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
