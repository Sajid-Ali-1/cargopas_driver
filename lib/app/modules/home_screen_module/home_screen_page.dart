import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../helper_widgets/custom_nav_bar.dart';
import '../../helper_widgets/drawer_screen.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/initialHelper.dart';
import '../../helper_widgets/safe_area_wrapper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import 'home_screen_controller.dart';

class HomeScreenPage extends GetView<HomeScreenController> {
  final HomeScreenController homeScreenController =
      Get.find<HomeScreenController>();

  HomeScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: homeScreenController,
      builder: (logic) {
        return ScreenSafeArea(
          backgroundColor: Colors.white,
          drawer: const DrawerScreen(),
          appBar: AppBar(
            elevation: 0.0,
            toolbarHeight: homeScreenController.currentIndex == 3 ? 0 : 10.h,
            backgroundColor: homeScreenController.currentIndex == 3
                ? primaryBlueColor
                : Colors.white.withOpacity(0.05),
            iconTheme: const IconThemeData(
              color: Colors.black, //change your color here
            ),
            actions: [
              homeScreenController.currentIndex == 3 ||
                      InitialTypeHelper.type == 4
                  ? const SizedBox.shrink()
                  : GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.WALLET_PAGE);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 4.w),
                        child:
                            SvgPicture.asset("assets/images/withdraw_icon.svg"),
                      ),
                    ),
              homeScreenController.currentIndex == 3
                  ? const SizedBox.shrink()
                  : GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.NOTIFICATION_SCREEN);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 4.w),
                        // child: SvgPicture.asset("assets/images/Notifications.svg"),
                        child: SvgPicture.asset(
                            "assets/images/Notificationss.svg"),
                      ),
                    ),
            ],
            leadingWidth: 60.w,
            leading: homeScreenController.currentIndex == 3
                ? const SizedBox.shrink()
                : Padding(
                    padding: EdgeInsets.only(left: 4.w),
                    child: Builder(builder: (context) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              Scaffold.of(context).openDrawer();
                            },
                            child: Container(
                              height: 6.4.h,
                              width: 16.w,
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
                                  InitialTypeHelper.type == 1 &&
                                              homeScreenController
                                                      .companyProfileResponse
                                                      .body
                                                      ?.profile ==
                                                  null ||
                                          InitialTypeHelper.type == 2 &&
                                              homeScreenController
                                                      .individualProfileResponse
                                                      .body
                                                      ?.profile ==
                                                  null ||
                                          InitialTypeHelper.type == 4 &&
                                              homeScreenController
                                                      .companyProfileResponse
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
                                                    if (loadingProgress ==
                                                        null) {
                                                      return child; // If the image is fully loaded, display it
                                                    } else {
                                                      return Shimmer.fromColors(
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
                                            // NetworkImage(InitialTypeHelper.type==1? homeScreenController.companyProfileResponse.body?.profile??"":"${ homeScreenController.individualProfileResponse.body?.profile}")
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 2.w,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InitialTypeHelper.type == 1 &&
                                          homeScreenController
                                                  .companyProfileResponse
                                                  .body
                                                  ?.companyName ==
                                              null ||
                                      InitialTypeHelper.type == 2 &&
                                          homeScreenController
                                                  .individualProfileResponse
                                                  .body
                                                  ?.firstName ==
                                              null ||
                                      InitialTypeHelper.type == 4 &&
                                          homeScreenController
                                                  .individualProfileResponse
                                                  .body
                                                  ?.firstName ==
                                              null
                                  ? Shimmer.fromColors(
                                      baseColor:
                                          Colors.grey.shade400.withOpacity(0.5),
                                      highlightColor: Colors.grey.shade100,
                                      child: TextWidget(
                                          text: "Loading....",
                                          size: 12.sp,
                                          bold: FontWeight.w500))
                                  : SizedBox(
                                      width: 38.w,
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: TextWidget(
                                          text: InitialTypeHelper.type == 1
                                              ? homeScreenController
                                                      .companyProfileResponse
                                                      .body
                                                      ?.companyName ??
                                                  ""
                                              : "${homeScreenController.individualProfileResponse.body?.firstName ?? ""} ${homeScreenController.individualProfileResponse.body?.lastName ?? ""}",
                                          size: 12.sp,
                                          bold: FontWeight.bold,
                                          color: HexColor("#00B4C3"),
                                          overflow: TextOverflow.ellipsis,
                                          alignment: TextAlign.center,
                                        ),
                                      ),
                                    ),
                              InitialTypeHelper.type == 4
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
                                          itemBuilder: (BuildContext context,
                                                  intt) =>
                                              Icon(Icons.star,
                                                  color: HexColor("#FFB31E")),
                                          onRatingUpdate: (rating) {
                                            rating = rating;
                                            homeScreenController.update();
                                          },
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        ],
                      );
                    }),
                  ),
          ),
          bottomNavigationBar: Container(
            margin: EdgeInsets.only(
              bottom: 2.h,
              left: 4.w,
              right: 4.w,
            ),
            decoration: BoxDecoration(
                color: HexColor("#00BDCD"),
                borderRadius: BorderRadius.all(Radius.circular(12.w))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomNavBarItem(
                  svg: "assets/images/home.svg",
                  label: 'Home',
                  isSelected: homeScreenController.currentIndex == 0,
                  onTap: () {
                    homeScreenController.currentIndex = 0;
                    homeScreenController.getMyDetailsApi();
                    homeScreenController.update();
                  },
                ),
                CustomNavBarItem(
                  svg: "assets/images/myLoads.svg",
                  label: 'My Loads',
                  isSelected: homeScreenController.currentIndex == 1,
                  onTap: () {
                    homeScreenController.currentIndex = 1;
                    homeScreenController.getMyDetailsApi();
                    homeScreenController.update();
                  },
                ),
                CustomNavBarItem(
                  svg: "assets/images/chat.svg",
                  label: 'Chat',
                  isSelected: homeScreenController.currentIndex == 2,
                  onTap: () {
                    homeScreenController.currentIndex = 2;
                    homeScreenController.getMyDetailsApi();
                    homeScreenController.chatHistoryApi();
                    homeScreenController.update();
                  },
                ),
                CustomNavBarItem(
                  svg: "assets/images/profile.svg",
                  label: 'Profile',
                  isSelected: homeScreenController.currentIndex == 3,
                  onTap: () {
                    homeScreenController.currentIndex = 3;
                    homeScreenController.getMyDetailsApi();
                    homeScreenController.update();
                  },
                ),
              ],
            ),
          ),
          child: homeScreenController.widgetOptions
              .elementAt(homeScreenController.currentIndex),
        );
      },
    );
  }
}
