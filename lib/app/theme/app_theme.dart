import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final ThemeData appThemeData = ThemeData(
  fontFamily: "Poppins",
  useMaterial3: false,
  primarySwatch: Colors.blue,
  visualDensity: VisualDensity.adaptivePlatformDensity,
  bottomSheetTheme: const BottomSheetThemeData(backgroundColor: Colors.white),
  // Add safe area settings for better Android compatibility
  appBarTheme: const AppBarTheme(
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  ),
  // Ensure scaffold has proper safe area
  scaffoldBackgroundColor: Colors.white,
);
