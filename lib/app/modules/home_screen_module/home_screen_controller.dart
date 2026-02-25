import 'dart:developer';
import 'package:app_settings/app_settings.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:cargopas_driver_v1/app/modules/chat_screen_module/chat_screen_controller.dart';
import 'package:cargopas_driver_v1/app/modules/chat_screen_module/chat_screen_page.dart';
import 'package:cargopas_driver_v1/app/modules/current_loads_screen_module/current_loads_screen_page.dart';
import 'package:cargopas_driver_v1/app/modules/my_loads_screen_module/my_loads_screen_page.dart';
import 'package:cargopas_driver_v1/app/modules/profile_screen_module/profile_screen_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:socket_io_client/socket_io_client.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/chatHistory/chat_history_response.dart' as chat;
import '../../api_models/companyProfile_model/CompanyProfileResponse.dart';
import '../../api_models/individualProfile_model/IndividualProfileResponse.dart';
import 'dart:async';
import '../../api_models/inviteFriends_model/InviteFreindsRequest.dart';
import '../../api_models/inviteFriends_model/InviteFriendsResponse.dart' as inv;
import 'package:flutter_contacts/flutter_contacts.dart' as contacts;

class HomeScreenController extends GetxController {
  final ChatScreenController chatScreenController =
      Get.put<ChatScreenController>(ChatScreenController());
  int currentIndex = 0;
  List widgetOptions = <Widget>[
    CurrentLoadsScreenPage(),
    MyLoadsScreenPage(),
    ChatScreenPage(),
    ProfileScreenPage(),
  ];
  //getDetailApi
  IndividualProfileResponse individualProfileResponse =
      IndividualProfileResponse();
  CompanyProfileResponse companyProfileResponse = CompanyProfileResponse();
  bool isLoading = false;
  chat.ChatHistoryResponse chatHistoryResponse = chat.ChatHistoryResponse();
  List<chat.Body> refinedList = [];
  Socket? socket;
  var arg = Get.arguments;
  bool permissionDenied = false;
  List<inv.Body> refinedListInv = [];
  inv.InviteFriendsResponse inviteFriendsResponse = inv.InviteFriendsResponse();

