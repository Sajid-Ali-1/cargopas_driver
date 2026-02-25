import 'package:cargopas_driver_v1/app/helper_widgets/hex_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';
import 'notification_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class NotificationScreenPage extends GetView<NotificationScreenController> {
  final NotificationScreenController notificationScreenController =
      Get.find<NotificationScreenController>();

  NotificationScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: notificationScreenController,
        builder: (_) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: ScreenSafeArea(
              appBar: customAppBar(
                  color: Colors.black,
                  weight: FontWeight.w600,
                  title: "Notifications",
                  onTap: () {
                    Get.back();
                  },
                  actions: [
                    notificationScreenController
                                .getNotificationResponse.body?.isEmpty ==
                            true
                        ? const SizedBox()
                        : Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            child: GestureDetector(
                              onTap: () async {
                                await notificationScreenController
                                    .clearAllNotificationApi(1, "");
                                notificationScreenController
                                    .getNotificationResponse.body
                                    ?.clear();
                              },
                              child: Center(
                                  child: TextWidget(
                                text: "Clear all",
                                size: 10.sp,
                                bold: FontWeight.w500,
                                decoration: TextDecoration.underline,
                                color: primaryBlueColor,
                              )),
                            ),
                          )
                  ]),
              child: notificationScreenController
                          .getNotificationResponse.body?.isEmpty ==
                      true
                  ? Center(
                      child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                            "assets/images/notificationPlaceholder.svg"),
                        SizedBox(
                          height: 2.h,
                        ),
                        TextWidget(
                          text: "No Notification found",
                          size: 12.sp,
                          bold: FontWeight.normal,
                          color: HexColor("#000000"),
                        )
                      ],
                    ))
                  : notificationScreenController.getNotificationResponse.body ==
                          null
                      ? Shimmer.fromColors(
                          baseColor: Colors.grey.shade400.withOpacity(0.5),
                          highlightColor: Colors.grey.shade100,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            child: ListView.separated(
                              itemCount: 6,
                              padding: EdgeInsets.symmetric(vertical: 2.h),
                              itemBuilder: (context, index) {
                                return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 2.h,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              CircleAvatar(
                                                radius: 2.6.h,
                                                backgroundColor:
                                                    primaryBlueColor,
                                              ),
                                              SizedBox(
                                                width: 4.w,
                                              ),
                                              Container(
                                                height: 2.h,
                                                color: Colors.white,
                                                width: 60.w,
                                              )
                                            ],
                                          ),
                                          SizedBox(
                                            height: 1.8.h,
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 2.h,
                                      ),
                                    ]);
                              },
                              separatorBuilder: (context, i) {
                                return Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                                  width: double.infinity,
                                  height: 0.1.h,
                                  color: hintTextColor.withOpacity(0.4),
                                );
                              },
                            ),
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: ListView.separated(
                            itemCount: notificationScreenController
                                    .getNotificationResponse.body?.length ??
                                0,
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                            itemBuilder: (context, index) {
                              DateTime apiDateTime = DateTime.parse(
                                      notificationScreenController
                                              .getNotificationResponse
                                              .body?[index]
                                              .createdAt ??
                                          "")
                                  .toLocal();
                              String formattedDateTime =
                                  DateFormat('hh:mm a').format(apiDateTime);
                              return Dismissible(
                                key: Key(notificationScreenController
                                        .getNotificationResponse.body?[index].id
                                        .toString() ??
                                    index.toString()), // Unique key
                                background: Container(
                                  color: Colors
                                      .red, // Background color when dismissed
                                  alignment: AlignmentDirectional.centerEnd,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: const Icon(Icons.delete,
                                      color: Colors.white),
                                ),
                                direction: DismissDirection.endToStart,
                                onDismissed: (direction) async {
                                  String notificationId =
                                      notificationScreenController
                                              .getNotificationResponse
                                              .body?[index]
                                              .id
                                              .toString() ??
                                          "";
                                  int delete = 0;
                                  await notificationScreenController
                                      .deleteNotificationApi(
                                          delete, notificationId);
                                  notificationScreenController
                                      .getNotificationResponse.body
                                      ?.removeAt(index);
                                },
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 1.h),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 3.h,
                                        backgroundColor: primaryBlueColor,
                                        child: CircleAvatar(
                                          radius: 2.8.h,
                                          backgroundColor: HexColor("#E4FDFF"),
                                          child: Center(
                                              child: Padding(
                                            padding: EdgeInsets.all(1.h),
                                            child: SvgPicture.asset(
                                                "assets/images/Notification.svg"),
                                          )),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 4.w,
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                TextWidget(
                                                  text: notificationScreenController
                                                          .getNotificationResponse
                                                          .body?[index]
                                                          .senderName ??
                                                      "",
                                                  size: 12.sp,
                                                  bold: FontWeight.normal,
                                                  color: HexColor("#000000"),
                                                ),
                                                TextWidget(
                                                  text: formattedDateTime,
                                                  size: 9.sp,
                                                  bold: FontWeight.normal,
                                                  color: primaryBlueColor,
                                                ),
                                              ],
                                            ),
                                            TextWidget(
                                              text: notificationScreenController
                                                      .getNotificationResponse
                                                      .body?[index]
                                                      .message ??
                                                  "",
                                              size: 9.sp,
                                              bold: FontWeight.normal,
                                              color: HexColor("#9A9A9A"),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, i) {
                              return Container(
                                margin: EdgeInsets.symmetric(horizontal: 4.w),
                                width: double.infinity,
                                height: 0.1.h,
                                color: hintTextColor.withOpacity(0.4),
                              );
                            },
                          ),
                        ),
            ),
          );
        });
  }
}
