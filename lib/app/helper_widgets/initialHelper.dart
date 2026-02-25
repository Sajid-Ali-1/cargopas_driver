import 'package:google_maps_flutter/google_maps_flutter.dart';

class InitialTypeHelper {
  static int?
      type; // type 1=company,type 2== individual driver, type 3 == simple user
  static int? userId;
  static double? initialLat;
  static double? initialLng;
  static String? latitude;
  static String? longitude;
  // static String? currency;
  static LatLng? currentPosition;
  static LatLng? newCurrentPosition;
}
