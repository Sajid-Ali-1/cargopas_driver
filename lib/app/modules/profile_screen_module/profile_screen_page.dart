import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:cargopas_driver_v1/app/modules/profile_screen_module/profile_screen_controller.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/no_leading_whitespace.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../helper_widgets/textfield_widget.dart';
import '../../helper_widgets/validators.dart';
import '../../routes/app_pages.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class ProfileScreenPage extends GetView<ProfileScreenController> {
  final ProfileScreenController profileScreenController =
      Get.put<ProfileScreenController>(ProfileScreenController());

  ProfileScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: profileScreenController,
      builder: (logic) {
        return Stack(
          children: [
            ScreenSafeArea(
              backgroundColor: Colors.white,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                backgroundColor: primaryBlueColor,
                elevation: 0,
                bottom: PreferredSize(
                  preferredSize: InitialTypeHelper.type == 4
                      ? Size(double.maxFinite, 12.4.h)
                      : Size(double.maxFinite, 14.4.h),
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: 4.w, right: 4.w, bottom: 3.h, top: 0.4.h),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InitialTypeHelper.type == 4
                            ? const SizedBox.shrink()
                            : GestureDetector(
                                onTap: () {
                                  Get.toNamed(Routes.COMPANY_EDIT_PROFILE)
                                      ?.then((value) => profileScreenController
                                          .getMyDetailsApi());
                                },
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: Container(
                                    width: 26.w,
                                    height: 3.8.h,
                                    decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                            colors: [
                                              HexColor("#FF8551"),
                                              HexColor("#D64610")
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight),
                                        borderRadius:
                                            BorderRadius.circular(6.w)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          "assets/images/edit.svg",
                                          height: 1.8.h,
                                        ),
                                        SizedBox(
                                          width: 0.4.w,
                                        ),
                                        TextWidget(
                                          text: "Edit Profile",
                                          size: 9.sp,
                                          bold: FontWeight.w500,
                                          color: Colors.white,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                        InitialTypeHelper.type == 4
                            ? const SizedBox.shrink()
                            : SizedBox(
                                height: 1.4.h,
                              ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            profileScreenController.image != null
                                ? GestureDetector(
                                    onTap: () {
                                      profileScreenController
                                          .showPicker(context);
                                    },
                                    child: Stack(
                                      children: [
                                        CircleAvatar(
                                          radius: 6.h,
                                          foregroundColor: primaryBlueColor,
                                          backgroundColor: primaryBlueColor,
                                          child: CircleAvatar(
                                            radius: 5.2.h,
                                            foregroundColor: Colors.white,
                                            backgroundColor: Colors.white,
                                            child: CircleAvatar(
                                              radius: 5.0.h,
                                              backgroundColor: Colors.grey,
                                              backgroundImage: Image.file(
                                                profileScreenController.image!,
                                                fit: BoxFit.cover,
                                              ).image,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                            top: 8.8.h,
                                            left: 10.4.w,
                                            child: CircleAvatar(
                                              backgroundColor: Colors.white,
                                              foregroundColor: Colors.white,
                                              radius: 1.6.h,
                                              child: Icon(
                                                Icons.camera_alt,
                                                color: Colors.black,
                                                size: 2.h,
                                              ),
                                            ))
                                      ],
                                    ),
                                  )
                                : InitialTypeHelper.type == 1 &&
                                            profileScreenController
                                                    .companyProfileResponse
                                                    .body
                                                    ?.profile !=
                                                null ||
                                        InitialTypeHelper.type == 4 &&
                                            profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.profile !=
                                                null ||
                                        InitialTypeHelper.type == 2 &&
                                            profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.profile !=
                                                null ||
                                        InitialTypeHelper.type == 4 &&
                                            profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.profile !=
                                                null
                                    ? GestureDetector(
                                        onTap: () {
                                          profileScreenController
                                              .showPicker(context);
                                        },
                                        child: Stack(
                                          children: [
                                            CircleAvatar(
                                              radius: 6.h,
                                              foregroundColor: primaryBlueColor,
                                              backgroundColor: primaryBlueColor,
                                              child: CircleAvatar(
                                                radius: 5.2.h,
                                                foregroundColor: Colors.white,
                                                backgroundColor: Colors.white,
                                                child: CircleAvatar(
                                                  radius: 5.0.h,
                                                  backgroundColor: Colors.grey,
                                                  child: ClipOval(
                                                    child: Container(
                                                      height: double.infinity,
                                                      width: double.infinity,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Image.network(
                                                        InitialTypeHelper
                                                                    .type ==
                                                                1
                                                            ? profileScreenController
                                                                    .companyProfileResponse
                                                                    .body
                                                                    ?.profile ??
                                                                ""
                                                            : profileScreenController
                                                                    .individualProfileResponse
                                                                    .body
                                                                    ?.profile ??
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
                                                                  .grey.shade400
                                                                  .withOpacity(
                                                                      0.5),
                                                              highlightColor:
                                                                  Colors.grey
                                                                      .shade100,
                                                              child: Container(
                                                                decoration: const BoxDecoration(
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
                                                  // backgroundImage: NetworkImage( InitialTypeHelper.type==1?profileScreenController.companyProfileResponse.body?.profile??"":profileScreenController.individualProfileResponse.body?.profile??""),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                                top: 8.8.h,
                                                left: 10.4.w,
                                                child: CircleAvatar(
                                                  backgroundColor: Colors.white,
                                                  foregroundColor: Colors.white,
                                                  radius: 1.6.h,
                                                  child: Icon(
                                                    Icons.camera_alt,
                                                    color: Colors.black,
                                                    size: 2.h,
                                                  ),
                                                ))
                                          ],
                                        ),
                                      )
                                    : GestureDetector(
                                        onTap: () {
                                          profileScreenController
                                              .showPicker(context);
                                        },
                                        child: Stack(
                                          children: [
                                            CircleAvatar(
                                              radius: 6.h,
                                              foregroundColor: primaryBlueColor,
                                              backgroundColor: primaryBlueColor,
                                              child: CircleAvatar(
                                                radius: 5.2.h,
                                                foregroundColor: Colors.white,
                                                backgroundColor: Colors.white,
                                                child: CircleAvatar(
                                                  radius: 5.0.h,
                                                  backgroundColor: Colors.grey,
                                                  child: Center(
                                                      child: SvgPicture.asset(
                                                    "assets/images/profile.svg",
                                                    height: 2.h,
                                                  )),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                                top: 8.8.h,
                                                left: 10.4.w,
                                                child: CircleAvatar(
                                                  backgroundColor: Colors.white,
                                                  foregroundColor: Colors.white,
                                                  radius: 1.6.h,
                                                  child: Icon(
                                                    Icons.camera_alt,
                                                    color: Colors.black,
                                                    size: 2.h,
                                                  ),
                                                ))
                                          ],
                                        ),
                                      ),
                            SizedBox(
                              width: 2.w,
                            ),
                            Container(
                              height: 10.h,
                              width: 0.4.w,
                              color: Colors.white.withOpacity(0.50),
                            ),
                            SizedBox(
                              width: 3.w,
                            ),
                            InitialTypeHelper.type == 1 &&
                                        profileScreenController.companyProfileResponse
                                                .body?.companyName ==
                                            null ||
                                    InitialTypeHelper.type == 2 &&
                                        profileScreenController
                                                .individualProfileResponse
                                                .body
                                                ?.firstName ==
                                            null ||
                                    InitialTypeHelper.type == 4 &&
                                        profileScreenController
                                                .individualProfileResponse
                                                .body
                                                ?.firstName ==
                                            null
                                ? Shimmer.fromColors(
                                    baseColor:
                                        Colors.grey.shade400.withOpacity(0.5),
                                    highlightColor: Colors.grey.shade100,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 1.h,
                                          width: 20.w,
                                          decoration: BoxDecoration(
                                              color: Colors.grey,
                                              borderRadius:
                                                  BorderRadius.circular(4.w)),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        Container(
                                          height: 1.h,
                                          width: 20.w,
                                          decoration: BoxDecoration(
                                              color: Colors.grey,
                                              borderRadius:
                                                  BorderRadius.circular(4.w)),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        Container(
                                          height: 0.6.h,
                                          width: 18.w,
                                          decoration: BoxDecoration(
                                              color: Colors.grey,
                                              borderRadius:
                                                  BorderRadius.circular(4.w)),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        Container(
                                          height: 0.6.h,
                                          width: 18.w,
                                          decoration: BoxDecoration(
                                              color: Colors.grey,
                                              borderRadius:
                                                  BorderRadius.circular(4.w)),
                                        ),
                                      ],
                                    ))
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      TextWidget(
                                        text: InitialTypeHelper.type == 1
                                            ? profileScreenController
                                                    .companyProfileResponse
                                                    .body
                                                    ?.companyName ??
                                                ""
                                            : "${profileScreenController.individualProfileResponse.body?.firstName ?? ""} ${profileScreenController.individualProfileResponse.body?.lastName ?? ""}",
                                        size: 13.sp,
                                        bold: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                      SizedBox(
                                        height: 0.4.h,
                                      ),
                                      TextWidget(
                                        text: InitialTypeHelper.type == 1
                                            ? profileScreenController
                                                    .companyProfileResponse
                                                    .body
                                                    ?.email ??
                                                ""
                                            : profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.email ??
                                                "",
                                        size: 10.sp,
                                        bold: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                      SizedBox(
                                        height: 0.2.h,
                                      ),
                                      TextWidget(
                                        text: InitialTypeHelper.type == 1
                                            ? profileScreenController
                                                    .companyProfileResponse
                                                    .body
                                                    ?.company_register_license ??
                                                ""
                                            : profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.driverDetails
                                                    ?.driverDlNumber ??
                                                "Not added yet",
                                        size: 10.sp,
                                        bold: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                      SizedBox(
                                        height: 0.2.h,
                                      ),
                                      TextWidget(
                                        text: InitialTypeHelper.type == 1
                                            ? profileScreenController
                                                    .companyProfileResponse
                                                    .body
                                                    ?.phone ??
                                                ""
                                            : profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.phone ??
                                                "Not added yet",
                                        size: 10.sp,
                                        bold: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ],
                                  )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              child:
                  InitialTypeHelper.type == 2 &&
                              profileScreenController.individualProfileResponse
                                      .body?.firstName ==
                                  null ||
                          InitialTypeHelper.type == 4 &&
                              profileScreenController.individualProfileResponse
                                      .body?.firstName ==
                                  null
                      ? Center(
                          child: CircularProgressIndicator(
                            color: primaryBlueColor,
                          ),
                        )
                      : InitialTypeHelper.type == 1
                          ? Padding(
                              padding: EdgeInsets.only(
                                  left: 4.w, top: 2.h, right: 4.w),
                              child: ListView(
                                shrinkWrap: true,
                                children: [
                                  Card(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(2.w)),
                                    elevation: 0.3.w,
                                    child: ListTile(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(2.w)),
                                      onTap: () {
                                        Get.toNamed(Routes.MY_TRUCKS_SCREEN);
                                      },
                                      tileColor: Colors.white,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 8.w, vertical: 1.h),
                                      leading: SvgPicture.asset(
                                        "assets/images/truck.svg",
                                        height: 2.8.h,
                                      ),
                                      title: Row(
                                        children: [
                                          Container(
                                            height: 6.h,
                                            width: 0.2.w,
                                            color: Colors.black,
                                          ),
                                          SizedBox(
                                            width: 6.w,
                                          ),
                                          TextWidget(
                                            text: "My Trucks",
                                            size: 12.sp,
                                            bold: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Card(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(2.w)),
                                    elevation: 0.3.w,
                                    child: ListTile(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(2.w)),
                                      onTap: () {
                                        Get.toNamed(Routes.MY_DRIVER_SCREEN);
                                      },
                                      tileColor: Colors.white,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 8.w, vertical: 1.h),
                                      leading: SvgPicture.asset(
                                        "assets/images/myDrivers.svg",
                                        height: 3.h,
                                      ),
                                      title: Row(
                                        children: [
                                          Container(
                                            height: 6.h,
                                            width: 0.2.w,
                                            color: Colors.black,
                                          ),
                                          SizedBox(
                                            width: 6.w,
                                          ),
                                          TextWidget(
                                            text: "My Drivers",
                                            size: 12.sp,
                                            bold: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Card(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(2.w)),
                                    elevation: 0.3.w,
                                    child: ListTile(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(2.w)),
                                      onTap: () {
                                        Get.toNamed(Routes.PREFERENCES_SCREEN);
                                      },
                                      tileColor: Colors.white,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 8.w, vertical: 1.h),
                                      leading: SvgPicture.asset(
                                        "assets/images/preferences.svg",
                                        height: 2.8.h,
                                      ),
                                      title: Row(
                                        children: [
                                          Container(
                                            height: 6.h,
                                            width: 0.2.w,
                                            color: Colors.black,
                                          ),
                                          SizedBox(
                                            width: 6.w,
                                          ),
                                          TextWidget(
                                            text: "Preferences",
                                            size: 12.sp,
                                            bold: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Card(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(2.w)),
                                    elevation: 0.3.w,
                                    child: ListTile(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(2.w)),
                                      onTap: () {
                                        Get.toNamed(Routes.INVITE_FRIENDS);
                                      },
                                      tileColor: Colors.white,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 8.w, vertical: 1.h),
                                      leading: SvgPicture.asset(
                                        "assets/images/inviteFriends.svg",
                                        height: 3.h,
                                      ),
                                      title: Row(
                                        children: [
                                          Container(
                                            height: 6.h,
                                            width: 0.2.w,
                                            color: Colors.black,
                                          ),
                                          SizedBox(
                                            width: 6.w,
                                          ),
                                          TextWidget(
                                            text: "Invite Friends",
                                            size: 12.sp,
                                            bold: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Card(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(2.w)),
                                    elevation: 0.3.w,
                                    child: ListTile(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(2.w)),
                                        tileColor: Colors.white,
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 8.w, vertical: 1.h),
                                        leading: SvgPicture.asset(
                                          "assets/images/help.svg",
                                          height: 3.h,
                                        ),
                                        title: Row(
                                          children: [
                                            Container(
                                              height: 6.h,
                                              width: 0.2.w,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              width: 6.w,
                                            ),
                                            TextWidget(
                                              text: "Help",
                                              size: 12.sp,
                                              bold: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ),
                                        onTap: () {
                                          Get.toNamed(
                                              Routes.HELP_CENTER_SCREEN);
                                        }),
                                  ),
                                  SizedBox(
                                    height: 3.h,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      changePasswordBottomSheet(context);
                                    },
                                    child: Center(
                                        child: TextWidget(
                                      text: "Change Password",
                                      size: 12.sp,
                                      bold: FontWeight.w600,
                                      color: primaryBlueColor,
                                      decoration: TextDecoration.underline,
                                    )),
                                  ),
                                  SizedBox(
                                    height: 2.h,
                                  ),
                                  GestureDetector(
                                    onTap: () async {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                              content: const Text(
                                                  "Are you sure you want to delete your account?"),
                                              actions: [
                                                TextButton(
                                                    child: Text(
                                                      "No",
                                                      style: TextStyle(
                                                          fontSize: 14.sp),
                                                    ),
                                                    onPressed: () {
                                                      Get.back();
                                                    }),
                                                TextButton(
                                                    child: Text(
                                                      "Yes",
                                                      style: TextStyle(
                                                          fontSize: 14.sp),
                                                    ),
                                                    onPressed: () async {
                                                      Get.back();
                                                      profileScreenController
                                                          .deleteAccountApi();
                                                    })
                                              ]);
                                        },
                                      );
                                    },
                                    child: Center(
                                        child: TextWidget(
                                      text: "Delete Account",
                                      size: 12.sp,
                                      bold: FontWeight.w600,
                                      color: HexColor("#FF6801"),
                                      decoration: TextDecoration.underline,
                                    )),
                                  ),
                                  SizedBox(
                                    height: 8.h,
                                  ),
                                ],
                              ),
                            )
                          : InitialTypeHelper.type == 4 &&
                                  profileScreenController
                                          .individualProfileResponse
                                          .body
                                          ?.vehicleInformation ==
                                      null
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Center(
                                      child: SvgPicture.asset(
                                          "assets/images/Frame.svg"),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextWidget(
                                      text: "Truck has to be assigned yet",
                                      size: 10.sp,
                                      bold: FontWeight.w500,
                                      color: Colors.black,
                                    )
                                  ],
                                )
                              : InitialTypeHelper.type == 2 ||
                                      InitialTypeHelper.type == 4
                                  ? ListView(
                                      shrinkWrap: true,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                              left: 4.w, right: 4.w, top: 2.h),
                                          child: TextWidget(
                                            text: "VEHICLE INFORMATION",
                                            size: 11.sp,
                                            bold: FontWeight.w600,
                                            color: primaryBlueColor,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.w, vertical: 0.6.h),
                                          margin: EdgeInsets.only(
                                              left: 4.w, right: 4.w),
                                          decoration: BoxDecoration(
                                              color: HexColor("#F9F9F9")),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 42.w,
                                                child: TextWidget(
                                                  bold: FontWeight.w500,
                                                  size: 10.sp,
                                                  color: HexColor("#000000"),
                                                  text: 'Truck No.',
                                                ),
                                              ),
                                              TextWidget(
                                                bold: FontWeight.w500,
                                                size: 10.sp,
                                                color: HexColor("#000000"),
                                                text: profileScreenController
                                                        .individualProfileResponse
                                                        .body
                                                        ?.vehicleInformation
                                                        ?.truckNo ??
                                                    "",
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.w, vertical: 0.6.h),
                                          margin: EdgeInsets.only(
                                              left: 4.w, right: 4.w),
                                          decoration: const BoxDecoration(
                                              color: Colors.white),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 42.w,
                                                child: TextWidget(
                                                  bold: FontWeight.w500,
                                                  size: 10.sp,
                                                  color: HexColor("#000000"),
                                                  text: 'Type',
                                                ),
                                              ),
                                              TextWidget(
                                                bold: FontWeight.w500,
                                                size: 10.sp,
                                                color: HexColor("#000000"),
                                                text: profileScreenController
                                                        .individualProfileResponse
                                                        .body
                                                        ?.vehicleInformation
                                                        ?.truckType ??
                                                    "",
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.w, vertical: 0.6.h),
                                          margin: EdgeInsets.only(
                                              left: 4.w, right: 4.w),
                                          decoration: BoxDecoration(
                                              color: HexColor("#F9F9F9")),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 42.w,
                                                child: TextWidget(
                                                  bold: FontWeight.w500,
                                                  size: 10.sp,
                                                  color: HexColor("#000000"),
                                                  text: 'Length(inches)',
                                                ),
                                              ),
                                              TextWidget(
                                                bold: FontWeight.w500,
                                                size: 10.sp,
                                                color: HexColor("#000000"),
                                                text: profileScreenController
                                                        .individualProfileResponse
                                                        .body
                                                        ?.vehicleInformation
                                                        ?.truckLength ??
                                                    "",
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.w, vertical: 0.6.h),
                                          margin: EdgeInsets.only(
                                              left: 4.w, right: 4.w),
                                          decoration: const BoxDecoration(
                                              color: Colors.white),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 42.w,
                                                child: TextWidget(
                                                  bold: FontWeight.w500,
                                                  size: 10.sp,
                                                  color: HexColor("#000000"),
                                                  text: 'Width(inches)',
                                                ),
                                              ),
                                              TextWidget(
                                                bold: FontWeight.w500,
                                                size: 10.sp,
                                                color: HexColor("#000000"),
                                                text: profileScreenController
                                                        .individualProfileResponse
                                                        .body
                                                        ?.vehicleInformation
                                                        ?.truckWidth ??
                                                    "",
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.w, vertical: 0.6.h),
                                          margin: EdgeInsets.only(
                                              left: 4.w, right: 4.w),
                                          decoration: BoxDecoration(
                                              color: HexColor("#F9F9F9")),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 42.w,
                                                child: TextWidget(
                                                  bold: FontWeight.w500,
                                                  size: 10.sp,
                                                  color: HexColor("#000000"),
                                                  text: 'Height(inches)',
                                                ),
                                              ),
                                              TextWidget(
                                                bold: FontWeight.w500,
                                                size: 10.sp,
                                                color: HexColor("#000000"),
                                                text: profileScreenController
                                                        .individualProfileResponse
                                                        .body
                                                        ?.vehicleInformation
                                                        ?.truckHeight ??
                                                    "",
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.w, vertical: 0.6.h),
                                          margin: EdgeInsets.only(
                                              left: 4.w, right: 4.w),
                                          decoration: const BoxDecoration(
                                              color: Colors.white),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 42.w,
                                                child: TextWidget(
                                                  bold: FontWeight.w500,
                                                  size: 10.sp,
                                                  color: HexColor("#000000"),
                                                  text: 'Weight Capacity(kg)',
                                                ),
                                              ),
                                              TextWidget(
                                                bold: FontWeight.w500,
                                                size: 10.sp,
                                                color: HexColor("#000000"),
                                                text: profileScreenController
                                                        .individualProfileResponse
                                                        .body
                                                        ?.vehicleInformation
                                                        ?.truckCapacity ??
                                                    "",
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.w, vertical: 0.6.h),
                                          margin: EdgeInsets.only(
                                              left: 4.w, right: 4.w),
                                          decoration: BoxDecoration(
                                              color: HexColor("#F9F9F9")),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 42.w,
                                                child: TextWidget(
                                                  bold: FontWeight.w500,
                                                  size: 10.sp,
                                                  color: HexColor("#000000"),
                                                  text: 'Price/Km(₦)',
                                                ),
                                              ),
                                              TextWidget(
                                                bold: FontWeight.w500,
                                                size: 10.sp,
                                                color: HexColor("#000000"),
                                                text: profileScreenController
                                                        .individualProfileResponse
                                                        .body
                                                        ?.vehicleInformation
                                                        ?.pricePerMile
                                                        .toString() ??
                                                    "",
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        Divider(
                                          color: HexColor("#EDEFEF"),
                                          thickness: 0.4.h,
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.vehicleInformation
                                                    ?.truckMcDot ==
                                                null
                                            ? const SizedBox.shrink()
                                            : Padding(
                                                padding: EdgeInsets.only(
                                                    left: 4.w, right: 4.w),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    TextWidget(
                                                      text: "DOCUMENTS",
                                                      size: 11.sp,
                                                      bold: FontWeight.w600,
                                                      color: primaryBlueColor,
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        Get.toNamed(
                                                                Routes
                                                                    .ADD_DOCUMENTS_SCREEN,
                                                                arguments:
                                                                    profileScreenController
                                                                        .individualProfileResponse)
                                                            ?.then((value) {
                                                          profileScreenController
                                                              .getMyDetailsApi();
                                                        });
                                                      },
                                                      child: Align(
                                                        alignment:
                                                            Alignment.topRight,
                                                        child: Container(
                                                          width: 22.w,
                                                          height: 3.8.h,
                                                          decoration: BoxDecoration(
                                                              gradient: LinearGradient(
                                                                  colors: [
                                                                    HexColor(
                                                                        "#FF8551"),
                                                                    HexColor(
                                                                        "#D64610")
                                                                  ],
                                                                  begin: Alignment
                                                                      .topLeft,
                                                                  end: Alignment
                                                                      .bottomRight),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6.w)),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              SvgPicture.asset(
                                                                "assets/images/edit.svg",
                                                                height: 1.8.h,
                                                              ),
                                                              SizedBox(
                                                                width: 0.4.w,
                                                              ),
                                                              TextWidget(
                                                                text: "Edit",
                                                                size: 9.sp,
                                                                bold: FontWeight
                                                                    .w500,
                                                                color: Colors
                                                                    .white,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                        profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.vehicleInformation
                                                    ?.truckMcDot ==
                                                null
                                            ? const SizedBox.shrink()
                                            : SizedBox(
                                                height: 2.h,
                                              ),
                                        profileScreenController
                                                    .individualProfileResponse
                                                    .body
                                                    ?.vehicleInformation
                                                    ?.truckMcDot ==
                                                null
                                            ? const SizedBox.shrink()
                                            : SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 4.w),
                                                  child: SizedBox(
                                                    child: Row(
                                                      children: [
                                                        Card(
                                                          elevation: 0.1.h,
                                                          child: Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        2.w,
                                                                    vertical:
                                                                        1.h),
                                                            decoration: BoxDecoration(
                                                                color: Colors
                                                                    .white,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            2.w)),
                                                            width: 38.w,
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          2.w,
                                                                      vertical:
                                                                          0.2.h),
                                                                  decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(6
                                                                              .w),
                                                                      color: primaryBlueColor
                                                                          .withOpacity(
                                                                              0.10)),
                                                                  child:
                                                                      TextWidget(
                                                                    bold: FontWeight
                                                                        .w500,
                                                                    size: 7.sp,
                                                                    color: HexColor(
                                                                        "#000000"),
                                                                    text:
                                                                        'Vehicle registration',
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  height: 1.h,
                                                                ),
                                                                Center(
                                                                    child: SvgPicture
                                                                        .asset(
                                                                  "assets/images/jpg.svg",
                                                                  height: 9.h,
                                                                )),
                                                                SizedBox(
                                                                  height: 1.h,
                                                                ),
                                                                Center(
                                                                    child:
                                                                        TextWidget(
                                                                  text: profileScreenController
                                                                          .individualProfileResponse
                                                                          .body
                                                                          ?.vehicleInformation
                                                                          ?.truckMcDot
                                                                          ?.split(
                                                                              "uploads/")
                                                                          .last ??
                                                                      "",
                                                                  size: 8.sp,
                                                                  bold:
                                                                      FontWeight
                                                                          .w500,
                                                                  color: Colors
                                                                      .black,
                                                                  decoration:
                                                                      TextDecoration
                                                                          .underline,
                                                                )),
                                                                SizedBox(
                                                                  height: 1.6.h,
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    profileScreenController
                                                                            .isMcDotTap =
                                                                        true;
                                                                    profileScreenController
                                                                        .update();
                                                                  },
                                                                  child: Center(
                                                                    child:
                                                                        Container(
                                                                      padding: EdgeInsets.symmetric(
                                                                          horizontal: 6
                                                                              .w,
                                                                          vertical:
                                                                              0.3.h),
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(1
                                                                              .w),
                                                                          color:
                                                                              primaryBlueColor),
                                                                      child:
                                                                          TextWidget(
                                                                        bold: FontWeight
                                                                            .w600,
                                                                        size: 8
                                                                            .sp,
                                                                        color: Colors
                                                                            .white,
                                                                        text:
                                                                            'View',
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 1.6.w,
                                                        ),
                                                        profileScreenController
                                                                    .individualProfileResponse
                                                                    .body
                                                                    ?.vehicleInformation
                                                                    ?.truckInsurance ==
                                                                null
                                                            ? const SizedBox
                                                                .shrink()
                                                            : Card(
                                                                elevation:
                                                                    0.1.h,
                                                                child:
                                                                    Container(
                                                                  padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          2.w,
                                                                      vertical:
                                                                          1.h),
                                                                  decoration: BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              2.w)),
                                                                  width: 38.w,
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Container(
                                                                        padding: EdgeInsets.symmetric(
                                                                            horizontal:
                                                                                2.w,
                                                                            vertical: 0.2.h),
                                                                        decoration: BoxDecoration(
                                                                            borderRadius:
                                                                                BorderRadius.circular(6.w),
                                                                            color: primaryBlueColor.withOpacity(0.10)),
                                                                        child:
                                                                            TextWidget(
                                                                          bold:
                                                                              FontWeight.w500,
                                                                          size:
                                                                              7.sp,
                                                                          color:
                                                                              HexColor("#000000"),
                                                                          text:
                                                                              'GIT insurance',
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        height:
                                                                            1.h,
                                                                      ),
                                                                      Center(
                                                                          child:
                                                                              SvgPicture.asset(
                                                                        "assets/images/jpg.svg",
                                                                        height:
                                                                            9.h,
                                                                      )),
                                                                      SizedBox(
                                                                        height:
                                                                            1.h,
                                                                      ),
                                                                      Center(
                                                                          child:
                                                                              TextWidget(
                                                                        text: profileScreenController.individualProfileResponse.body?.vehicleInformation?.truckInsurance?.split("uploads/").last ??
                                                                            "",
                                                                        size: 8
                                                                            .sp,
                                                                        bold: FontWeight
                                                                            .w500,
                                                                        color: Colors
                                                                            .black,
                                                                        decoration:
                                                                            TextDecoration.underline,
                                                                      )),
                                                                      SizedBox(
                                                                        height:
                                                                            1.6.h,
                                                                      ),
                                                                      GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          profileScreenController.isInsaurenceTap =
                                                                              true;
                                                                          profileScreenController
                                                                              .update();
                                                                        },
                                                                        child:
                                                                            Center(
                                                                          child:
                                                                              Container(
                                                                            padding:
                                                                                EdgeInsets.symmetric(horizontal: 6.w, vertical: 0.3.h),
                                                                            decoration:
                                                                                BoxDecoration(borderRadius: BorderRadius.circular(1.w), color: primaryBlueColor),
                                                                            child:
                                                                                TextWidget(
                                                                              bold: FontWeight.w600,
                                                                              size: 8.sp,
                                                                              color: Colors.white,
                                                                              text: 'View',
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                        SizedBox(
                                                          width: 1.6.w,
                                                        ),
                                                        Card(
                                                          elevation: 0.1.h,
                                                          child: Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        2.w,
                                                                    vertical:
                                                                        1.h),
                                                            decoration: BoxDecoration(
                                                                color: Colors
                                                                    .white,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            2.w)),
                                                            width: 38.w,
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          2.w,
                                                                      vertical:
                                                                          0.2.h),
                                                                  decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(6
                                                                              .w),
                                                                      color: primaryBlueColor
                                                                          .withOpacity(
                                                                              0.10)),
                                                                  child:
                                                                      TextWidget(
                                                                    bold: FontWeight
                                                                        .w500,
                                                                    size: 7.sp,
                                                                    color: HexColor(
                                                                        "#000000"),
                                                                    text:
                                                                        'Proof of address',
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  height: 1.h,
                                                                ),
                                                                Center(
                                                                    child: SvgPicture
                                                                        .asset(
                                                                  "assets/images/jpg.svg",
                                                                  height: 9.h,
                                                                )),
                                                                SizedBox(
                                                                  height: 1.h,
                                                                ),
                                                                Center(
                                                                    child:
                                                                        TextWidget(
                                                                  text: profileScreenController
                                                                          .individualProfileResponse
                                                                          .body
                                                                          ?.vehicleInformation
                                                                          ?.truckW9Document
                                                                          ?.split(
                                                                              "uploads/")
                                                                          .last ??
                                                                      "",
                                                                  size: 8.sp,
                                                                  bold:
                                                                      FontWeight
                                                                          .w500,
                                                                  color: Colors
                                                                      .black,
                                                                  decoration:
                                                                      TextDecoration
                                                                          .underline,
                                                                )),
                                                                SizedBox(
                                                                  height: 1.6.h,
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    profileScreenController
                                                                            .isW9DocmentTap =
                                                                        true;
                                                                    profileScreenController
                                                                        .update();
                                                                  },
                                                                  child: Center(
                                                                    child:
                                                                        Container(
                                                                      padding: EdgeInsets.symmetric(
                                                                          horizontal: 6
                                                                              .w,
                                                                          vertical:
                                                                              0.3.h),
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(1
                                                                              .w),
                                                                          color:
                                                                              primaryBlueColor),
                                                                      child:
                                                                          TextWidget(
                                                                        bold: FontWeight
                                                                            .w600,
                                                                        size: 8
                                                                            .sp,
                                                                        color: Colors
                                                                            .white,
                                                                        text:
                                                                            'View',
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 1.6.w,
                                                        ),
                                                        profileScreenController
                                                                    .individualProfileResponse
                                                                    .body
                                                                    ?.vehicleInformation
                                                                    ?.truckNoticeOfAssignment ==
                                                                null
                                                            ? const SizedBox
                                                                .shrink()
                                                            : Card(
                                                                elevation:
                                                                    0.1.h,
                                                                child:
                                                                    Container(
                                                                  padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          2.w,
                                                                      vertical:
                                                                          1.h),
                                                                  decoration: BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              2.w)),
                                                                  width: 38.w,
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Container(
                                                                        padding: EdgeInsets.symmetric(
                                                                            horizontal:
                                                                                2.w,
                                                                            vertical: 0.2.h),
                                                                        decoration: BoxDecoration(
                                                                            borderRadius:
                                                                                BorderRadius.circular(6.w),
                                                                            color: primaryBlueColor.withOpacity(0.10)),
                                                                        child:
                                                                            TextWidget(
                                                                          bold:
                                                                              FontWeight.w500,
                                                                          size:
                                                                              7.sp,
                                                                          color:
                                                                              HexColor("#000000"),
                                                                          text:
                                                                              ' Vehicle inspection report',
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        height:
                                                                            1.h,
                                                                      ),
                                                                      Center(
                                                                          child:
                                                                              SvgPicture.asset(
                                                                        "assets/images/jpg.svg",
                                                                        height:
                                                                            9.h,
                                                                      )),
                                                                      SizedBox(
                                                                        height:
                                                                            1.h,
                                                                      ),
                                                                      Center(
                                                                          child:
                                                                              TextWidget(
                                                                        text: profileScreenController.individualProfileResponse.body?.vehicleInformation?.truckNoticeOfAssignment?.split("uploads/").last ??
                                                                            "",
                                                                        size: 8
                                                                            .sp,
                                                                        bold: FontWeight
                                                                            .w500,
                                                                        color: Colors
                                                                            .black,
                                                                        decoration:
                                                                            TextDecoration.underline,
                                                                      )),
                                                                      SizedBox(
                                                                        height:
                                                                            1.6.h,
                                                                      ),
                                                                      GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          profileScreenController.isNoticeOfAssignmentTap =
                                                                              true;
                                                                          profileScreenController
                                                                              .update();
                                                                        },
                                                                        child:
                                                                            Center(
                                                                          child:
                                                                              Container(
                                                                            padding:
                                                                                EdgeInsets.symmetric(horizontal: 6.w, vertical: 0.3.h),
                                                                            decoration:
                                                                                BoxDecoration(borderRadius: BorderRadius.circular(1.w), color: primaryBlueColor),
                                                                            child:
                                                                                TextWidget(
                                                                              bold: FontWeight.w600,
                                                                              size: 8.sp,
                                                                              color: Colors.white,
                                                                              text: 'View',
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                        SizedBox(
                                                          width: 1.6.w,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                        // profileScreenController.individualProfileResponse.body?.driverDetails?.is_approved==0?
                                        // SizedBox(height: 3.h,):
                                        // SizedBox.shrink(),
                                        // profileScreenController.individualProfileResponse.body?.driverDetails?.is_approved==0?
                                        // Padding(
                                        //   padding:  EdgeInsets.symmetric(horizontal: 4.w),
                                        // 0  child: Container(
                                        //     padding: EdgeInsets.symmetric(vertical: 1.4.h,horizontal: 4.w),
                                        //     decoration: BoxDecoration(
                                        //         color: HexColor("F2622A").withOpacity(0.10),
                                        //         borderRadius: BorderRadius.circular(2.w)
                                        //     ),
                                        //     child: Row(
                                        //       crossAxisAlignment: CrossAxisAlignment.center,
                                        //       children: [
                                        //         Icon(Icons.info_outline, size: 2.6.h,color: HexColor("F2622A"),),
                                        //         SizedBox(width: 2.w,),
                                        //         // TextWidget(text: "Doc’s confirmation pending from admin",
                                        //         //   size: 9.sp,
                                        //         //   bold: FontWeight.w500,
                                        //         //   color:HexColor("F2622A"),
                                        //         // ),
                                        //       ],
                                        //     ),
                                        //   ),
                                        // ):
                                        // SizedBox.shrink(),
                                        SizedBox(
                                          height: 3.h,
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            changePasswordBottomSheet(context);
                                          },
                                          child: Center(
                                              child: TextWidget(
                                            text: "Change Password",
                                            size: 12.sp,
                                            bold: FontWeight.w600,
                                            color: primaryBlueColor,
                                            decoration:
                                                TextDecoration.underline,
                                          )),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        InitialTypeHelper.type == 4
                                            ? const SizedBox.shrink()
                                            : GestureDetector(
                                                onTap: () async {
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      return AlertDialog(
                                                          content: const Text(
                                                              "Are you sure you want to delete your account?"),
                                                          actions: [
                                                            TextButton(
                                                                child: Text(
                                                                  "No",
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          14.sp),
                                                                ),
                                                                onPressed: () {
                                                                  Get.back();
                                                                }),
                                                            TextButton(
                                                                child: Text(
                                                                  "Yes",
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          14.sp),
                                                                ),
                                                                onPressed:
                                                                    () async {
                                                                  Get.back();
                                                                  profileScreenController
                                                                      .deleteAccountApi();
                                                                })
                                                          ]);
                                                    },
                                                  );
                                                },
                                                child: Center(
                                                    child: TextWidget(
                                                  text: "Delete Account",
                                                  size: 12.sp,
                                                  bold: FontWeight.w600,
                                                  color: HexColor("#FF6801"),
                                                  decoration:
                                                      TextDecoration.underline,
                                                )),
                                              ),
                                        SizedBox(
                                          height: 8.h,
                                        ),
                                      ],
                                    )
                                  : Container(),
            ),
            profileScreenController.isInsaurenceTap == true
                ? GestureDetector(
                    onTap: () {
                      profileScreenController.isInsaurenceTap = false;
                      profileScreenController.update();
                    },
                    child: Container(
                      color: Colors.black,
                      height: double.maxFinite,
                      width: double.maxFinite,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1.h),
                        child: Stack(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Align(
                                  alignment: Alignment.topRight,
                                  child: Container(
                                      width: 6.w,
                                      height: 4.h,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white),
                                      child: Icon(
                                        Icons.close,
                                        color: Colors.black,
                                        size: 2.2.h,
                                      ))),
                            ),
                            Center(
                              child: Image.network(
                                profileScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.vehicleInformation
                                        ?.truckInsurance ??
                                    "",
                                fit: BoxFit.contain,
                                loadingBuilder: (BuildContext context,
                                    Widget child,
                                    ImageChunkEvent? loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child; // If the image is fully loaded, display it
                                  } else {
                                    return Center(
                                      child: CircularProgressIndicator(
                                        color: primaryBlueColor,
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : Container(),
            profileScreenController.isW9DocmentTap == true
                ? GestureDetector(
                    onTap: () {
                      profileScreenController.isW9DocmentTap = false;
                      profileScreenController.update();
                    },
                    child: Container(
                      color: Colors.black,
                      height: double.maxFinite,
                      width: double.maxFinite,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1.h),
                        child: Stack(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Align(
                                  alignment: Alignment.topRight,
                                  child: Container(
                                      width: 6.w,
                                      height: 4.h,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white),
                                      child: Icon(
                                        Icons.close,
                                        color: Colors.black,
                                        size: 2.2.h,
                                      ))),
                            ),
                            Center(
                              child: Image.network(
                                profileScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.vehicleInformation
                                        ?.truckW9Document ??
                                    "",
                                fit: BoxFit.contain,
                                loadingBuilder: (BuildContext context,
                                    Widget child,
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
                          ],
                        ),
                      ),
                    ),
                  )
                : Container(),
            profileScreenController.isMcDotTap == true
                ? GestureDetector(
                    onTap: () {
                      profileScreenController.isMcDotTap = false;
                      profileScreenController.update();
                    },
                    child: Container(
                      color: Colors.black,
                      height: double.maxFinite,
                      width: double.maxFinite,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1.h),
                        child: Stack(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Align(
                                  alignment: Alignment.topRight,
                                  child: Container(
                                      width: 6.w,
                                      height: 4.h,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white),
                                      child: Icon(
                                        Icons.close,
                                        color: Colors.black,
                                        size: 2.2.h,
                                      ))),
                            ),
                            Center(
                              child: Image.network(
                                profileScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.vehicleInformation
                                        ?.truckMcDot ??
                                    "",
                                fit: BoxFit.contain,
                                loadingBuilder: (BuildContext context,
                                    Widget child,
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
                          ],
                        ),
                      ),
                    ),
                  )
                : Container(),
            profileScreenController.isNoticeOfAssignmentTap == true
                ? GestureDetector(
                    onTap: () {
                      profileScreenController.isNoticeOfAssignmentTap = false;
                      profileScreenController.update();
                    },
                    child: Container(
                      color: Colors.black,
                      height: double.maxFinite,
                      width: double.maxFinite,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1.h),
                        child: Stack(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Align(
                                  alignment: Alignment.topRight,
                                  child: Container(
                                      width: 6.w,
                                      height: 4.h,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white),
                                      child: Icon(
                                        Icons.close,
                                        color: Colors.black,
                                        size: 2.2.h,
                                      ))),
                            ),
                            Center(
                              child: Image.network(
                                profileScreenController
                                        .individualProfileResponse
                                        .body
                                        ?.vehicleInformation
                                        ?.truckNoticeOfAssignment ??
                                    "",
                                fit: BoxFit.contain,
                                loadingBuilder: (BuildContext context,
                                    Widget child,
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
                          ],
                        ),
                      ),
                    ),
                  )
                : Container()
          ],
        );
      },
    );
  }

  changePasswordBottomSheet(context) async {
    return showModalBottomSheet(
        backgroundColor: Colors.white,
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(2.h), topLeft: Radius.circular(2.h))),
        context: context,
        builder: (context) {
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return AnimatedPadding(
              duration: const Duration(milliseconds: 100),
              curve: Curves.decelerate,
              padding: MediaQuery.of(context).viewInsets,
              child: DraggableScrollableSheet(
                  expand: false,
                  initialChildSize: 0.56,
                  builder: (context, myScrollController) {
                    return GestureDetector(
                      onTap: () {
                        FocusScope.of(context).unfocus();
                      },
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Form(
                            key: profileScreenController.passwordFormKey,
                            autovalidateMode:
                                profileScreenController.userInteraction == true
                                    ? AutovalidateMode.onUserInteraction
                                    : AutovalidateMode.disabled,
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  "Change Password",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(
                                  height: 3.h,
                                ),
                                Obx(
                                  () => TextFieldWidget(
                                      labelTextFontWeight: FontWeight.w600,
                                      hintText: "Enter here",
                                      labelText: "Old Password",
                                      controller: profileScreenController
                                          .oldPasswordController,
                                      obscureText: profileScreenController
                                          .isOldPassObscure.value,
                                      suffixIcon: GestureDetector(
                                        onTap: () {
                                          profileScreenController
                                                  .isOldPassObscure.value =
                                              !profileScreenController
                                                  .isOldPassObscure.value;
                                        },
                                        child: profileScreenController
                                                .isOldPassObscure.value
                                            ? Padding(
                                                padding:
                                                    EdgeInsets.only(left: 10.w),
                                                child: SvgPicture.asset(
                                                    "assets/images/closeEye.svg"))
                                            : Padding(
                                                padding:
                                                    EdgeInsets.only(left: 10.w),
                                                child: SvgPicture.asset(
                                                    "assets/images/openEye.svg")),
                                      ),
                                      contentPadding: EdgeInsets.only(
                                          top: 2.h, bottom: 2.h),
                                      hintStyle: TextStyle(
                                          color: hintTextColor,
                                          fontSize: 10.sp),
                                      style: TextStyle(
                                          color: blackColor, fontSize: 12.sp),
                                      prefixIcon: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SvgPicture.asset(
                                            "assets/images/password_textfield.svg",
                                            color: primaryBlueColor,
                                          ),
                                          SizedBox(width: 4.w),
                                          Container(
                                            height: 2.8.h,
                                            width: 0.2.w,
                                            color: HexColor("#45648B"),
                                          )
                                        ],
                                      ),
                                      borderRadius: 2.w,
                                      textInputAction: TextInputAction.next),
                                ),
                                SizedBox(
                                  height: 4.h,
                                ),
                                Obx(
                                  () => TextFieldWidget(
                                      labelTextFontWeight: FontWeight.w600,
                                      hintText: "Enter here",
                                      labelText: "Password",
                                      textInputFormatter: [
                                        LengthLimitingTextInputFormatter(30),
                                        NoSpaceFormatter(),
                                        // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                                      ],
                                      controller: profileScreenController
                                          .passwordController,
                                      obscureText: profileScreenController
                                          .isObscure.value,
                                      suffixIcon: GestureDetector(
                                        onTap: () {
                                          profileScreenController
                                                  .isObscure.value =
                                              !profileScreenController
                                                  .isObscure.value;
                                        },
                                        child: profileScreenController
                                                .isObscure.value
                                            ? Padding(
                                                padding:
                                                    EdgeInsets.only(left: 10.w),
                                                child: SvgPicture.asset(
                                                    "assets/images/closeEye.svg"))
                                            : Padding(
                                                padding:
                                                    EdgeInsets.only(left: 10.w),
                                                child: SvgPicture.asset(
                                                    "assets/images/openEye.svg")),
                                      ),
                                      contentPadding: EdgeInsets.only(
                                          top: 2.h, bottom: 2.h),
                                      hintStyle: TextStyle(
                                          color: hintTextColor,
                                          fontSize: 10.sp),
                                      style: TextStyle(
                                          color: blackColor, fontSize: 12.sp),
                                      prefixIcon: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SvgPicture.asset(
                                            "assets/images/password_textfield.svg",
                                            color: primaryBlueColor,
                                          ),
                                          SizedBox(width: 4.w),
                                          Container(
                                            height: 2.8.h,
                                            width: 0.2.w,
                                            color: HexColor("#45648B"),
                                          )
                                        ],
                                      ),
                                      borderRadius: 2.w,
                                      textInputAction: TextInputAction.next),
                                ),
                                SizedBox(
                                  height: 4.h,
                                ),
                                Obx(
                                  () => TextFieldWidget(
                                      labelTextFontWeight: FontWeight.w600,
                                      hintText: "Enter here",
                                      labelText: "Confirm Password",
                                      textInputFormatter: [
                                        LengthLimitingTextInputFormatter(30),
                                        NoSpaceFormatter(),
                                        // FilteringTextInputFormatter.deny(RegExp(r'[^\p{L}\p{N}\p{S}]')),
                                      ],
                                      controller: profileScreenController
                                          .confirmPasswordController,
                                      contentPadding: EdgeInsets.only(
                                          top: 2.h, bottom: 2.h),
                                      hintStyle: TextStyle(
                                          color: hintTextColor,
                                          fontSize: 10.sp),
                                      obscureText: profileScreenController
                                          .isConfirmObscure.value,
                                      suffixIcon: GestureDetector(
                                        onTap: () {
                                          profileScreenController
                                                  .isConfirmObscure.value =
                                              !profileScreenController
                                                  .isConfirmObscure.value;
                                        },
                                        child: profileScreenController
                                                .isConfirmObscure.value
                                            ? Padding(
                                                padding:
                                                    EdgeInsets.only(left: 10.w),
                                                child: SvgPicture.asset(
                                                    "assets/images/closeEye.svg"))
                                            : Padding(
                                                padding:
                                                    EdgeInsets.only(left: 10.w),
                                                child: SvgPicture.asset(
                                                    "assets/images/openEye.svg")),
                                      ),
                                      style: TextStyle(
                                          color: blackColor, fontSize: 12.sp),
                                      prefixIcon: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SvgPicture.asset(
                                            "assets/images/password_textfield.svg",
                                            color: primaryBlueColor,
                                          ),
                                          SizedBox(width: 4.w),
                                          Container(
                                            height: 2.8.h,
                                            width: 0.2.w,
                                            color: HexColor("#45648B"),
                                          )
                                        ],
                                      ),
                                      borderRadius: 2.w,
                                      textInputAction: TextInputAction.done),
                                ),
                                SizedBox(
                                  height: 4.h,
                                ),
                                Obx(
                                  () => profileScreenController.isPassLoading ==
                                          false
                                      ? SubmitButtonHelper(
                                          text: "Submit",
                                          onTap: () {
                                            if (Validators().validateOldPassword(
                                                    profileScreenController
                                                        .oldPasswordController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateOldPassword(
                                                      profileScreenController
                                                          .oldPasswordController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators().validatePassword(
                                                    profileScreenController
                                                        .passwordController
                                                        .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validatePassword(
                                                      profileScreenController
                                                          .passwordController
                                                          .text)
                                                  .toString());
                                              return;
                                            }
                                            if (Validators()
                                                    .validateConfirmPassword(
                                                        profileScreenController
                                                            .confirmPasswordController
                                                            .text,
                                                        profileScreenController
                                                            .passwordController
                                                            .text) !=
                                                null) {
                                              DioClient.get().toast(Validators()
                                                  .validateConfirmPassword(
                                                      profileScreenController
                                                          .confirmPasswordController
                                                          .text,
                                                      profileScreenController
                                                          .passwordController
                                                          .text)
                                                  .toString());
                                              return;
                                            }

                                            profileScreenController
                                                .isPassLoading.value = true;
                                            profileScreenController
                                                .changePasswordApi();
                                            setState(() {});
                                          },
                                        )
                                      : Center(
                                          child: CircularProgressIndicator(
                                              color: primaryBlueColor)),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.back();
                                    profileScreenController.update();
                                  },
                                  child: Text(
                                    "Cancel",
                                    style: TextStyle(
                                      color: HexColor("#FF6801"),
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
            );
          });
        });
  }
}
