import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';
import 'invite_friends_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class InviteFriendsPage extends GetView<InviteFriendsController> {
  final InviteFriendsController inviteFriendsController =
      Get.find<InviteFriendsController>();

  InviteFriendsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: inviteFriendsController,
        initState: (_) {
          inviteFriendsController.homeScreenController.refinedListInv.clear();
          inviteFriendsController.homeScreenController.refinedListInv.addAll(
              inviteFriendsController
                      .homeScreenController.inviteFriendsResponse.body ??
                  []);
        },
        builder: (_) {
          return ScreenSafeArea(
            appBar: customAppBar(
              color: Colors.black,
              title: "Invite Friends",
              weight: FontWeight.w600,
              onTap: () {
                Get.back();
              },
              bottom: PreferredSize(
                preferredSize: Size(double.maxFinite, 6.h),
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: TextFormField(
                      cursorColor: Colors.black,
                      onChanged: (value) {
                        if (value.isNotEmpty == true) {
                          inviteFriendsController
                              .homeScreenController.refinedListInv
                              .clear();
                          var matchingElements = inviteFriendsController
                              .homeScreenController.inviteFriendsResponse.body
                              ?.where((element) =>
                                  ("${element.name ?? element.name} ${element.name ?? ""}")
                                      .toString()
                                      .contains(value));
                          inviteFriendsController
                              .homeScreenController.refinedListInv
                              .addAll(matchingElements ?? []);
                        } else {
                          inviteFriendsController
                              .homeScreenController.refinedListInv
                              .clear();
                          inviteFriendsController
                              .homeScreenController.refinedListInv
                              .addAll(inviteFriendsController
                                      .homeScreenController
                                      .inviteFriendsResponse
                                      .body ??
                                  []);
                        }
                        inviteFriendsController.update();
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
            child: inviteFriendsController
                            .homeScreenController.inviteFriendsResponse.body ==
                        null &&
                    inviteFriendsController
                            .homeScreenController.refinedListInv.isEmpty ==
                        true
                ? Center(
                    child: CircularProgressIndicator(
                      color: primaryBlueColor,
                    ),
                  )
                : inviteFriendsController.homeScreenController
                                .inviteFriendsResponse.body !=
                            null &&
                        inviteFriendsController
                                .homeScreenController.refinedListInv.isEmpty ==
                            true
                    ? Center(
                        child: SvgPicture.asset("assets/images/no_chats.svg"))
                    : ListView.separated(
                        itemCount: inviteFriendsController
                            .homeScreenController.refinedListInv.length,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        itemBuilder: (context, index) {
                          print(
                              "length::::${inviteFriendsController.homeScreenController.refinedListInv[index].name ?? ""}");
                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            height: 10.h,
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 3.4.h,
                                      backgroundColor: primaryBlueColor,
                                      child: CircleAvatar(
                                        radius: 3.2.h,
                                        backgroundColor: HexColor("#E4FDFF")
                                            .withOpacity(0.85),
                                        child: Center(
                                            child: SvgPicture.asset(
                                          "assets/images/Vector.svg",
                                          color: primaryBlueColor,
                                        )),
                                      ),
                                    ),
                                    SizedBox(width: 4.w),
                                    TextWidget(
                                      text: inviteFriendsController
                                              .homeScreenController
                                              .refinedListInv[index]
                                              .name ??
                                          "",
                                      size: 11.sp,
                                      bold: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                    onTap: () {
                                      inviteFriendsController.inviteFriends(
                                          inviteFriendsController
                                                  .homeScreenController
                                                  .refinedListInv[index]
                                                  .phoneNo ??
                                              "");
                                      inviteFriendsController.update();
                                    },
                                    child: Container(
                                        height: 3.h,
                                        width: 18.w,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: primaryBlueColor,
                                          borderRadius:
                                              BorderRadius.circular(2.h),
                                        ),
                                        child: TextWidget(
                                          alignment: TextAlign.center,
                                          text: "Invite",
                                          size: 8.sp,
                                          bold: FontWeight.bold,
                                          color: whiteColor,
                                        )))
                              ],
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
          );
        });
  }
}
