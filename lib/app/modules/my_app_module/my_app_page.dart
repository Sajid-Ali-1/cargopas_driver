import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cargopas_driver_v1/app/modules/my_app_module/my_app_controller.dart';
import 'package:sizer/sizer.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_theme.dart';

class MyAppPage extends GetView<MyAppController> {
  const MyAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return GetMaterialApp(
        title: "Cargopas Driver",
        theme: appThemeData,
        initialBinding: BindingsBuilder(() {}),
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        getPages: AppPages.pages,
        builder: (context, widget) {
          return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.0)),
              child: SafeArea(
                child: widget!,
              ));
        },
        initialRoute: Routes.SPLASH_SCREEN,
      );
    });
  }
}