  @override
  void onInit() async {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);
    arg == true ? currentIndex = 3 : 0;
    chatSocket();
    chatHistoryApi();
    getMyDetailsApi();
    determinePosition();
    fetchContacts();
    super.onInit();
  }

  void fetchContacts() async {
  bool granted = await contacts.FlutterContacts.requestPermission();
  if (!granted) {
    permissionDenied = true;
    update();
    return;
  }

  List<contacts.Contact> contactsList = await contacts.FlutterContacts.getContacts(withProperties: true);

  if (contactsList.isEmpty) return;

  InviteFriendsRequest inviteFriendsRequest = InviteFriendsRequest(contacts: []);

  for (var contact in contactsList) {
    if (contact.displayName.isNotEmpty && contact.phones.isNotEmpty) {
      final phone = contact.phones.first.number;
      inviteFriendsRequest.contacts?.add(
        Contacts(name: contact.displayName, phoneNo: phone),
      );
    }
  }

  update();
  await inviteFriendsApi(inviteFriendsRequest);
}


  Future<void> inviteFriendsApi(InviteFriendsRequest request) async {
    try {
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.friendsList, request.toJson());
      print("response---->>>${response.toString()}");
      inviteFriendsResponse =
          inv.InviteFriendsResponse.fromJson(response!.data);
      if (inviteFriendsResponse.code == 200) {
        refinedListInv.clear();
        refinedListInv.addAll(inviteFriendsResponse.body ?? []);
        print("Invited");
        isLoading = false;
        update();
      } else {
        isLoading = false;
        update();
      }
    } catch (e) {
      Timer(const Duration(seconds: 1), () {
        isLoading = false;
        update();
      });
      // Handle errors appropriately000
    }
  }

  var formattedRatings = 0;
  Future<void> getMyDetailsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.userProfile);
    individualProfileResponse =
        IndividualProfileResponse.fromJson(response!.data);
    companyProfileResponse = CompanyProfileResponse.fromJson(response.data);
    log("getIndividualDriver::::${individualProfileResponse.toJson()}");
    log("getCompany::::${individualProfileResponse.toJson()}");
    if (individualProfileResponse.code == 200) {
      var ratings = individualProfileResponse.body?.ratings ?? 0.0;
      formattedRatings = ratings.toInt();

      chatMessagesEmit(individualProfileResponse.body?.id.toString() ?? "");
      print("SUCCESS");
    }
    if (companyProfileResponse.code == 200) {
      var ratings = companyProfileResponse.body?.ratings ?? 0.0;
      formattedRatings = ratings.toInt();

      chatMessagesEmit(individualProfileResponse.body?.id.toString() ?? "");
      print("SUCCESS");
    }
    update();
  }

  void chatSocket() async {
    socket = io("http://45.33.118.219:4371", <String, dynamic>{
      'autoConnect': true,
      'transports': ['websocket'],
    });
    socket?.connect();
    socket?.onConnect((_) {
      print('New Connection established');
      print("New connection status ${socket?.connected}");
      update();
    });
    socket?.onConnectError((err) => print(err));
    socket?.onError((err) => print(err));
  }

  void chatMessagesEmit(String userId) {
    socket?.on("refreshListing$userId", (data) async {
      print("refreshListingEmit----->>>$data");
      chatHistoryApi();
      update();
    });
  }

  chatHistoryApi() async {
    isLoading = true;
    update();
    var response = await DioClient.get().dioGetMethod(ApiUrl.chatHistory);
    print("response--->${response.toString()}");
    chatHistoryResponse = chat.ChatHistoryResponse.fromJson(response!.data);
    if (chatHistoryResponse.code == 200) {
      chatHistoryResponse.body = chatHistoryResponse.body?.reversed.toList();
      chatHistoryResponse.body?.removeWhere((element) =>
          element.lastMessage == null ||
          element.lastMessage?.message == "" ||
          element.lastMessage?.message == null);
      refinedList.clear();
      refinedList.addAll(chatHistoryResponse.body ?? []);
      isLoading = false;
      chatScreenController.update();
      print("message list printed");
    } else {
      DioClient.get().toast(chatHistoryResponse.message.toString());
      isLoading = false;
    }
    update();
  }

  Future<void> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      AppSettings.openAppSettings(type: AppSettingsType.location);
      return Future.error('Location services are disabled.');
    } else {
      print("access");

      // Check the location permission status
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          AppSettings.openAppSettings(type: AppSettingsType.location);
          return Future.error('Location permissions are denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        AppSettings.openAppSettings(type: AppSettingsType.location);
        return Future.error(
            'Location permissions are permanently denied, we cannot request permissions.');
      }

      Position position;
      try {
        // Get the current position
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
      } catch (e) {
        // Handle any errors that occurred while getting the position
        print("Error getting position: $e");
        return Future.error('Error getting position: $e');
      }

      // Successfully obtained the position
      getAddressFromLatLng(position);
    }
  }

  Future<void> getAddressFromLatLng(Position determinePositions) async {
    if (kDebugMode) {
      print(
          "getAddressFromLatLng--->> ${determinePositions.latitude} ${determinePositions.longitude}");
      print(
          "getstatic--->> ${InitialTypeHelper.initialLat} ${InitialTypeHelper.initialLng}");
    }

    List<Placemark> placemarks;
    try {
      placemarks = await placemarkFromCoordinates(
          determinePositions.latitude, determinePositions.longitude);
    } catch (e) {
      debugPrint("Error getting placemarks: $e");
      return Future.error('Error getting placemarks: $e');
    }

    if (placemarks.isEmpty) {
      return Future.error('No placemarks found for the provided coordinates.');
    }

    Placemark place = placemarks[0];
    String currentAddress = place.country.toString();

    if (kDebugMode) {
      print("our location $currentAddress");
    }

    if (currentAddress.isNotEmpty) {
      InitialTypeHelper.currentPosition =
          LatLng(determinePositions.latitude, determinePositions.longitude);
      var getPref = await PreferenceManager.get().getAccessToken();
      print("PREF:::$getPref");
      update();
    } else {
      determinePosition();
    }
  }
}
