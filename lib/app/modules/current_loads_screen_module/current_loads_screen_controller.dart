import 'dart:developer';
import 'package:cargopas_driver_v1/app/api_models/getAnalytics_model/GetAnalyticsResponse.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/api_url_collection.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/hex_color.dart';
import '../../api_models/companyProfile_model/CompanyProfileResponse.dart';
import '../../api_models/getEarnings_model/GetEarningsResponse.dart';
import '../../api_models/individualProfile_model/IndividualProfileResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/getCurrentLoads_model/GetCurrentLoadsResponse.dart';
import '../../api_models/offers_model/GetOffersResponse.dart';
import '../../theme/app_colors.dart';

class CurrentLoadsScreenController extends GetxController {
  CarouselSliderController carouselController = CarouselSliderController();
  String? selectedMonth;
  @override
  void onInit() {
    getMyDetailsApi();
    getCurrentLoadsApi();
    getOffersApi();
    DateTime currentDate = DateTime.now();
    // Format the current date to get the month
    selectedMonth = DateFormat('MMMM').format(currentDate);
    getEarningsApi(selectedEarningsYear);
    getAnalyticsApi(monthValues[selectedMonth]!, selectedYear);
    super.onInit();
  }

  //getDetailApi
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
      print("Current Screen Controller Api Hit");
    }
    update();
  }

  int currentIndex = 0;

  GetCurrentLoadsResponse getCurrentLoadsResponse = GetCurrentLoadsResponse();

  Future getCurrentLoadsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.currentLoad);
    getCurrentLoadsResponse = GetCurrentLoadsResponse.fromJson(response!.data);
    if (getCurrentLoadsResponse.code == 200) {
      print("getMyLoads::::${getCurrentLoadsResponse.toJson()}");
    }
    update();
  }

  //getDetailApi
  GetOffersResponse getOffersResponse = GetOffersResponse();

  Future<void> getOffersApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.offersList);
    getOffersResponse = GetOffersResponse.fromJson(response!.data);
    log("getOffersResponse::::${getOffersResponse.toJson()}");
    if (getOffersResponse.code == 200) {
      print("SUCCESS");
    }
    update();
  }

  GetAnalyticsResponse getAnalyticsResponse = GetAnalyticsResponse();

  Future getAnalyticsApi(int month, int year) async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.analytics}?month=$month&year=$year");
    getAnalyticsResponse = GetAnalyticsResponse.fromJson(response!.data);
    if (getAnalyticsResponse.code == 200) {
      print("getAnalyticsResponse::::${getAnalyticsResponse.toJson()}");
    }
    update();
  }

  List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  Map<String, int> monthValues = {
    'January': 1,
    'February': 2,
    'March': 3,
    'April': 4,
    'May': 5,
    'June': 6,
    'July': 7,
    'August': 8,
    'September': 9,
    'October': 10,
    'November': 11,
    'December': 12,
  };
  // List of years
  List<int> years = List.generate(11, (index) => DateTime.now().year + index);

  // Selected year
  int selectedYear = DateTime.now().year;
  int selectedEarningsYear = DateTime.now().year;

  GetEarningsResponse getEarningsResponse = GetEarningsResponse();

  Future getEarningsApi(int year) async {
    var response =
        await DioClient.get().dioGetMethod("${ApiUrl.earnings}?year=$year");
    getEarningsResponse = GetEarningsResponse.fromJson(response!.data);
    if (getEarningsResponse.code == 200) {
      barChartValues.clear();
      getEarningsResponse.body?.forEach((element) {
        barChartValues.add(double.parse(element.totalEarnings.toString()));
      });
      print("getEarningsResponse::::${getEarningsResponse.toJson()}");
      update();
    }
    update();
  }

  final List<double> barChartValues = [];

  List<BarChartGroupData> getBarGroups() {
    List<BarChartGroupData> barGroups = [];

    for (int i = 0; i < barChartValues.length; i++) {
      double earningsValue = barChartValues[i] == 0 ? 0.0 : barChartValues[i];

      barGroups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              color: barChartValues[i] == 0
                  ? HexColor("#F8F8F8")
                  : primaryBlueColor,
              width: 5.w,
              borderRadius: BorderRadius.circular(1.w),
              toY: earningsValue,
            ),
          ],
        ),
      );
    }

    return barGroups;
  }
}
