import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';
import '../home_screen_module/home_screen_controller.dart';
import 'chat_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class ChatScreenPage extends GetView<ChatScreenController> {
  final ChatScreenController chatScreenController =
      Get.put<ChatScreenController>(ChatScreenController());

  ChatScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: chatScreenController,
      builder: (logic) {
        final HomeScreenController homeScreenController =
            Get.find<HomeScreenController>();
        return ScreenSafeArea(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            toolbarHeight: 8.h,
            leadingWidth: double.infinity,
            leading: Padding(
              padding: EdgeInsets.only(left: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 1.h,
                  ),
                  TextWidget(
                    text: "Chat",
                    size: 14.sp,
                    bold: FontWeight.w600,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            bottom: PreferredSize(
              preferredSize: Size(double.maxFinite, 4.h),
              child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: TextFormField(
                    cursorColor: Colors.black,
                    onChanged: (value) {
                      if (value.isNotEmpty == true) {
                        homeScreenController.refinedList.clear();
                        var matchingElements = homeScreenController
                            .chatHistoryResponse.body
                            ?.where((element) =>
                                ("${element.receiver?.firstName} ${element.receiver?.lastName}")
                                    .toString()
                                    .contains(value));
                        homeScreenController.refinedList
                            .addAll(matchingElements ?? []);
                      } else {
                        homeScreenController.refinedList.clear();
                        homeScreenController.refinedList.addAll(
                            homeScreenController.chatHistoryResponse.body ??
                                []);
                      }
                      chatScreenController.update();
                    },
                    decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 0.8.h, horizontal: 4.w),
                        enabledBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Colors.transparent),
                            borderRadius: BorderRadius.circular(2.w)),
                        border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Colors.transparent),
                            borderRadius: BorderRadius.circular(2.w)),
                        focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Colors.transparent),
                            borderRadius: BorderRadius.circular(2.w)),
                        filled: true,
                        hintStyle: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.black.withOpacity(0.30),
                            fontWeight: FontWeight.w500),
                        hintText: "Search here",
                        suffixIcon: Padding(
                          padding: EdgeInsets.all(2.h),
                          child: SvgPicture.asset("assets/images/search.svg"),
                        )),
                  )),
            ),
          ),
          child: homeScreenController.chatHistoryResponse.body != null &&
                  homeScreenController.refinedList.isNotEmpty == true
              ? SizedBox(
                  height: double.infinity,
                  child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      shrinkWrap: true,
                      padding: EdgeInsets.only(top: 2.h),
                      itemCount: homeScreenController.refinedList.length,
                      itemBuilder: (context, index) {
                        DateTime apiDateTime = DateTime.parse(
                                homeScreenController.refinedList[index]
                                        .lastMessage?.createdAt ??
                                    "")
                            .toLocal();
                        String formattedDateTime =
                            DateFormat('hh:mm a').format(apiDateTime);
                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(Routes.CHAT_DETAIL_SCREEN, arguments: [
                              homeScreenController.refinedList[index]
                                      .lastMessage?.chatRoom ??
                                  0,
                              homeScreenController
                                  .refinedList[index].receiver?.id,
                              "${homeScreenController.refinedList[index].receiver?.firstName} ${homeScreenController.refinedList[index].receiver?.lastName}",
                              homeScreenController
                                  .refinedList[index].receiver?.profile,
                            ])?.then((value) {
                              homeScreenController.chatHistoryApi();
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 2.h, horizontal: 4.w),
                            width: double.infinity,
                            color: Colors.transparent,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  alignment: Alignment.bottomRight,
                                  children: [
                                    Center(
                                      child: CircleAvatar(
                                        radius: 3.2.h,
                                        backgroundColor:
                                            Colors.grey.withOpacity(0.30),
                                        child: ClipOval(
                                          child: Container(
                                            height: double.infinity,
                                            width: 16.w,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            child: homeScreenController
                                                            .refinedList[index]
                                                            .receiver
                                                            ?.profile ==
                                                        "" ||
                                                    homeScreenController
                                                            .refinedList[index]
                                                            .receiver
                                                            ?.profile ==
                                                        null
                                                ? Center(
                                                    child: SvgPicture.asset(
                                                    "assets/images/drawerProfile.svg",
                                                  ))
                                                : Image.network(
                                                    homeScreenController
                                                            .refinedList[index]
                                                            .receiver
                                                            ?.profile ??
                                                        "",
                                                    fit: BoxFit.cover,
                                                    loadingBuilder: (BuildContext
                                                            context,
                                                        Widget child,
                                                        ImageChunkEvent?
                                                            loadingProgress) {
                                                      if (loadingProgress ==
                                                          null) {
                                                        return child; // If the image is fully loaded, display it
                                                      } else {
                                                        return Shimmer
                                                            .fromColors(
                                                          baseColor: Colors
                                                              .grey.shade400
                                                              .withOpacity(0.5),
                                                          highlightColor: Colors
                                                              .grey.shade100,
                                                          child: Container(
                                                            decoration:
                                                                const BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    shape: BoxShape
                                                                        .circle),
                                                          ),
                                                        );
                                                      }
                                                    },
                                                  ),
                                          ),
                                        ),
                                        // backgroundImage:
                                        // NetworkImage(InitialTypeHelper.type==1?companyProfileResponse.body?.profile??"":"${individualProfileResponse.body?.profile}")
                                      ),
                                    ),
                                    homeScreenController.refinedList[index]
                                                .receiver?.isOnline ==
                                            1
                                        ? CircleAvatar(
                                            radius: 1.h,
                                            backgroundColor: Colors.white,
                                            child: CircleAvatar(
                                              radius: 0.8.h,
                                              backgroundColor:
                                                  HexColor("59C128"),
                                            ),
                                          )
                                        : const SizedBox.shrink(),
                                  ],
                                ),
                                SizedBox(width: 4.w),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TextWidget(
                                            text:
                                                "${homeScreenController.refinedList[index].receiver?.firstName} ${homeScreenController.refinedList[index].receiver?.lastName}",
                                            size: 12.sp,
                                            bold: FontWeight.w400,
                                            color: Colors.black,
                                          ),
                                          SizedBox(height: 1.h),
                                          SizedBox(
                                            width: 50.w,
                                            child: TextWidget(
                                              text: homeScreenController
                                                      .refinedList[index]
                                                      .lastMessage
                                                      ?.message ??
                                                  "nnnnn",
                                              size: 10.sp,
                                              overflow: TextOverflow.ellipsis,
                                              bold: FontWeight.w400,
                                              color: HexColor("4A4A4A"),
                                            ),
                                          )
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          TextWidget(
                                            text: formattedDateTime,
                                            size: 10.sp,
                                            bold: FontWeight.w400,
                                            color: HexColor("4A4A4A"),
                                          ),
                                          homeScreenController
                                                          .refinedList[index]
                                                          .lastMessage
                                                          ?.unreadcount ==
                                                      0 ||
                                                  homeScreenController
                                                          .refinedList[index]
                                                          .lastMessage
                                                          ?.unreadcount ==
                                                      null
                                              ? const SizedBox.shrink()
                                              : SizedBox(height: 1.h),
                                          homeScreenController
                                                          .refinedList[index]
                                                          .lastMessage
                                                          ?.unreadcount ==
                                                      0 ||
                                                  homeScreenController
                                                          .refinedList[index]
                                                          .lastMessage
                                                          ?.unreadcount ==
                                                      null
                                              ? const SizedBox.shrink()
                                              : CircleAvatar(
                                                  radius: 1.4.h,
                                                  backgroundColor:
                                                      primaryBlueColor,
                                                  child: TextWidget(
                                                    alignment: TextAlign.center,
                                                    text: homeScreenController
                                                            .refinedList[index]
                                                            .lastMessage
                                                            ?.unreadcount
                                                            .toString() ??
                                                        "",
                                                    size: 10.sp,
                                                    bold: FontWeight.w400,
                                                    color: Colors.white,
                                                  ),
                                                )
                                        ],
                                      )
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
                          color: HexColor("DEDEDE"),
                        );
                      }),
                )
              : homeScreenController.chatHistoryResponse.body != null &&
                      homeScreenController.refinedList.isEmpty == true
                  ? Center(
                      child: SvgPicture.asset("assets/images/no_chats.svg"))
                  : Center(
                      child:
                          CircularProgressIndicator(color: primaryBlueColor)),
        );
      },
    );
  }
}
