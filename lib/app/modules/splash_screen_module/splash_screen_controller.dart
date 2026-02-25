import 'dart:async';
import 'package:cargopas_driver_v1/api_collection/preference_keys.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/individualProfile_model/IndividualProfileResponse.dart';
import '../../helper_widgets/initialHelper.dart';
import '../../helper_widgets/notification_api.dart';
import '../../routes/app_pages.dart';

class SplashScreenController extends GetxController {
  IndividualProfileResponse individualProfileResponse =
      IndividualProfileResponse();

  Future<void> getMyDetailsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.userProfile);
    individualProfileResponse =
        IndividualProfileResponse.fromJson(response!.data);
    print("getMyDetailsResponse.code${individualProfileResponse.code}");
    if (individualProfileResponse.code == 200) {
      InitialTypeHelper.type = individualProfileResponse.body?.type;
      InitialTypeHelper.userId = individualProfileResponse.body?.id;
      print("type::::${InitialTypeHelper.type}");
      if (individualProfileResponse.body?.otp_verified == 0) {
        PreferenceManager.get()
            .removeSpecificKey(PreferenceConstants.ACCESS_TOKEN);
        Get.offAllNamed(Routes.LOGIN_SCREEN);
      } else {
        Get.offAllNamed(Routes.HOME_SCREEN);
      }
      print("SUCCESS:::");
    }
    update();
  }

  notificationRequests() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      print('User granted provisional permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  @override
  void onInit() async {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    var pref = await PreferenceManager.get().getAccessToken();
    var isAppAlreadyInstalled =
        await PreferenceManager.get().getMainOnBoardValue();
    print("token---->${await PreferenceManager.get().getAccessToken()}");
    Timer(const Duration(seconds: 3), () {
      if (pref != null) {
        getMyDetailsApi();
      } else if (pref == null && isAppAlreadyInstalled != null) {
        Get.offAllNamed(Routes.LOGIN_SCREEN);
      } else if (pref == null && isAppAlreadyInstalled == null) {
        Get.offNamed(Routes.ONBOARDING_SCREEN);
      } else {
        Get.offAllNamed(Routes.ONBOARDING_SCREEN);
      }
    });
    notificationRequests();
    await FirebaseMessaging.instance.requestPermission();
    await FirebaseMessaging.instance.getInitialMessage();
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');
    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      // onDidReceiveNotificationResponse:
      //     (NotificationResponse notificationResponse) {
      //   switch (notificationResponse.notificationResponseType) {
      //     case NotificationResponseType.selectedNotification:
      //       selectNotificationStream.add(notificationResponse.payload);
      //       break;
      //     case NotificationResponseType.selectedNotificationAction:
      //       if (notificationResponse.actionId == navigationActionId) {
      //         selectNotificationStream.add(notificationResponse.payload);
      //       }
      //       break;
      //   }
      // },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
    // FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    methods();
    listenNotifications();
    update();

    super.onInit();
  }

  listenNotifications() {
    NotificationService().behaviorSubject.stream.listen(onClickedNotification);
  }

  onClickedNotification(String payload) {}

  Future<void> methods() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
            alert: true, badge: true, sound: true);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      print("NEW NOTIFICATION:::$notification");
      if (notification != null && android != null) {
        NotificationService().showLocalNotification(
            id: notification.hashCode,
            title: notification.title.toString(),
            body: notification.body.toString(),
            payload: "new notification");
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('A new onMessageOpenedApp event was published!');
      // Get.toNamed(Routes.EDIT_PROFILE);
    });
  }

  Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    print('Handling a background message');
    RemoteNotification? notification = message.notification;
    NotificationService().showLocalNotification(
        id: notification.hashCode,
        title: notification?.title ?? "",
        body: notification?.body ?? "",
        payload: "new notification");
    print('Handling a background message ${message.messageId}');
  }
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
final StreamController<ReceivedNotification> didReceiveLocalNotificationStream =
    StreamController<ReceivedNotification>.broadcast();
final StreamController<String?> selectNotificationStream =
    StreamController<String?>.broadcast();

class ReceivedNotification {
  ReceivedNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.payload,
  });

  final int id;
  final String? title;
  final String? body;
  final String? payload;
}

@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse notificationResponse) {
  // ignore: avoid_print
  print('notification(${notificationResponse.id}) action tapped: '
      '${notificationResponse.actionId} with'
      ' payload: ${notificationResponse.payload}');
  if (notificationResponse.input?.isNotEmpty ?? false) {
    // ignore: avoid_print
    print(
        'notification action tapped with input: ${notificationResponse.input}');
  }
}
