import 'dart:ui';
import 'package:cargopas_driver_v1/app/helper_widgets/hex_color.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/text_widget.dart';
import 'chat_detail_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class ChatDetailScreenPage extends GetView<ChatDetailScreenController> {
  final ChatDetailScreenController chatDetailScreenController =
      Get.find<ChatDetailScreenController>();

  ChatDetailScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: chatDetailScreenController,
      builder: (logic) {
        return Stack(
          children: [
            ScreenSafeArea(
                backgroundColor: whiteColor,
                appBar: AppBar(
                    elevation: 0.2.w,
                    backgroundColor: Colors.white,
                    toolbarHeight: 10.h,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(4.w),
                          bottomLeft: Radius.circular(4.w)),
                    ),
                    leadingWidth: double.infinity,
                    leading: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 4.w),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Get.back();
                                },
                                child: CircleAvatar(
                                  radius: 2.6.h,
                                  backgroundColor: HexColor("#E6E6E6"),
                                  child: SvgPicture.asset(
                                      "assets/images/back_icon.svg"),
                                ),
                              ),
                              SizedBox(
                                width: 6.w,
                              ),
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
                                      child: chatDetailScreenController
                                                  .otherUserProfilePic ==
                                              ""
                                          ? Center(
                                              child: SvgPicture.asset(
                                                  "assets/images/drawerProfile.svg"))
                                          : Image.network(
                                              chatDetailScreenController
                                                  .otherUserProfilePic,
                                              fit: BoxFit.cover,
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
                                                              color:
                                                                  Colors.white,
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
                              SizedBox(
                                width: 2.w,
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextWidget(
                                    text: chatDetailScreenController
                                        .otherUserName,
                                    size: 11.sp,
                                    bold: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                  /*SizedBox(height: 0.4.h,),
                          TextWidget(
                            text: "Online",
                            size: 10.sp,
                            bold: FontWeight.w500,
                            color:Colors.black.withOpacity(0.30),
                          ),*/
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    )),
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 10.h),
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      height: double.infinity,
                      width: double.infinity,
                      child: ListView.builder(
                          physics: const ClampingScrollPhysics(),
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                          controller:
                              chatDetailScreenController.scrollController,
                          itemCount: chatDetailScreenController
                                  .messageListResponse
                                  .body
                                  ?.updatedChatMessages
                                  ?.length ??
                              0,
                          itemBuilder: (context, i) {
                            DateTime apiDateTime = DateTime.parse(
                                    chatDetailScreenController
                                            .messageListResponse
                                            .body
                                            ?.updatedChatMessages?[i]
                                            .createdAt ??
                                        "")
                                .toLocal();
                            String formattedDateTime =
                                DateFormat('hh:mm a').format(apiDateTime);
                            return chatDetailScreenController
                                            .messageListResponse
                                            .body
                                            ?.updatedChatMessages?[i]
                                            .message
                                            ?.isEmpty ==
                                        true ||
                                    chatDetailScreenController
                                            .messageListResponse
                                            .body
                                            ?.updatedChatMessages?[i]
                                            .message ==
                                        null
                                ? const SizedBox.shrink()
                                : Padding(
                                    padding: EdgeInsets.only(bottom: 3.h),
                                    child: chatDetailScreenController
                                                .messageListResponse
                                                .body
                                                ?.updatedChatMessages?[i]
                                                .senderId !=
                                            chatDetailScreenController
                                                .otherUserId
                                        ? Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              TextWidget(
                                                text: formattedDateTime,
                                                size: 10.sp,
                                                bold: FontWeight.w400,
                                                color: HexColor("4A4A4A"),
                                              ),
                                              SizedBox(
                                                width: 4.w,
                                              ),
                                              chatDetailScreenController
                                                          .messageListResponse
                                                          .body
                                                          ?.updatedChatMessages?[
                                                              i]
                                                          .messageType ==
                                                      1
                                                  ? GestureDetector(
                                                      onTap: () {
                                                        chatDetailScreenController
                                                                .isImageViewed =
                                                            true;
                                                        chatDetailScreenController
                                                                .imageViewUrl =
                                                            chatDetailScreenController
                                                                    .messageListResponse
                                                                    .body
                                                                    ?.updatedChatMessages?[
                                                                        i]
                                                                    .message ??
                                                                "";
                                                        chatDetailScreenController
                                                            .update();
                                                      },
                                                      child: Container(
                                                        width: 54.w,
                                                        height: 20.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    2.h),
                                                            topLeft:
                                                                Radius.circular(
                                                                    2.h),
                                                            topRight:
                                                                Radius.circular(
                                                                    2.h),
                                                          ),
                                                        ),
                                                        clipBehavior:
                                                            Clip.hardEdge,
                                                        child: Image.network(
                                                          chatDetailScreenController
                                                                  .messageListResponse
                                                                  .body
                                                                  ?.updatedChatMessages?[
                                                                      i]
                                                                  .message ??
                                                              "",
                                                          fit: BoxFit.cover,
                                                          loadingBuilder:
                                                              (BuildContext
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
                                                                    .grey
                                                                    .shade400
                                                                    .withOpacity(
                                                                        0.5),
                                                                highlightColor:
                                                                    Colors.grey
                                                                        .shade100,
                                                                child:
                                                                    Container(
                                                                  width: 54.w,
                                                                  height: 20.h,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color:
                                                                        primaryBlueColor,
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .only(
                                                                      bottomLeft:
                                                                          Radius.circular(
                                                                              2.h),
                                                                      topLeft: Radius
                                                                          .circular(
                                                                              2.h),
                                                                      topRight:
                                                                          Radius.circular(
                                                                              2.h),
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            }
                                                          },
                                                        ),
                                                      ),
                                                    )
                                                  : Flexible(
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              primaryBlueColor,
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    2.h),
                                                            topLeft:
                                                                Radius.circular(
                                                                    2.h),
                                                            topRight:
                                                                Radius.circular(
                                                                    2.h),
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  2.h),
                                                          child: Text(
                                                            chatDetailScreenController
                                                                    .messageListResponse
                                                                    .body
                                                                    ?.updatedChatMessages?[
                                                                        i]
                                                                    .message ??
                                                                "",
                                                            style: TextStyle(
                                                                fontSize: 12.sp,
                                                                color: Colors
                                                                    .white),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                            ],
                                          )
                                        : Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Center(
                                                child: CircleAvatar(
                                                  radius: 3.2.h,
                                                  backgroundColor: Colors.grey
                                                      .withOpacity(0.30),
                                                  child: ClipOval(
                                                    child: Container(
                                                      height: double.infinity,
                                                      width: 16.w,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: chatDetailScreenController
                                                                  .otherUserProfilePic ==
                                                              ""
                                                          ? Center(
                                                              child: SvgPicture
                                                                  .asset(
                                                                      "assets/images/drawerProfile.svg"))
                                                          : Image.network(
                                                              chatDetailScreenController
                                                                  .otherUserProfilePic,
                                                              fit: BoxFit.cover,
                                                              loadingBuilder:
                                                                  (BuildContext
                                                                          context,
                                                                      Widget
                                                                          child,
                                                                      ImageChunkEvent?
                                                                          loadingProgress) {
                                                                if (loadingProgress ==
                                                                    null) {
                                                                  return child; // If the image is fully loaded, display it
                                                                } else {
                                                                  return Shimmer
                                                                      .fromColors(
                                                                    baseColor: Colors
                                                                        .grey
                                                                        .shade400
                                                                        .withOpacity(
                                                                            0.5),
                                                                    highlightColor:
                                                                        Colors
                                                                            .grey
                                                                            .shade100,
                                                                    child:
                                                                        Container(
                                                                      decoration: const BoxDecoration(
                                                                          color: Colors
                                                                              .white,
                                                                          shape:
                                                                              BoxShape.circle),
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
                                              SizedBox(
                                                width: 4.w,
                                              ),
                                              chatDetailScreenController
                                                          .messageListResponse
                                                          .body
                                                          ?.updatedChatMessages?[
                                                              i]
                                                          .messageType ==
                                                      1
                                                  ? GestureDetector(
                                                      onTap: () {
                                                        chatDetailScreenController
                                                                .isImageViewed =
                                                            true;
                                                        chatDetailScreenController
                                                                .imageViewUrl =
                                                            chatDetailScreenController
                                                                    .messageListResponse
                                                                    .body
                                                                    ?.updatedChatMessages?[
                                                                        i]
                                                                    .message ??
                                                                "";
                                                        chatDetailScreenController
                                                            .update();
                                                      },
                                                      child: Container(
                                                        width: 54.w,
                                                        height: 20.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    2.h),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    2.h),
                                                            topRight:
                                                                Radius.circular(
                                                                    2.h),
                                                          ),
                                                        ),
                                                        clipBehavior:
                                                            Clip.hardEdge,
                                                        child: Image.network(
                                                          chatDetailScreenController
                                                                  .messageListResponse
                                                                  .body
                                                                  ?.updatedChatMessages?[
                                                                      i]
                                                                  .message ??
                                                              "",
                                                          fit: BoxFit.cover,
                                                          loadingBuilder:
                                                              (BuildContext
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
                                                                    .grey
                                                                    .shade400
                                                                    .withOpacity(
                                                                        0.5),
                                                                highlightColor:
                                                                    Colors.grey
                                                                        .shade100,
                                                                child:
                                                                    Container(
                                                                  width: 54.w,
                                                                  height: 20.h,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: HexColor(
                                                                        "E2EEF1"),
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .only(
                                                                      bottomLeft:
                                                                          Radius.circular(
                                                                              2.h),
                                                                      bottomRight:
                                                                          Radius.circular(
                                                                              2.h),
                                                                      topRight:
                                                                          Radius.circular(
                                                                              2.h),
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            }
                                                          },
                                                        ),
                                                      ),
                                                    )
                                                  : Flexible(
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: HexColor(
                                                              "E2EEF1"),
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    2.h),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    2.h),
                                                            topRight:
                                                                Radius.circular(
                                                                    2.h),
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  2.h),
                                                          child: Text(
                                                            chatDetailScreenController
                                                                    .messageListResponse
                                                                    .body
                                                                    ?.updatedChatMessages?[
                                                                        i]
                                                                    .message ??
                                                                "",
                                                            style: TextStyle(
                                                                fontSize: 12.sp,
                                                                color: Colors
                                                                    .black),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                              SizedBox(
                                                width: 4.w,
                                              ),
                                              TextWidget(
                                                text: formattedDateTime,
                                                size: 10.sp,
                                                bold: FontWeight.w400,
                                                color: HexColor("4A4A4A"),
                                              ),
                                            ],
                                          ));
                          }),
                    ),
                    Container(
                      padding: EdgeInsets.only(
                          left: 4.w, right: 4.w, bottom: 4.h, top: 2.4.h),
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(
                                0.5), // You can change the shadow color
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(
                                0, 2), // changes position of shadow
                          ),
                        ],
                      ),
                      child: chatDetailScreenController
                                  .messageListResponse.body?.status ==
                              0
                          ? TextWidget(
                              text:
                                  "Cannot chat with this user because they were deleted.",
                              size: 11.sp,
                              bold: FontWeight.w500,
                              alignment: TextAlign.center,
                              color: Colors.black,
                            )
                          : TextFormField(
                              cursorColor: Colors.black,
                              controller: chatDetailScreenController
                                  .chatFieldController,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.only(
                                    top: 1.h, bottom: 1.h, left: 8.w),
                                enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        color: Colors.transparent),
                                    borderRadius: BorderRadius.circular(8.w)),
                                border: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        color: Colors.transparent),
                                    borderRadius: BorderRadius.circular(8.w)),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        color: Colors.transparent),
                                    borderRadius: BorderRadius.circular(8.w)),
                                filled: true,
                                hintStyle: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.black.withOpacity(0.30),
                                    fontWeight: FontWeight.w500),
                                hintText: "Type Message..",
                                suffixIcon: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 1.h),
                                      child: GestureDetector(
                                          onTap: () {
                                            chatDetailScreenController
                                                .showPicker(context);
                                          },
                                          child: SvgPicture.asset(
                                              "assets/images/attachment.svg")),
                                    ),
                                    SizedBox(
                                      width: 4.w,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        if (chatDetailScreenController
                                                .chatFieldController
                                                .text
                                                .isEmpty ==
                                            true) {
                                          DioClient.get().toast(
                                              "Please type your message");
                                          return;
                                        }
                                        chatDetailScreenController
                                            .sendMessageApi(
                                                chatDetailScreenController
                                                    .chatId,
                                                chatDetailScreenController
                                                    .chatFieldController.text,
                                                0);
                                        chatDetailScreenController
                                            .chatFieldController
                                            .clear();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                        chatDetailScreenController.update();
                                      },
                                      child: CircleAvatar(
                                        radius: 2.2.h,
                                        backgroundColor: HexColor("#FF6801"),
                                        child: SvgPicture.asset(
                                            "assets/images/send.svg"),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                    )
                  ],
                )),
            chatDetailScreenController.isLoading == true
                ? BackdropFilter(
                    filter: ImageFilter.blur(sigmaY: 6, sigmaX: 6),
                    child: Container(
                      color: Colors.transparent,
                      width: double.infinity,
                      height: double.infinity,
                    ))
                : const SizedBox.shrink(),
            chatDetailScreenController.isLoading == true
                ? Center(
                    child: CircularProgressIndicator(color: primaryBlueColor))
                : const SizedBox.shrink(),
            chatDetailScreenController.isImageViewed == true
                ? ScreenSafeArea(
                    child: GestureDetector(
                    onTap: () {
                      chatDetailScreenController.isImageViewed = false;
                      chatDetailScreenController.update();
                    },
                    child: Container(
                      color: Colors.black,
                      height: double.maxFinite,
                      width: double.maxFinite,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1.h),
                        child: Center(
                          child: Image.network(
                            chatDetailScreenController.imageViewUrl,
                            fit: BoxFit.contain,
                            loadingBuilder: (BuildContext context, Widget child,
                                ImageChunkEvent? loadingProgress) {
                              if (loadingProgress == null) {
                                return child; // If the image is fully loaded, display it
                              } else {
                                // return Shimmer.fromColors(
                                //   baseColor: Colors.grey.shade400.withOpacity(0.5),
                                //   highlightColor: Colors.grey.shade100,
                                //   child: Container(
                                //     decoration: BoxDecoration(
                                //         color: Colors.white,
                                //         shape: BoxShape.rectangle
                                //     ),
                                //
                                //   ),
                                // );
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: primaryBlueColor,
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                  ))
                : const SizedBox.shrink()
          ],
        );
      },
    );
  }
}
