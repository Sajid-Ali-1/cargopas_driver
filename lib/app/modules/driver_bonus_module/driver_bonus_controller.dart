import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import 'package:cargopas_driver_v1/app/api_models/driver_bonus_model/driver_bonus_request_model.dart';
import 'package:cargopas_driver_v1/app/api_models/driver_bonus_model/driver_bonus_response_model.dart';
import 'package:week_of_year/week_of_year.dart';

class DriverBonusController extends GetxController {
  DriverBonusController({required this.driverId});
  final int driverId;
  bool isBonusClaimed = false;
  late DateTime weekStart;
  late DateTime weekEnd;
  late String claimKey;

  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initBonusState();
  }

  Future<void> _initBonusState() async {
    _calculateCurrentWeekRange();

    final prefs = await SharedPreferences.getInstance();
    claimKey = 'driver_bonus_${driverId}_${_getWeekKey(weekStart)}_claimed';
    print("Generated claim key: $claimKey");

    isBonusClaimed = prefs.getBool(claimKey) ?? false;
    update();
  }

  void _calculateCurrentWeekRange() {
    DateTime now = DateTime.now().toUtc();
    int weekday = now.weekday;

    // Start from Monday
    weekStart = now.subtract(Duration(days: weekday - 1));
    weekStart = DateTime.utc(
        weekStart.year, weekStart.month, weekStart.day); // force start of day

    // End at Sunday 23:59:59
    weekEnd =
        weekStart.add(Duration(days: 6, hours: 23, minutes: 59, seconds: 59));
  }

  String _getWeekKey(DateTime date) {
    int isoWeek = date.weekOfYear; // requires `week_of_year` package
    return '${date.year}_W$isoWeek';
  }

  Future<void> claimBonus() async {
    isLoading.value = true;

    DriverBonusRequestModel requestModel = DriverBonusRequestModel(
      startDate: DateFormat('yyyy-MM-dd').format(weekStart),
      endDate: DateFormat('yyyy-MM-dd').format(weekEnd),
    );

    try {
      var response = await DioClient.get().dioPostMethod(
        ApiUrl.driverBonus,
        requestModel.toJson(),
      );

      DriverBonusResponseModel bonusResponse =
          DriverBonusResponseModel.fromJson(response!.data);

      if (bonusResponse.code == 200 ||
          bonusResponse.message ==
              "Bonus for this week has already been released") {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(claimKey, true);
        isBonusClaimed = true;
        update();
        Get.snackbar("Success", "Bonus successfully claimed!");
      } else {
        Get.snackbar(
            "Error", bonusResponse.message ?? "Failed to claim bonus.");
      }
    } catch (e) {
      print(e);
      Get.snackbar("Error", "An error occurred while claiming the bonus.");
    } finally {
      isLoading.value = false;
    }
  }

  void setTestWeek(int year, int isoWeekNumber) {
    // Get Monday of the ISO week
    final monday = DateTime.utc(year, 1, 4); // Jan 4th is always in week 1
    final daysToAdd = (isoWeekNumber - 1) * 7;
    weekStart = monday
        .subtract(Duration(days: monday.weekday - 1))
        .add(Duration(days: daysToAdd));
    weekEnd = weekStart
        .add(const Duration(days: 6, hours: 23, minutes: 59, seconds: 59));

    claimKey = 'driver_bonus_${driverId}_${_getWeekKey(weekStart)}_claimed';
    print("🔁 [Test Mode] Overridden week to: $claimKey");

    // Reset claim state for testing
    isBonusClaimed = false;
    update();
  }
}
