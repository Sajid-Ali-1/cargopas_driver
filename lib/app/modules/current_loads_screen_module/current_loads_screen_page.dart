import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../routes/app_pages.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../helper_widgets/hex_color.dart';
import '../driver_bonus_module/driver_bonus_controller.dart';
import '../driver_bonus_module/driver_bonus_widget.dart';
import 'current_loads_screen_controller.dart';
import '../../helper_widgets/text_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class CurrentLoadsScreenPage extends GetView<CurrentLoadsScreenController> {
  final CurrentLoadsScreenController currentLoadsScreenController =
      Get.put<CurrentLoadsScreenController>(CurrentLoadsScreenController());

  CurrentLoadsScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: currentLoadsScreenController,
      initState: (value) {
        currentLoadsScreenController.getCurrentLoadsApi();
        // Initialize DriverBonusController here
      },
      builder: (logic) {
        final driverId = currentLoadsScreenController
            .individualProfileResponse.body?.driverDetails?.id;

        if (driverId != null && !Get.isRegistered<DriverBonusController>()) {
          Get.put(DriverBonusController(driverId: driverId));
          // test bonus implementation by setting weeks here
          // Set to week 1 of 2025
          // Get.find<DriverBonusController>().setTestWeek(2025, 3);
        }
        return FullScreenSafeArea(
          backgroundColor: Colors.white,
          child: Padding(
            padding:
                EdgeInsets.only(top: 2.h, left: 4.w, right: 4.w, bottom: 2.h),
            child: currentLoadsScreenController
                            .individualProfileResponse.body ==
                        null ||
                    currentLoadsScreenController.companyProfileResponse.body ==
                        null
                ? Center(
                    child: CircularProgressIndicator(color: primaryBlueColor))
                : InitialTypeHelper.type == 2 &&
                        currentLoadsScreenController.individualProfileResponse
                                .body?.driverDetails?.is_approved ==
                            0 &&
                        currentLoadsScreenController.individualProfileResponse
                                .body?.vehicleInformation?.truckMcDot !=
                            null
                    ? Center(
                        child: SvgPicture.asset("assets/images/approval.svg"),
                      )
                    : ListView(
                        children: [
                          SizedBox(height: 2.h),
                          if (Get.isRegistered<DriverBonusController>())
                            DriverBonusWidget()
                          else
                            const SizedBox.shrink(),
                          SizedBox(height: 2.h),
                          InitialTypeHelper.type == 2 &&
                                  currentLoadsScreenController
                                          .individualProfileResponse
                                          .body
                                          ?.vehicleInformation
                                          ?.truckMcDot
                                          ?.isEmpty ==
                                      true
                              ? const SizedBox.shrink()
                              : InitialTypeHelper.type == 2 &&
                                      currentLoadsScreenController
                                              .individualProfileResponse
                                              .body
                                              ?.vehicleInformation
                                              ?.truckMcDot ==
                                          null
                                  ? GestureDetector(
                                      onTap: () {
                                        Get.toNamed(Routes.ADD_DOCUMENTS_SCREEN,
                                            arguments:
                                                currentLoadsScreenController
                                                    .individualProfileResponse);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 1.4.h, horizontal: 4.w),
                                        decoration: BoxDecoration(
                                            color: HexColor("F2622A")
                                                .withOpacity(0.10),
                                            borderRadius:
                                                BorderRadius.circular(2.w)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.info_outline,
                                                  size: 2.6.h,
                                                  color: HexColor("F2622A"),
                                                ),
                                                SizedBox(
                                                  width: 2.w,
                                                ),
                                                TextWidget(
                                                  text:
                                                      "Firstly add your document to get a job",
                                                  size: 9.sp,
                                                  bold: FontWeight.w500,
                                                  color: HexColor("F2622A"),
                                                ),
                                              ],
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios,
                                              size: 2.h,
                                              color: HexColor("F2622A"),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                          InitialTypeHelper.type == 2 &&
                                  currentLoadsScreenController
                                          .individualProfileResponse
                                          .body
                                          ?.vehicleInformation
                                          ?.truckMcDot
                                          ?.isEmpty ==
                                      true
                              ? SizedBox(height: 2.h)
                              : InitialTypeHelper.type == 2 &&
                                      currentLoadsScreenController
                                              .individualProfileResponse
                                              .body
                                              ?.vehicleInformation
                                              ?.truckMcDot ==
                                          null
                                  ? SizedBox(height: 2.h)
                                  : const SizedBox.shrink(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                text: "Current Load",
                                size: 14.sp,
                                bold: FontWeight.w600,
                                color: blackColor,
                              ),
                              currentLoadsScreenController
                                              .getCurrentLoadsResponse
                                              .body
                                              ?.isEmpty ==
                                          true ||
                                      currentLoadsScreenController
                                              .getCurrentLoadsResponse
                                              .body
                                              ?.length ==
                                          1 ||
                                      InitialTypeHelper.type == 2 ||
                                      InitialTypeHelper.type == 4
                                  ? const SizedBox.shrink()
                                  : GestureDetector(
                                      onTap: () {
                                        Get.toNamed(
                                            Routes.SEE_ALL_CURRENT_LOADS);
                                      },
                                      child: TextWidget(
                                        text: "View all",
                                        size: 12.sp,
                                        bold: FontWeight.w500,
                                        color: primaryBlueColor,
                                      ),
                                    )
                            ],
                          ),
                          currentLoadsScreenController
                                      .getCurrentLoadsResponse.body?.isEmpty ==
                                  true
                              ? const SizedBox.shrink()
                              : SizedBox(height: 1.6.h),
                          currentLoadsScreenController
                                      .getCurrentLoadsResponse.body?.isEmpty ==
                                  true
                              ? Padding(
                                  padding: EdgeInsets.only(top: 4.h),
                                  child: Center(
                                      child: Image.asset(
                                    "assets/images/no_job.png",
                                    height: 30.h,
                                  )),
                                )
                              : CarouselSlider(
                                  carouselController:
                                      currentLoadsScreenController
                                          .carouselController,
                                  options: CarouselOptions(
                                    initialPage: currentLoadsScreenController
                                        .currentIndex,
                                    onPageChanged: (int index, reason) {
                                      currentLoadsScreenController
                                          .currentIndex = index;
                                      currentLoadsScreenController.update();
                                      print("INDEX:::$index REASON::$reason");
                                    },
                                    height: 34.h,
                                    viewportFraction: 1,
                                    scrollPhysics: InitialTypeHelper.type ==
                                                2 ||
                                            InitialTypeHelper.type == 4
                                        ? const NeverScrollableScrollPhysics()
                                        : const AlwaysScrollableScrollPhysics(),
                                    enableInfiniteScroll: false,
                                    scrollDirection: Axis.horizontal,
                                  ),
                                  items: [
                                      for (var i = 0;
                                          (currentLoadsScreenController
                                                          .getCurrentLoadsResponse
                                                          .body
                                                          ?.length ??
                                                      0) <=
                                                  3
                                              ? i <
                                                  (currentLoadsScreenController
                                                          .getCurrentLoadsResponse
                                                          .body
                                                          ?.length ??
                                                      0)
                                              : i < 3;
                                          i++)
                                        Card(
                                          elevation: 0.4.w,
                                          child: Container(
                                            width: double.maxFinite,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(2.w),
                                            ),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                  "assets/images/currentLoadMap.png",
                                                  height: 16.h,
                                                  width: double.maxFinite,
                                                  fit: BoxFit.fill,
                                                ),
                                                Container(
                                                  width: double.maxFinite,
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 4.w,
                                                      vertical: 2.h),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            "assets/images/direction.svg",
                                                            height: 9.h,
                                                          ),
                                                          SizedBox(
                                                            width: 2.w,
                                                          ),
                                                          Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              SizedBox(
                                                                width: 44.w,
                                                                child:
                                                                    SingleChildScrollView(
                                                                  scrollDirection:
                                                                      Axis.horizontal,
                                                                  child:
                                                                      TextWidget(
                                                                    text: currentLoadsScreenController
                                                                            .getCurrentLoadsResponse
                                                                            .body?[i]
                                                                            .pickupAddress ??
                                                                        "",
                                                                    size: 11.sp,
                                                                    bold: FontWeight
                                                                        .normal,
                                                                    color:
                                                                        blackColor,
                                                                  ),
                                                                ),
                                                              ),
                                                              TextWidget(
                                                                text: currentLoadsScreenController
                                                                        .getCurrentLoadsResponse
                                                                        .body?[
                                                                            i]
                                                                        .pickupDate ??
                                                                    "",
                                                                size: 10.sp,
                                                                bold: FontWeight
                                                                    .normal,
                                                                color:
                                                                    subTextColor,
                                                              ),
                                                              SizedBox(
                                                                height: 1.h,
                                                              ),
                                                              SizedBox(
                                                                width: 44.w,
                                                                child:
                                                                    SingleChildScrollView(
                                                                  scrollDirection:
                                                                      Axis.horizontal,
                                                                  child:
                                                                      TextWidget(
                                                                    text: currentLoadsScreenController
                                                                            .getCurrentLoadsResponse
                                                                            .body?[i]
                                                                            .dropAddress ??
                                                                        "",
                                                                    size: 11.sp,
                                                                    bold: FontWeight
                                                                        .normal,
                                                                    color:
                                                                        blackColor,
                                                                  ),
                                                                ),
                                                              ),
                                                              TextWidget(
                                                                text: currentLoadsScreenController
                                                                        .getCurrentLoadsResponse
                                                                        .body?[
                                                                            i]
                                                                        .dropDate ??
                                                                    "",
                                                                size: 10.sp,
                                                                bold: FontWeight
                                                                    .normal,
                                                                color:
                                                                    subTextColor,
                                                              ),
                                                            ],
                                                          )
                                                        ],
                                                      ),
                                                      Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .end,
                                                        children: [
                                                          TextWidget(
                                                            text:
                                                                "${currentLoadsScreenController.getCurrentLoadsResponse.body?[i].currencySymbol ?? ""} ${currentLoadsScreenController.getCurrentLoadsResponse.body?[i].price ?? ""}",
                                                            size: 15.sp,
                                                            bold:
                                                                FontWeight.bold,
                                                            color:
                                                                primaryBlueColor,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                          SizedBox(
                                                            height: 2.8.h,
                                                          ),
                                                          GestureDetector(
                                                            onTap: () {
                                                              Get.toNamed(
                                                                      Routes
                                                                          .LOAD_DETAIL_SCREEN,
                                                                      arguments: currentLoadsScreenController
                                                                          .getCurrentLoadsResponse
                                                                          .body?[
                                                                              i]
                                                                          .id)
                                                                  ?.then(
                                                                      (value) {
                                                                currentLoadsScreenController
                                                                    .getCurrentLoadsApi();
                                                              });
                                                            },
                                                            child: Container(
                                                              height: 3.5.h,
                                                              width: 24.w,
                                                              decoration: BoxDecoration(
                                                                  color:
                                                                      primaryBlueColor,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              2.w)),
                                                              child: Center(
                                                                child:
                                                                    TextWidget(
                                                                  text: "View",
                                                                  size: 12.sp,
                                                                  bold: FontWeight
                                                                      .normal,
                                                                  color:
                                                                      whiteColor,
                                                                ),
                                                              ),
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
                                        ),
                                    ]),
                          currentLoadsScreenController.getCurrentLoadsResponse
                                          .body?.isEmpty ==
                                      true ||
                                  currentLoadsScreenController
                                          .getCurrentLoadsResponse
                                          .body
                                          ?.length ==
                                      1 ||
                                  InitialTypeHelper.type == 2 ||
                                  InitialTypeHelper.type == 4
                              ? const SizedBox.shrink()
                              : SizedBox(height: 1.h),
                          currentLoadsScreenController.getCurrentLoadsResponse
                                          .body?.isEmpty ==
                                      true ||
                                  currentLoadsScreenController
                                          .getCurrentLoadsResponse
                                          .body
                                          ?.length ==
                                      1 ||
                                  InitialTypeHelper.type == 2 ||
                                  InitialTypeHelper.type == 4
                              ? const SizedBox.shrink()
                              : Container(
                                  height: 2.h,
                                  alignment: Alignment.center,
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemCount: currentLoadsScreenController
                                              .getCurrentLoadsResponse
                                              .body
                                              ?.length ??
                                          0,
                                      itemBuilder: (context, i) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 1.w),
                                          child: Container(
                                            width: 2.6.w,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color:
                                                    currentLoadsScreenController
                                                                .currentIndex ==
                                                            i
                                                        ? primaryBlueColor
                                                        : primaryBlueColor
                                                            .withOpacity(0.1)),
                                          ),
                                        );
                                      }),
                                ),
                          SizedBox(height: 2.h),
                          InitialTypeHelper.type == 4
                              ? const SizedBox.shrink()
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    currentLoadsScreenController
                                                .getOffersResponse
                                                .body
                                                ?.isEmpty ==
                                            true
                                        ? const SizedBox.shrink()
                                        : TextWidget(
                                            text: "Offers",
                                            size: 14.sp,
                                            bold: FontWeight.w600,
                                            color: blackColor,
                                          ),
                                    SizedBox(
                                      height: 0.6.h,
                                    ),
                                    currentLoadsScreenController
                                                .getOffersResponse
                                                .body
                                                ?.isEmpty ==
                                            true
                                        ? const SizedBox.shrink()
                                        : SizedBox(
                                            height: 17.h,
                                            child: CarouselSlider.builder(
                                              itemCount:
                                                  currentLoadsScreenController
                                                          .getOffersResponse
                                                          .body
                                                          ?.length ??
                                                      0,
                                              itemBuilder:
                                                  (context, index, realIndex) {
                                                print(
                                                    "length:::::${currentLoadsScreenController.getOffersResponse.body?.length}");
                                                return GestureDetector(
                                                  onTap: () async {
                                                    if (currentLoadsScreenController
                                                            .getOffersResponse
                                                            .body?[index]
                                                            .url !=
                                                        null) {
                                                      await launchUrl(Uri.parse(
                                                          currentLoadsScreenController
                                                                  .getOffersResponse
                                                                  .body?[index]
                                                                  .url ??
                                                              ""));
                                                    }
                                                  },
                                                  child: Container(
                                                    height: 17.h,
                                                    width: 70.w,
                                                    margin:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 1.w),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              2.w),
                                                      child: Image.network(
                                                        currentLoadsScreenController
                                                                .getOffersResponse
                                                                .body?[index]
                                                                .imageUrl ??
                                                            "",
                                                        fit: BoxFit.fill,
                                                        loadingBuilder:
                                                            (BuildContext
                                                                    context,
                                                                Widget child,
                                                                ImageChunkEvent?
                                                                    loadingProgress) {
                                                          if (loadingProgress ==
                                                              null) {
                                                            return child;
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
                                                                height: 17.h,
                                                                width: 70.w,
                                                                decoration: const BoxDecoration(
                                                                    color: Colors
                                                                        .white),
                                                              ),
                                                            );
                                                          }
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                              options: CarouselOptions(
                                                height: 16.h,
                                                viewportFraction: 0.8,
                                                enlargeCenterPage: true,
                                                autoPlayInterval:
                                                    const Duration(seconds: 30),
                                                autoPlay: true,
                                              ),
                                            ),
                                          ),
                                    SizedBox(height: 2.h),
                                  ],
                                ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                text: "Earnings",
                                size: 14.sp,
                                bold: FontWeight.w600,
                                color: blackColor,
                              ),
                              DropdownButtonHideUnderline(
                                child: DropdownButton2<int>(
                                  isExpanded: true,
                                  hint: TextWidget(
                                    text: currentLoadsScreenController
                                        .selectedEarningsYear
                                        .toString(),
                                    size: 10.sp,
                                    bold: FontWeight.bold,
                                    color: whiteColor,
                                  ),
                                  items: currentLoadsScreenController.years
                                      .map((int item) => DropdownMenuItem<int>(
                                            value: item,
                                            child: TextWidget(
                                              text: item.toString(),
                                              size: 10.sp,
                                              bold: FontWeight.bold,
                                              color: whiteColor,
                                            ),
                                          ))
                                      .toList(),
                                  value: currentLoadsScreenController
                                      .selectedEarningsYear,
                                  onChanged: (int? value) {
                                    currentLoadsScreenController
                                        .selectedEarningsYear = value!;
                                    currentLoadsScreenController.getEarningsApi(
                                        currentLoadsScreenController
                                            .selectedEarningsYear);
                                    currentLoadsScreenController.update();
                                  },
                                  buttonStyleData: ButtonStyleData(
                                    height: 3.8.h,
                                    width: 22.w,
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 2.w),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2.w),
                                      color: HexColor("#FF6801"),
                                    ),
                                  ),
                                  iconStyleData: IconStyleData(
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                    ),
                                    iconSize: 2.6.h,
                                    iconEnabledColor: Colors.white,
                                    iconDisabledColor: Colors.white,
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    maxHeight: 22.h,
                                    width: 38.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: HexColor("#FF6801"),
                                    ),
                                    offset: const Offset(-20, 0),
                                    scrollbarTheme: ScrollbarThemeData(
                                      radius: Radius.circular(2.w),
                                      thickness:
                                          WidgetStateProperty.all<double>(6),
                                      thumbVisibility:
                                          WidgetStateProperty.all<bool>(true),
                                    ),
                                  ),
                                  menuItemStyleData: const MenuItemStyleData(
                                    height: 40,
                                    padding:
                                        EdgeInsets.only(left: 14, right: 14),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          AspectRatio(
                            aspectRatio: 1.5,
                            child: BarChart(
                              BarChartData(
                                maxY: 10000000,
                                alignment: BarChartAlignment.spaceEvenly,
                                groupsSpace: 0.7,
                                gridData: const FlGridData(show: false),
                                titlesData: FlTitlesData(
                                  leftTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 20, // adjust as needed
                                    getTitlesWidget:
                                        (double value, TitleMeta meta) {
                                      // Convert the y-axis values to strings (e.g., 1k, 2k)
                                      return Text(
                                        '${(value / 1000000).toInt()}M',
                                        style: TextStyle(
                                            color: Colors
                                                .black, // adjust text color as needed
                                            fontWeight: FontWeight.normal,
                                            fontSize: 6.sp),
                                      );
                                    },
                                  )),
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      reservedSize: 60, // adjust as needed
                                      getTitlesWidget:
                                          (double value, TitleMeta meta) {
                                        // Convert the x-axis values to month names
                                        List<String> months = [
                                          'Jan',
                                          'Feb',
                                          'Mar',
                                          'Apr',
                                          'May',
                                          'Jun',
                                          'Jul',
                                          'Aug',
                                          'Sep',
                                          'Oct',
                                          'Nov',
                                          'Dec'
                                        ];
                                        return Text(
                                          months[value.toInt()], // Adjust index
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 7.sp,
                                            fontWeight: FontWeight.normal,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  rightTitles: const AxisTitles(
                                      sideTitles:
                                          SideTitles(showTitles: false)),
                                  topTitles: const AxisTitles(
                                      sideTitles:
                                          SideTitles(showTitles: false)),
                                ),
                                borderData: FlBorderData(
                                  show: false,
                                ),
                                barGroups:
                                    currentLoadsScreenController.getBarGroups(),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                text: "Analytics",
                                size: 14.sp,
                                bold: FontWeight.w600,
                                color: blackColor,
                              ),
                              Row(
                                children: [
                                  DropdownButtonHideUnderline(
                                    child: DropdownButton2<String>(
                                      isExpanded: true,
                                      hint: TextWidget(
                                        text: currentLoadsScreenController
                                                .selectedMonth ??
                                            "",
                                        size: 10.sp,
                                        bold: FontWeight.bold,
                                        color: whiteColor,
                                      ),
                                      items: currentLoadsScreenController.months
                                          .map((String item) =>
                                              DropdownMenuItem<String>(
                                                value: item,
                                                child: TextWidget(
                                                  text: item,
                                                  size: 10.sp,
                                                  bold: FontWeight.bold,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  color: whiteColor,
                                                ),
                                              ))
                                          .toList(),
                                      value: currentLoadsScreenController
                                          .selectedMonth,
                                      onChanged: (String? value) {
                                        currentLoadsScreenController
                                            .selectedMonth = value!;
                                        print(
                                            'Selected Month Value for API: ${currentLoadsScreenController.monthValues[currentLoadsScreenController.selectedMonth]}');
                                        print(
                                            'Selected Month Value for API: ${currentLoadsScreenController.selectedYear}');
                                        currentLoadsScreenController
                                            .getAnalyticsApi(
                                                currentLoadsScreenController
                                                        .monthValues[
                                                    currentLoadsScreenController
                                                        .selectedMonth]!,
                                                currentLoadsScreenController
                                                    .selectedYear);

                                        currentLoadsScreenController.update();
                                      },
                                      buttonStyleData: ButtonStyleData(
                                        height: 3.8.h,
                                        width: 24.w,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 2.w),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(2.w),
                                          color: primaryBlueColor,
                                        ),
                                      ),
                                      iconStyleData: IconStyleData(
                                        icon: const Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                        ),
                                        iconSize: 2.6.h,
                                        iconEnabledColor: Colors.white,
                                        iconDisabledColor: Colors.white,
                                      ),
                                      dropdownStyleData: DropdownStyleData(
                                        maxHeight: 22.h,
                                        width: 38.w,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          color: primaryBlueColor,
                                        ),
                                        offset: const Offset(-20, 0),
                                        scrollbarTheme: ScrollbarThemeData(
                                          radius: Radius.circular(2.w),
                                          thickness:
                                              WidgetStateProperty.all<double>(
                                                  6),
                                          thumbVisibility:
                                              WidgetStateProperty.all<bool>(
                                                  true),
                                        ),
                                      ),
                                      menuItemStyleData:
                                          const MenuItemStyleData(
                                        height: 40,
                                        padding: EdgeInsets.only(
                                            left: 14, right: 14),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 2.w,
                                  ),
                                  DropdownButtonHideUnderline(
                                    child: DropdownButton2<int>(
                                      isExpanded: true,
                                      hint: TextWidget(
                                        text: currentLoadsScreenController
                                            .selectedYear
                                            .toString(),
                                        size: 10.sp,
                                        bold: FontWeight.bold,
                                        color: whiteColor,
                                      ),
                                      items: currentLoadsScreenController.years
                                          .map((int item) =>
                                              DropdownMenuItem<int>(
                                                value: item,
                                                child: TextWidget(
                                                  text: item.toString(),
                                                  size: 10.sp,
                                                  bold: FontWeight.bold,
                                                  color: whiteColor,
                                                ),
                                              ))
                                          .toList(),
                                      value: currentLoadsScreenController
                                          .selectedYear,
                                      onChanged: (int? value) {
                                        currentLoadsScreenController
                                            .selectedYear = value!;
                                        print(
                                            'Selected Year Value for API: ${currentLoadsScreenController.selectedYear}');
                                        currentLoadsScreenController
                                            .getAnalyticsApi(
                                                currentLoadsScreenController
                                                        .monthValues[
                                                    currentLoadsScreenController
                                                        .selectedMonth]!,
                                                currentLoadsScreenController
                                                    .selectedYear);
                                        currentLoadsScreenController.update();
                                      },
                                      buttonStyleData: ButtonStyleData(
                                        height: 3.8.h,
                                        width: 24.w,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 2.w),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(2.w),
                                          color: primaryBlueColor,
                                        ),
                                      ),
                                      iconStyleData: IconStyleData(
                                        icon: const Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                        ),
                                        iconSize: 2.6.h,
                                        iconEnabledColor: Colors.white,
                                        iconDisabledColor: Colors.white,
                                      ),
                                      dropdownStyleData: DropdownStyleData(
                                        maxHeight: 22.h,
                                        width: 38.w,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          color: primaryBlueColor,
                                        ),
                                        offset: const Offset(-20, 0),
                                        scrollbarTheme: ScrollbarThemeData(
                                          radius: Radius.circular(2.w),
                                          thickness:
                                              WidgetStateProperty.all<double>(
                                                  6),
                                          thumbVisibility:
                                              WidgetStateProperty.all<bool>(
                                                  true),
                                        ),
                                      ),
                                      menuItemStyleData:
                                          const MenuItemStyleData(
                                        height: 40,
                                        padding: EdgeInsets.only(
                                            left: 14, right: 14),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              Container(
                                width: 45.w,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 4.w, vertical: 1.h),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(2.w),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          HexColor("#00000").withOpacity(0.05),
                                      spreadRadius: 1,
                                      blurRadius: 10,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Image.asset(
                                          "assets/images/totalEarnings.png",
                                          height: 5.h,
                                        ),
                                        Container(
                                          height: 6.h,
                                          width: 22.w,
                                          padding: EdgeInsets.symmetric(
                                              vertical: 0.5.h, horizontal: 1.w),
                                          decoration: BoxDecoration(
                                              color: HexColor("#B0B0B0")
                                                  .withOpacity(0.2),
                                              borderRadius:
                                                  BorderRadius.circular(2.w)),
                                          // child: SvgPicture.asset("assets/images/upwardLineChart.svg"),
                                          child: currentLoadsScreenController
                                                      .getAnalyticsResponse
                                                      .body
                                                      ?.totalEarnings !=
                                                  null
                                              ? SvgPicture.asset(
                                                  "assets/images/upwardLineChart.svg")
                                              : Container(
                                                  margin: EdgeInsets.only(
                                                      left: 1.w,
                                                      right: 1.w,
                                                      top: 4.h,
                                                      bottom: 0.9.h),
                                                  color: Colors.black
                                                      .withOpacity(0.60),
                                                ),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: 1.h,
                                    ),
                                    TextWidget(
                                      text: "Total Earnings",
                                      size: 10.sp,
                                      bold: FontWeight.normal,
                                      color: subTextColor,
                                    ),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text:
                                              "₦ ${currentLoadsScreenController.getAnalyticsResponse.body?.totalEarnings != null ? currentLoadsScreenController.getAnalyticsResponse.body?.totalEarnings?.totalEarnings ?? "00" : "00"}",
                                          size: 16.sp,
                                          bold: FontWeight.w700,
                                          color: Colors.black,
                                        ),

                                        // Padding(
                                        //   padding:  EdgeInsets.only(bottom: 0.2.h),
                                        //   child: TextWidget(
                                        //     text: ".00",
                                        //     size: 12.sp,
                                        //     bold: FontWeight.w500,
                                        //     color:Colors.black,
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 45.w,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 4.w, vertical: 1.h),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(2.w),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          HexColor("#00000").withOpacity(0.05),
                                      spreadRadius: 1,
                                      blurRadius: 10,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Image.asset(
                                          "assets/images/totalEarnings.png",
                                          height: 5.h,
                                        ),
                                        Container(
                                            height: 6.h,
                                            width: 22.w,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 0.5.h,
                                                horizontal: 1.w),
                                            decoration: BoxDecoration(
                                                color: HexColor("#B0B0B0")
                                                    .withOpacity(0.2),
                                                borderRadius:
                                                    BorderRadius.circular(2.w)),
                                            // child: SvgPicture.asset("assets/images/earningsDown.svg"),
                                            child: currentLoadsScreenController
                                                        .getAnalyticsResponse
                                                        .body
                                                        ?.totalJobs
                                                        ?.totalJobs ==
                                                    0
                                                ? Container(
                                                    margin: EdgeInsets.only(
                                                        left: 1.w,
                                                        right: 1.w,
                                                        top: 4.h,
                                                        bottom: 0.9.h),
                                                    color: Colors.black
                                                        .withOpacity(0.60),
                                                  )
                                                :
                                                // SvgPicture.asset("assets/images/earningsDown.svg")
                                                SvgPicture.asset(
                                                    "assets/images/upwardLineChart.svg"))
                                      ],
                                    ),
                                    SizedBox(
                                      height: 1.h,
                                    ),
                                    TextWidget(
                                      text: "Total Jobs",
                                      size: 10.sp,
                                      bold: FontWeight.normal,
                                      color: subTextColor,
                                    ),
                                    TextWidget(
                                      text:
                                          "${currentLoadsScreenController.getAnalyticsResponse.body?.totalJobs == null ? "0" : currentLoadsScreenController.getAnalyticsResponse.body?.totalJobs?.totalJobs ?? "0"}",
                                      size: 16.sp,
                                      bold: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h)
                        ],
                      ),
          ),
        );
      },
    );
  }
}
