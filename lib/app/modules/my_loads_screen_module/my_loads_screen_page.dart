import 'package:cargopas_driver_v1/app/routes/app_pages.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/initialHelper.dart';
import '../../helper_widgets/text_widget.dart';
import '../my_loads_history_module/my_loads_history_controller.dart';
import '../my_loads_history_module/my_loads_history_page.dart';
import '../my_loads_request_module/my_loads_request_controller.dart';
import '../my_loads_request_module/my_loads_request_page.dart';
import '../my_upcoming_loads_module/my_upcoming_loads_controller.dart';
import '../my_upcoming_loads_module/my_upcoming_loads_page.dart';
import 'my_loads_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class MyLoadsScreenPage extends GetView<MyLoadsScreenController> {
  final MyLoadsScreenController myLoadsScreenController =
      Get.put<MyLoadsScreenController>(MyLoadsScreenController());
  final MyLoadsHistoryController myLoadsHistoryController =
      Get.put<MyLoadsHistoryController>(MyLoadsHistoryController());
  final MyLoadsRequestController myLoadsRequestController =
      Get.put<MyLoadsRequestController>(MyLoadsRequestController());
  final MyUpcomingLoadsController myUpcomingLoadsController =
      Get.put<MyUpcomingLoadsController>(MyUpcomingLoadsController());

  MyLoadsScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: myLoadsScreenController,
      initState: (value) {
        myLoadsScreenController.getMyTrucksApi();
      },
      builder: (logic) {
        return ScreenSafeArea(
            backgroundColor: Colors.white,
            appBar: AppBar(
              elevation: 0,
              backgroundColor: Colors.transparent,
              toolbarHeight: 8.h,
              leadingWidth: double.infinity,
              leading: InitialTypeHelper.type == 1 &&
                      myLoadsScreenController
                              .getMyTruckResponse.body?.isEmpty ==
                          true
                  ? const SizedBox.shrink()
                  : InitialTypeHelper.type == 2 ||
                          InitialTypeHelper.type == 4 ||
                          InitialTypeHelper.type == 1 &&
                              myLoadsScreenController
                                      .getMyTruckResponse.body?.isNotEmpty ==
                                  true
                      ? Padding(
                          padding: EdgeInsets.only(left: 4.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 2.h,
                              ),
                              TextWidget(
                                text: "My Loads",
                                size: 14.sp,
                                bold: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
              bottom: PreferredSize(
                  preferredSize: Size(double.maxFinite, 4.h),
                  child: InitialTypeHelper.type == 1 &&
                          myLoadsScreenController
                                  .getMyTruckResponse.body?.isEmpty ==
                              true
                      ? const SizedBox.shrink()
                      : InitialTypeHelper.type == 4
                          ? Padding(
                              padding: EdgeInsets.symmetric(horizontal: 4.w),
                              child: Column(
                                children: [
                                  TabBar(
                                    labelStyle: TextStyle(
                                      color: Colors.black.withOpacity(0.50),
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    onTap: (index) {
                                      if (myLoadsScreenController
                                              .tabController?.index ==
                                          0) {
                                        myUpcomingLoadsController.getLoadsApi();
                                      } else if (myLoadsScreenController
                                              .tabController?.index ==
                                          1) {
                                        myLoadsHistoryController.getLoadsApi();
                                      }
                                    },
                                    indicatorColor: HexColor("00BDCD"),
                                    labelColor: primaryBlueColor,
                                    unselectedLabelColor:
                                        Colors.grey.withOpacity(0.50),
                                    controller:
                                        myLoadsScreenController.tabController,
                                    tabs: const [
                                      Tab(text: 'Upcoming'),
                                      Tab(text: 'History'),
                                    ],
                                  ),
                                  Container(
                                    // Adding a divider
                                    height: 0.1.h,
                                    color: Colors.grey.withOpacity(0.50),
                                  ),
                                ],
                              ),
                            )
                          : InitialTypeHelper.type == 1 &&
                                  myLoadsScreenController.getMyTruckResponse
                                          .body?.isNotEmpty ==
                                      true
                              ? Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 4.w),
                                  child: Column(
                                    children: [
                                      TabBar(
                                        labelStyle: TextStyle(
                                          color: Colors.black.withOpacity(0.50),
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        indicatorColor: HexColor("00BDCD"),
                                        onTap: (index) {
                                          if (myLoadsScreenController
                                                  .tabController?.index ==
                                              0) {
                                            myLoadsRequestController
                                                .getLoadsApi();
                                          } else if (myLoadsScreenController
                                                  .tabController?.index ==
                                              1) {
                                            myUpcomingLoadsController
                                                .getLoadsApi();
                                          } else if (myLoadsScreenController
                                                  .tabController?.index ==
                                              2) {
                                            myLoadsHistoryController
                                                .getLoadsApi();
                                          }
                                        },
                                        labelColor: primaryBlueColor,
                                        unselectedLabelColor:
                                            Colors.grey.withOpacity(0.50),
                                        controller: myLoadsScreenController
                                            .tabController,
                                        tabs: const [
                                          Tab(text: 'Requests'),
                                          Tab(text: 'Upcoming'),
                                          Tab(text: 'History'),
                                        ],
                                      ),
                                      Container(
                                        // Adding a divider
                                        height: 0.1.h,
                                        color: Colors.grey.withOpacity(0.50),
                                      ),
                                    ],
                                  ),
                                )
                              : InitialTypeHelper.type == 2
                                  ? Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4.w),
                                      child: Column(
                                        children: [
                                          TabBar(
                                            labelStyle: TextStyle(
                                              color: Colors.black
                                                  .withOpacity(0.50),
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            indicatorColor: HexColor("00BDCD"),
                                            onTap: (index) {
                                              if (myLoadsScreenController
                                                      .tabController?.index ==
                                                  0) {
                                                myLoadsRequestController
                                                    .getLoadsApi();
                                              } else if (myLoadsScreenController
                                                      .tabController?.index ==
                                                  1) {
                                                myUpcomingLoadsController
                                                    .getLoadsApi();
                                              } else if (myLoadsScreenController
                                                      .tabController?.index ==
                                                  2) {
                                                myLoadsHistoryController
                                                    .getLoadsApi();
                                              }
                                            },
                                            labelColor: primaryBlueColor,
                                            unselectedLabelColor:
                                                Colors.grey.withOpacity(0.50),
                                            controller: myLoadsScreenController
                                                .tabController,
                                            tabs: const [
                                              Tab(text: 'Requests'),
                                              Tab(text: 'Upcoming'),
                                              Tab(text: 'History'),
                                            ],
                                          ),
                                          Container(
                                            // Adding a divider
                                            height: 0.1.h,
                                            color:
                                                Colors.grey.withOpacity(0.50),
                                          ),
                                        ],
                                      ),
                                    )
                                  : const SizedBox()),
            ),
            child: InitialTypeHelper.type == 1 &&
                    myLoadsScreenController.getMyTruckResponse.body?.isEmpty ==
                        true
                ? Column(
                    children: [
                      Image.asset("assets/images/add_truck.png",
                          height: 38.h, width: double.infinity),
                      SizedBox(height: 4.h),
                      SizedBox(
                        height: 7.4.h,
                        width: 50.w,
                        child: Stack(
                          children: [
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(1.h),
                                color: primaryBlueColor.withOpacity(0.16),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Get.toNamed(Routes.ADD_TRUCK)?.then((value) =>
                                    myLoadsScreenController.getMyTrucksApi());
                              },
                              style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: primaryBlueColor,
                                  minimumSize: Size(double.infinity, 6.4.h),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(1.h))),
                              child: TextWidget(
                                  text: "Add Truck",
                                  size: 14.sp,
                                  alignment: TextAlign.center,
                                  color: whiteColor,
                                  bold: FontWeight.bold),
                            )
                          ],
                        ),
                      )
                    ],
                  )
                : InitialTypeHelper.type == 4
                    ? SizedBox(
                        height: 64.h,
                        child: TabBarView(
                            controller: myLoadsScreenController.tabController,
                            children: [
                              MyUpcomingLoadsPage(),
                              MyLoadsHistoryPage()
                            ]))
                    : InitialTypeHelper.type == 1 &&
                            myLoadsScreenController
                                    .getMyTruckResponse.body?.isNotEmpty ==
                                true
                        ? SizedBox(
                            height: 64.h,
                            child: TabBarView(
                                controller:
                                    myLoadsScreenController.tabController,
                                children: [
                                  MyLoadsRequestPage(),
                                  MyUpcomingLoadsPage(),
                                  MyLoadsHistoryPage()
                                ]),
                          )
                        : InitialTypeHelper.type == 2
                            ? SizedBox(
                                height: 64.h,
                                child: TabBarView(
                                    controller:
                                        myLoadsScreenController.tabController,
                                    children: [
                                      MyLoadsRequestPage(),
                                      MyUpcomingLoadsPage(),
                                      MyLoadsHistoryPage()
                                    ]),
                              )
                            : const SizedBox());
      },
    );
  }
}
