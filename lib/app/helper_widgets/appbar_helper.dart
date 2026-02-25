import 'package:cargopas_driver_v1/app/helper_widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sizer/sizer.dart';
import '../theme/app_colors.dart';

PreferredSizeWidget customAppBar(
    {String? title,
    Color? color,
    FontWeight? weight,
    List<Widget>? actions,
    PreferredSizeWidget? bottom,
    VoidCallback? onTap}) {
  return AppBar(
      elevation: 0.0,
      toolbarHeight: 10.h,
      bottom: bottom,
      backgroundColor: whiteColor.withOpacity(0.05),
      leadingWidth: 18.w,
      leading: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.only(
            left: 4.w,
            right: 4.w,
          ),
          width: 10.w,
          height: 5.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2.h),
          ),
          child: Material(
            elevation: 0.2.w, // Adjust the elevation value as needed
            shape: const CircleBorder(),
            child: CircleAvatar(
              radius: 2.h,
              backgroundColor: Colors.white,
              child: SvgPicture.asset("assets/images/back_icon.svg"),
            ),
          ),
        ),
      ),
      centerTitle: true,
      actions: actions,
      title: TextWidget(
          text: title ?? "",
          size: 16.sp,
          bold: weight ?? FontWeight.bold,
          color: color,
          alignment: TextAlign.center));
}
