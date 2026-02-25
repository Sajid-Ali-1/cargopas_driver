import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:app_settings/app_settings.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../helper_widgets/initialHelper.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import '../../api_models/GetLoadDetail_model/GetLoadDetailResponse.dart';
import 'web_socket_service.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class TrackLoadScreenController extends GetxController {
  double? latitude;
  double? longitude;
  LatLng? pickupData;
  PolylineResult? result;
  GoogleMapController? controller;
  LatLng? destinationData;
  List<LatLng> polylineCoordinates = [];
  PolylinePoints polylinePoints = PolylinePoints();
  String apiKey = "AIzaSyA9HmMXzvd6kJ1kyRy6omCPoahJ5kB83Wk";
  Uint8List? pickupIcon;
  Uint8List? destinationIcon;
  bool isLoading = false;
  bool isMapLoaded = false;
  LoadDetailResponse loadDetailResponse = LoadDetailResponse();

  @override
  void onInit() async {
    final token = await PreferenceManager.get().getAccessToken();
    loadDetailResponse = Get.arguments;
    getLocation();
    pickupMarker();
    destinationMarker();
    getInitialPolyLines();
    connectToSocket(token);
    update();
    super.onInit();
  }

  @override
  void onClose() {
    disconnectSocket();
    super.onClose();
  }

  void onMapCreated(GoogleMapController controllerParam) {
    controller = controllerParam;
    updatedLocation();
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  void pickupMarker() async {
    pickupIcon = await getBytesFromAsset(
        'assets/images/pickupIcon.png', Platform.isAndroid ? 60 : 60);
  }

  void destinationMarker() async {
    destinationIcon = await getBytesFromAsset(
        'assets/images/destinationIcon.png', Platform.isAndroid ? 60 : 60);
  }

  getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return AppSettings.openAppSettings();
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return AppSettings.openAppSettings();
    }
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    double lat = position.latitude;
    double long = position.longitude;
    LatLng location = LatLng(lat, long);
    InitialTypeHelper.currentPosition = location;
    latitude = position.latitude;
    longitude = position.longitude;
    print('Latitude: $latitude');
    print('Longitude: $longitude');
    print("loctionnnn::${InitialTypeHelper.currentPosition?.longitude}");

    print("loc::${InitialTypeHelper.currentPosition?.longitude}");
    isLoading = false;
    update();
    update();
  }

  void updatedLocation() {
    LatLng nextLocation;

    // Check if the pickup location is set
    if (loadDetailResponse.body?.pickupLat != null &&
        loadDetailResponse.body?.pickupLong != null) {
      print("Moving to pickup location");
      nextLocation = LatLng(
        double.parse(loadDetailResponse.body?.pickupLat ?? ""),
        double.parse(loadDetailResponse.body?.pickupLong ?? ""),
      );
    } else if (loadDetailResponse.body?.dropLat != null &&
        loadDetailResponse.body?.dropLong != null) {
      // If pickup location is not set, move to destination location
      print("Moving to destination location");
      nextLocation = LatLng(
        double.parse(loadDetailResponse.body?.dropLat ?? ""),
        double.parse(loadDetailResponse.body?.dropLong ?? ""),
      );
    } else {
      // If neither pickup nor destination is set, do nothing
      print("No location to move to");
      return;
    }

    // Move the camera to the next location
    if (controller != null) {
      controller!.animateCamera(CameraUpdate.newLatLng(nextLocation));
    } else {
      print("Controller is null");
    }
  }

  Future<void> getInitialPolyLines() async {
    isMapLoaded = true;

    final pickupLat = loadDetailResponse.body?.pickupLat;
    final pickupLong = loadDetailResponse.body?.pickupLong;
    final dropLat = loadDetailResponse.body?.dropLat;
    final dropLong = loadDetailResponse.body?.dropLong;

    if (pickupLat == null ||
        pickupLong == null ||
        dropLat == null ||
        dropLong == null) {
      print("❌ Missing pickup/drop coordinates");
      isMapLoaded = false;
      return;
    }

    final request = PolylineRequest(
      origin: PointLatLng(double.parse(pickupLat), double.parse(pickupLong)),
      destination: PointLatLng(double.parse(dropLat), double.parse(dropLong)),
      mode: TravelMode.driving,
    );

    try {
      result = await polylinePoints.getRouteBetweenCoordinates(
        request: request,
        googleApiKey: apiKey,
      );

      if (result == null || result!.points.isEmpty) {
        print("❌ No polyline points. Error: ${result?.errorMessage}");
      } else {
        polylineCoordinates =
            result!.points.map((p) => LatLng(p.latitude, p.longitude)).toList();
      }
    } catch (e) {
      print("❌ Exception while getting polyline: $e");
    }

    isMapLoaded = false;
    update();
  }

  Marker? driverMarker;
  final SocketService socketService = Get.isRegistered<SocketService>()
      ? Get.find<SocketService>()
      : Get.put(SocketService());

  StreamSubscription<Position>? positionStream;

  void connectToSocket(String token) {
    socketService.connectSocket(token);

    final bookingId = loadDetailResponse.body?.id;
    if (bookingId != null) {
      socketService.subscribeToTrip(bookingId);

      socketService.onTripLocationUpdated((data) {
        final latitude = data['latitude'];
        final longitude = data['longitude'];
        print(
            'Received driver location from server: lat=$latitude, lng=$longitude');

        if (latitude != null && longitude != null) {
          updateDriverMarker(latitude, longitude);
        }
      });

      // Start sharing location to backend
      startSharingLocation(bookingId);
    }
  }

  void startSharingLocation(int bookingId) {
    positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).listen((Position position) {
      final lat = position.latitude;
      final lng = position.longitude;
      final speed = position.speed;

      debugPrint('Sharing driver location: lat=$lat, lng=$lng, speed=$speed');

      socketService.submitDriverLocation(
        bookingId: bookingId,
        latitude: lat,
        longitude: lng,
        speed: speed,
      );

      updateDriverMarker(lat, lng);
    });
  }

  void updateDriverMarker(double lat, double lng) {
    final LatLng driverPosition = LatLng(lat, lng);
    driverMarker = Marker(
      markerId: const MarkerId("driverMarker"),
      position: driverPosition,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      infoWindow: const InfoWindow(title: 'Driver Current Location'),
    );
    update();
    moveToDriverMarker();
  }

  void moveToDriverMarker() {
    if (driverMarker != null && controller != null) {
      controller!.animateCamera(
        CameraUpdate.newLatLng(driverMarker!.position),
      );
      print('📍 Moved camera to driver marker: ${driverMarker!.position}');
    }
  }

  void disconnectSocket() {
    positionStream?.cancel();
    positionStream = null;

    final bookingId = loadDetailResponse.body?.id;
    if (bookingId != null) {
      socketService.unsubscribeFromTrip(bookingId);
    }
    socketService.disconnect();
  }
}
