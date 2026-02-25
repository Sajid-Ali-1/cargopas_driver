import 'package:get/get.dart';

class SelectVehicleTypeController extends GetxController {
  List vehicleData = [
    {
      "image": "assets/images/individual_truck.svg",
      "vehicleType": "Owner Driver"
    },
    {"image": "assets/images/company_truck.svg", "vehicleType": "Company"}
  ];

  int currentIndex = -1;
}
