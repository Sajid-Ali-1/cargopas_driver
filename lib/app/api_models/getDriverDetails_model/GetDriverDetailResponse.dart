class GetDriverDetailResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  GetDriverDetailResponse({this.success, this.code, this.message, this.body});

  GetDriverDetailResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    code = json['code'];
    message = json['message'];
    body = json['body'] != null ? Body.fromJson(json['body']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['code'] = code;
    data['message'] = message;
    if (body != null) {
      data['body'] = body!.toJson();
    }
    return data;
  }
}

class Body {
  int? id;
  int? type;
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? country_code;
  String? profile;
  DriverDetails? driverDetails;

  Body(
      {this.id,
        this.type,
        this.firstName,
        this.lastName,
        this.email,
        this.country_code,
        this.phone,
        this.profile,
        this.driverDetails});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    country_code = json['country_code'];
    phone = json['phone'];
    profile = json['profile'];
    driverDetails = json['driver_details'] != null
        ? DriverDetails.fromJson(json['driver_details'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email'] = email;
    data['country_code'] = country_code;
    data['phone'] = phone;
    data['profile'] = profile;
    if (driverDetails != null) {
      data['driver_details'] = driverDetails!.toJson();
    }
    return data;
  }
}

class DriverDetails {
  int? id;
  int? is_approved;
  String? driverExperience;
  String? driverDlNumber;
  String? driverDlFrontImage;
  String? driverDlBackImage;

  DriverDetails(
      {this.id,
        this.driverExperience,
        this.is_approved,
        this.driverDlNumber,
        this.driverDlFrontImage,
        this.driverDlBackImage});

  DriverDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    driverExperience = json['driver_experience'];
    driverDlNumber = json['driver_dl_number'];
    is_approved = json['is_approved'];
    driverDlFrontImage = json['driver_dl_front_image'];
    driverDlBackImage = json['driver_dl_back_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['driver_experience'] = driverExperience;
    data['is_approved'] = is_approved;
    data['driver_dl_number'] = driverDlNumber;
    data['driver_dl_front_image'] = driverDlFrontImage;
    data['driver_dl_back_image'] = driverDlBackImage;
    return data;
  }
}
