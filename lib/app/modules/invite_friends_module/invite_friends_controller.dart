import 'dart:io';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../home_screen_module/home_screen_controller.dart';

class InviteFriendsController extends GetxController {
  final HomeScreenController homeScreenController =
      Get.put<HomeScreenController>(HomeScreenController());

  inviteFriends(String number) async {
    Uri sms = Uri.parse(
        'sms:$number?body=${'Looking for reliable cargo delivery? Try Cargopas! It’s fast, easy, and efficient. Get it here: ${Platform.isAndroid ? 'https://play.google.com/store/apps/details?id=com.cargopas.driver.app&pcampaignid=web_share' : 'https://apps.apple.com/in/app/cargopas-driver/id6480435208'}'}');
    if (await launchUrl(sms)) {
      //app opened
    } else {
      //app is not opened
    }
  }
}
