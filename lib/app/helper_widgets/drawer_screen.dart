import 'dart:developer';
import 'package:cargopas_driver_v1/app/api_models/changePassword_model/ChangePasswordResponse.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/text_widget.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../api_collection/api_url_collection.dart';
import '../../api_collection/dio_api_method.dart';
import '../../api_collection/shared_prefrences.dart';
import '../api_models/companyProfile_model/CompanyProfileResponse.dart';
import '../api_models/individualProfile_model/IndividualProfileResponse.dart';
import '../modules/home_screen_module/home_screen_controller.dart';
import '../routes/app_pages.dart';
import 'custom_nav_bar.dart';
import 'hex_color.dart';
import 'initialHelper.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen({super.key});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  final HomeScreenController homeScreenController =
      Get.put<HomeScreenController>(HomeScreenController());

  bool isLoading = true;
  double rating = 0.0;
  String version = "", buildNumber = "";
  String deviceToken = "";
  @override
  void initState() {
    initFCM();
    getMyDetailsApi();
    getPackageinfo();
    super.initState();
  }

  initFCM() async {
    await FirebaseMessaging.instance.getAPNSToken().then((value) async {
      print("APNS TOKEN:::${value.toString()}");
      await FirebaseMessaging.instance.getToken().then((token) {
        print("FCM TOKEN::::$token");
        deviceToken = token.toString();
      });
    });
  }

  getPackageinfo() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;
    String appName = packageInfo.appName;
    print("appName$appName");
    setState(() {});
  }

  IndividualProfileResponse individualProfileResponse =
      IndividualProfileResponse();
  CompanyProfileResponse companyProfileResponse = CompanyProfileResponse();

  Future<void> getMyDetailsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.userProfile);
    individualProfileResponse =
        IndividualProfileResponse.fromJson(response!.data);
    companyProfileResponse = CompanyProfileResponse.fromJson(response.data);
    log("getIndividualDriver::::${individualProfileResponse.toJson()}");
    log("getCompany::::${individualProfileResponse.toJson()}");
    if (individualProfileResponse.code == 200) {
      print("SUCCESS");
    }
    setState(() {});
  }

  ChangePasswordResponse changePasswordResponse = ChangePasswordResponse();

  Future<void> logoutApi() async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.logout}?device_token=$deviceToken");
    print(("${ApiUrl.logout}?device_token=$deviceToken"));
    print("response--------->${response.toString()}");
    changePasswordResponse = ChangePasswordResponse.fromJson(response!.data);
    if (changePasswordResponse.code == 200) {
      await PreferenceManager.get().preferenceClear();
      await PreferenceManager.get().setMainOnBoardValue(true);
      Get.offAllNamed(Routes.LOGIN_SCREEN);
      print("SUCCESS");
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
          topRight: Radius.circular(4.w), bottomRight: Radius.circular(4.w)),
      child: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: ListTile(
                  contentPadding: EdgeInsets.only(left: 0.w),
                  leading: Container(
                    height: 6.8.h,
                    width: 17.w,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: MyCustomPainter(),
                          ),
                        ),
                        Center(
                          child:
                              InitialTypeHelper.type == 1 &&
                                          homeScreenController
                                                  .companyProfileResponse
                                                  .body
                                                  ?.profile ==
                                              null ||
                                      InitialTypeHelper.type == 4 &&
                                          homeScreenController
                                                  .individualProfileResponse
                                                  .body
                                                  ?.profile ==
                                              null ||
                                      InitialTypeHelper.type == 2 &&
                                          homeScreenController
                                                  .individualProfileResponse
                                                  .body
                                                  ?.profile ==
                                              null
                                  ? CircleAvatar(
                                      radius: 4.h,
                                      backgroundColor:
                                          Colors.grey.withOpacity(0.20),
                                      child: SvgPicture.asset(
                                          "assets/images/drawerProfile.svg"))
                                  : Center(
                                      child: CircleAvatar(
                                        radius: 4.h,
                                        backgroundColor: Colors.grey,
                                        child: ClipOval(
                                          child: Container(
                                            height: double.infinity,
                                            width: 14.w,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            child: Image.network(
                                              InitialTypeHelper.type == 1
                                                  ? homeScreenController
                                                          .companyProfileResponse
                                                          .body
                                                          ?.profile ??
                                                      ""
                                                  : "${homeScreenController.individualProfileResponse.body?.profile}",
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
                        ),
                      ],
                    ),
                  ),
                  title: InitialTypeHelper.type == 1 &&
                              homeScreenController.companyProfileResponse.body
                                      ?.companyName ==
                                  null ||
                          InitialTypeHelper.type == 2 &&
                              homeScreenController.individualProfileResponse
                                      .body?.firstName ==
                                  null ||
                          InitialTypeHelper.type == 4 &&
                              homeScreenController.individualProfileResponse
                                      .body?.firstName ==
                                  null
                      ? Shimmer.fromColors(
                          baseColor: Colors.grey.shade400.withOpacity(0.5),
                          highlightColor: Colors.grey.shade100,
                          child: TextWidget(
                              text: "Loading....",
                              size: 12.sp,
                              bold: FontWeight.w500))
                      : TextWidget(
                          bold: FontWeight.bold,
                          size: 12.sp,
                          color: HexColor("#00BDCD"),
                          text: InitialTypeHelper.type == 1
                              ? homeScreenController.companyProfileResponse.body
                                      ?.companyName ??
                                  ""
                              : "${homeScreenController.individualProfileResponse.body?.firstName ?? ""} ${homeScreenController.individualProfileResponse.body?.lastName ?? ""}",
                        ),
                  subtitle: InitialTypeHelper.type == 4
                      ? const SizedBox.shrink()
                      : Row(
                          children: [
                            TextWidget(
                                bold: FontWeight.bold,
                                size: 11.sp,
                                color: HexColor("#000000"),
                                style: FontStyle.italic,
                                text:
                                    "${homeScreenController.formattedRatings.toString()}.0"),
                            SizedBox(
                              width: 1.w,
                            ),
                            RatingBar.builder(
                              updateOnDrag: true,
                              itemSize: 2.h,
                              initialRating: homeScreenController
                                  .formattedRatings
                                  .toDouble(),
                              minRating: 0,
                              tapOnlyMode: false,
                              ignoreGestures: true,
                              direction: Axis.horizontal,
                              itemCount: 5,
                              unratedColor: HexColor("#E0E0E0"),
                              allowHalfRating: false,
                              itemBuilder: (BuildContext context, intt) =>
                                  Icon(Icons.star, color: HexColor("#FFB31E")),
                              onRatingUpdate: (rating) {
                                rating = rating;
                                homeScreenController.update();
                              },
                            ),
                          ],
                        ),
                  minLeadingWidth: 4.w,
                  horizontalTitleGap: 4.w,
                  onTap: () async {}),
            ),
            SizedBox(height: 2.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: individualProfileResponse.body?.deliveries == null
                  ? Shimmer.fromColors(
                      baseColor: Colors.grey.shade400.withOpacity(0.5),
                      highlightColor: Colors.grey.shade100,
                      child: TextWidget(
                          text: "Loading....",
                          size: 11.sp,
                          bold: FontWeight.w500))
                  : Row(
                      children: [
                        TextWidget(
                          bold: FontWeight.bold,
                          size: 11.sp,
                          color: Colors.black,
                          text:
                              '${individualProfileResponse.body?.deliveries ?? "0"}',
                        ),
                        TextWidget(
                          bold: FontWeight.w400,
                          size: 11.sp,
                          color: HexColor("#555A5A"),
                          text: ' Deliveries ',
                        ),
                        CircleAvatar(
                          radius: 0.6.w,
                          backgroundColor: HexColor("#C6C7C8"),
                        ),
                        TextWidget(
                          bold: FontWeight.bold,
                          size: 11.sp,
                          color: Colors.black,
                          text:
                              ' ${individualProfileResponse.body?.total_earnings ?? "0"}',
                        ),
                        TextWidget(
                          bold: FontWeight.w400,
                          size: 11.sp,
                          color: HexColor("#555A5A"),
                          text: ' Total Earnings',
                        ),
                      ],
                    ),
            ),
            SizedBox(height: 3.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: TextWidget(
                        bold: FontWeight.bold,
                        size: 14.sp,
                        text: 'Settings',
                      ),
                    ),
                    SizedBox(height: 3.h),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.toNamed(Routes.PREFERENCES_SCREEN);
                      },
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            children: [
                              Container(
                                  width: 8.w,
                                  alignment: Alignment.centerLeft,
                                  child: SvgPicture.asset(
                                      'assets/images/preferences.svg')),
                              TextWidget(
                                bold: FontWeight.w400,
                                size: 12.sp,
                                text: 'Preferences',
                              ),
                            ],
                          )),
                    ),
                    SizedBox(height: 3.h),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.toNamed(Routes.ACCOUNT_INFO);
                      },
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            children: [
                              Container(
                                  width: 8.w,
                                  alignment: Alignment.centerLeft,
                                  child: SvgPicture.asset(
                                      'assets/images/drawerProfile.svg')),
                              TextWidget(
                                bold: FontWeight.w400,
                                size: 12.sp,
                                text: 'Account Information',
                              ),
                            ],
                          )),
                    ),
                    SizedBox(height: 3.h),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.toNamed(Routes.SECURITY_SCREEN);
                      },
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            children: [
                              Container(
                                  width: 8.w,
                                  alignment: Alignment.centerLeft,
                                  child: SvgPicture.asset(
                                      'assets/images/security_drawer.svg')),
                              TextWidget(
                                bold: FontWeight.w400,
                                size: 12.sp,
                                text: 'Security',
                              ),
                            ],
                          )),
                    ),
                    SizedBox(height: 3.h),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.toNamed(Routes.INVITE_FRIENDS);
                      },
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            children: [
                              Container(
                                  width: 8.w,
                                  alignment: Alignment.centerLeft,
                                  child: SvgPicture.asset(
                                      'assets/images/inviteFriends.svg')),
                              TextWidget(
                                bold: FontWeight.w400,
                                size: 12.sp,
                                text: 'Invite Friends',
                              ),
                            ],
                          )),
                    ),
                    SizedBox(height: 3.h),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.toNamed(Routes.SAFETY_CHECK_SCREEN);
                      },
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            children: [
                              Container(
                                  width: 8.w,
                                  alignment: Alignment.centerLeft,
                                  child: SvgPicture.asset(
                                      'assets/images/safetyCheck.svg')),
                              TextWidget(
                                bold: FontWeight.w400,
                                size: 12.sp,
                                text: 'Safety Check',
                              ),
                            ],
                          )),
                    ),
                    SizedBox(height: 2.h),
                    Divider(
                      color: HexColor("#EDEFEF"),
                      thickness: 0.2.h,
                    ),
                    SizedBox(height: 2.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: TextWidget(
                        bold: FontWeight.bold,
                        size: 14.sp,
                        text: 'About App',
                      ),
                    ),
                    SizedBox(height: 3.h),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.toNamed(Routes.HELP_CENTER_SCREEN);
                      },
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            children: [
                              TextWidget(
                                bold: FontWeight.w400,
                                size: 12.sp,
                                text: 'Help Center',
                              ),
                            ],
                          )),
                    ),
                    SizedBox(height: 3.h),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.TERMS_AND_CONDITIONS);
                      },
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: TextWidget(
                            bold: FontWeight.w400,
                            size: 12.sp,
                            text: 'Terms & Conditions',
                          )),
                    ),
                    SizedBox(height: 3.h),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.PRIVACY_POLICY);
                      },
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: TextWidget(
                            bold: FontWeight.w400,
                            size: 12.sp,
                            text: 'Privacy Policy',
                          )),
                    ),
                    SizedBox(height: 8.h),
                    Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: GestureDetector(
                          onTap: () async {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                    content: const Text(
                                        "Are you sure you want to logout?"),
                                    actions: [
                                      TextButton(
                                          child: Text(
                                            "No",
                                            style: TextStyle(fontSize: 14.sp),
                                          ),
                                          onPressed: () {
                                            Get.back();
                                          }),
                                      TextButton(
                                          child: Text(
                                            "Yes",
                                            style: TextStyle(fontSize: 14.sp),
                                          ),
                                          onPressed: () async {
                                            Get.back();
                                            logoutApi();
                                          })
                                    ]);
                              },
                            );
                          },
                          child: Row(
                            children: [
                              Container(
                                  width: 8.w,
                                  alignment: Alignment.centerLeft,
                                  child: SvgPicture.asset(
                                      'assets/images/logOut.svg')),
                              TextWidget(
                                bold: FontWeight.w400,
                                size: 12.sp,
                                text: 'Log Out',
                              ),
                            ],
                          ),
                        )),
                    SizedBox(height: 8.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            bold: FontWeight.w400,
                            size: 10.sp,
                            color: hintTextColor,
                            text: 'CargoPas',
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(
                                  'assets/images/registered_trademark.svg'),
                              SizedBox(width: 1.w),
                              TextWidget(
                                bold: FontWeight.w400,
                                size: 10.sp,
                                color: hintTextColor,
                                text: 'Version $version($buildNumber)',
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 4.h),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
