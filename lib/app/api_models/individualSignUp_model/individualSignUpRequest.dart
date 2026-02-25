class IndividualSignUpRequest {
  int? type;
  String? email;
  String? password;
  String? phone;
  String? country_code;
  String? firstName;
  String? lastName;
  String? deviceToken;
  String? device_type;
  AddTruck? addTruck;

  IndividualSignUpRequest(
      {this.type,
        this.email,
        this.password,
        this.country_code,
        this.device_type,
        this.phone,
        this.firstName,
        this.deviceToken,
        this.lastName,
        this.addTruck});

  IndividualSignUpRequest.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    email = json['email'];
    password = json['password'];
    country_code = json['country_code'];
    device_type = json['device_type'];
    phone = json['phone'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    deviceToken = json['device_token'];
    addTruck = json['add_truck'] != null
        ? AddTruck.fromJson(json['add_truck'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['email'] = email;
    data['password'] = password;
    data['country_code'] = country_code;
    data['device_type'] = device_type;
    data['phone'] = phone;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['device_token'] = deviceToken;
    if (addTruck != null) {
      data['add_truck'] = addTruck!.toJson();
    }
    return data;
  }
}

class AddTruck {
  String? truckNo;
  String? truckType;
  String? truckLength;
  String? truckWidth;
  String? truckHeight;
  String? truckCapacity;
  String? pricePerMile;
  String? truckMcDot;
  String? truckInsurance;
  String? truckW9Document;
  List<String>? truckImages;
  String? truckNoticeOfAssignment;
  String? driverDlNumber;
  String? driverDlFrontImage;
  String? driverDlBackImage;

  AddTruck(
      {this.truckNo,
        this.truckType,
        this.truckLength,
        this.truckWidth,
        this.truckHeight,
        this.truckCapacity,
        this.pricePerMile,
        this.truckMcDot,
        this.truckInsurance,
        this.truckW9Document,
        this.truckImages,
        this.truckNoticeOfAssignment,
        this.driverDlNumber,
        this.driverDlFrontImage,
        this.driverDlBackImage});

  AddTruck.fromJson(Map<String, dynamic> json) {
    truckNo = json['truck_no'];
    truckType = json['truck_type'];
    truckLength = json['truck_length'];
    truckWidth = json['truck_width'];
    truckHeight = json['truck_height'];
    truckCapacity = json['truck_capacity'];
    pricePerMile = json['price_per_mile'];
    truckMcDot = json['vehicle_registration'];
    truckInsurance = json['git_insurance'];
    truckW9Document = json['proof_of_address'];
    truckImages = json['truckImages'].cast<String>();
    truckNoticeOfAssignment = json['vehicle_inspection_report'];
    driverDlNumber = json['driver_dl_number'];
    driverDlFrontImage = json['driver_dl_front_image'];
    driverDlBackImage = json['driver_dl_back_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['truck_no'] = truckNo;
    data['truck_type'] = truckType;
    data['truck_length'] = truckLength;
    data['truck_width'] = truckWidth;
    data['truck_height'] = truckHeight;
    data['truck_capacity'] = truckCapacity;
    data['price_per_mile'] = pricePerMile;
    data['vehicle_registration'] = truckMcDot;
    data['git_insurance'] = truckInsurance;
    data['proof_of_address'] = truckW9Document;
    data['truckImages'] = truckImages;
    data['vehicle_inspection_report'] = truckNoticeOfAssignment;
    data['driver_dl_number'] = driverDlNumber;
    data['driver_dl_front_image'] = driverDlFrontImage;
    data['driver_dl_back_image'] = driverDlBackImage;
    return data;
  }
}
