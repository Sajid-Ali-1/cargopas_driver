class GetDriversResponse {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  GetDriversResponse({this.success, this.code, this.message, this.body});

  GetDriversResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    code = json['code'];
    message = json['message'];
    if (json['body'] != null) {
      body = <Body>[];
      json['body'].forEach((v) {
        body!.add(Body.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['code'] = code;
    data['message'] = message;
    if (body != null) {
      data['body'] = body!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Body {
  int? id;
  String? firstName;
  String? lastName;
  String? profile;
  VehicleInformation? vehicleInformation;
  DriverDetails? driverDetails;

  Body(
      {this.id,
        this.firstName,
        this.lastName,
        this.profile,
        this.vehicleInformation,
        this.driverDetails});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profile = json['profile'];
    vehicleInformation = json['vehicle_information'] != null
        ? VehicleInformation.fromJson(json['vehicle_information'])
        : null;
    driverDetails = json['driver_details'] != null
        ? DriverDetails.fromJson(json['driver_details'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['profile'] = profile;
    if (vehicleInformation != null) {
      data['vehicle_information'] = vehicleInformation!.toJson();
    }
    if (driverDetails != null) {
      data['driver_details'] = driverDetails!.toJson();
    }
    return data;
  }
}

class VehicleInformation {
  int? id;
  String? truckNo;

  VehicleInformation({this.id, this.truckNo});

  VehicleInformation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckNo = json['truck_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['truck_no'] = truckNo;
    return data;
  }
}

class DriverDetails {
  String? driverExperience;
  int? is_approved;

  DriverDetails({this.driverExperience, this.is_approved});

  DriverDetails.fromJson(Map<String, dynamic> json) {
    driverExperience = json['driver_experience'];
    is_approved = json['is_approved'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['driver_experience'] = driverExperience;
    data['is_approved'] = is_approved;
    return data;
  }
}
