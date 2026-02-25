import 'package:cargopas_driver_v1/app/modules/splash_screen_module/splash_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class SplashScreenPage extends GetView<SplashScreenController> {
  final splashScreenController = Get.find<SplashScreenController>();

  SplashScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: splashScreenController,
      builder: (logic) {
        return FullScreenSafeArea(
            backgroundColor: Colors.white,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                      margin:
                          EdgeInsets.symmetric(vertical: 2.h, horizontal: 8.w),
                      clipBehavior: Clip.hardEdge,
                      padding: EdgeInsets.symmetric(
                          horizontal: 4.w, vertical: 0.2.h),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(6.w)),
                      child: Text("Driver",
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontFamily: "Poppins-Bold",
                              fontSize: 10.sp))),
                ),
                Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(10.h),
                  child:
                      const Image(image: AssetImage("assets/gif/splash.gif")),
                )
              ],
            ));
      },
    );
  }
}
