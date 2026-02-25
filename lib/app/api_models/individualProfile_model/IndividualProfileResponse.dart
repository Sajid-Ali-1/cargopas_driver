class IndividualProfileResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  IndividualProfileResponse({this.success, this.code, this.message, this.body});

  IndividualProfileResponse.fromJson(Map<String, dynamic> json) {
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
  String? profile;
  String? email;
  int? status;
  String? phone;
  String? driving_start_time;
  var driving_status;
  var is_driving_time;
  String? driving_end_time;
  String? password;
  String? country_code;
  String? currency_symbol;
  int? companyId;
  var total_earnings;
  var ratings;
  int? deliveries;
  int? truckId;
  int? otp_verified;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  VehicleInformation? vehicleInformation;
  DriverDetails? driverDetails;

  Body(
      {this.id,
        this.type,
        this.firstName,
        this.lastName,
        this.profile,
        this.email,
        this.status,
        this.ratings,
        this.phone,
        this.driving_status,
        this.is_driving_time,
        this.driving_start_time,
        this.driving_end_time,
        this.password,
        this.country_code,
        this.currency_symbol,
        this.otp_verified,
        this.deliveries,
        this.total_earnings,
        this.companyId,
        this.truckId,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.vehicleInformation,
        this.driverDetails});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profile = json['profile'];
    email = json['email'];
    ratings = json['ratings'];
    status = json['status'];
    driving_status = json['driving_status'];
    driving_end_time = json['driving_end_time'];
    is_driving_time = json['is_driving_time'];
    country_code = json['country_code'];
    currency_symbol = json['currency_symbol'];
    total_earnings = json['total_earnings'];
    driving_start_time = json['driving_start_time'];
    phone = json['phone'];
    password = json['password'];
    otp_verified = json['otp_verified'];
    companyId = json['company_id'];
    deliveries = json['deliveries'];
    truckId = json['truck_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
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
    data['type'] = type;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['profile'] = profile;
    data['driving_status'] = driving_status;
    data['email'] = email;
    data['status'] = status;
    data['ratings'] = ratings;
    data['driving_end_time'] = driving_end_time;
    data['phone'] = phone;
    data['password'] = password;
    data['otp_verified'] = otp_verified;
    data['currency_symbol'] = currency_symbol;
    data['is_driving_time'] = is_driving_time;
    data['deliveries'] = deliveries;
    data['total_earnings'] = total_earnings;
    data['driving_start_time'] = driving_start_time;
    data['company_id'] = companyId;
    data['truck_id'] = truckId;
    data['country_code'] = country_code;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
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
  int? truckUserId;
  String? truckNo;
  String? truckType;
  String? truckLength;
  String? truckWidth;
  String? truckHeight;
  String? truckCapacity;
  int? pricePerMile;
  String? truckMcDot;
  String? truckInsurance;
  String? truckW9Document;
  String? truckNoticeOfAssignment;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  List<TruckImages>? truckImages;

  VehicleInformation(
      {this.id,
        this.truckUserId,
        this.truckNo,
        this.truckType,
        this.truckLength,
        this.truckWidth,
        this.truckHeight,
        this.truckCapacity,
        this.pricePerMile,
        this.truckMcDot,
        this.truckInsurance,
        this.truckW9Document,
        this.truckNoticeOfAssignment,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.truckImages});

  VehicleInformation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckUserId = json['truck_user_id'];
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
    truckNoticeOfAssignment = json['vehicle_inspection_report'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    if (json['truck_images'] != null) {
      truckImages = <TruckImages>[];
      json['truck_images'].forEach((v) {
        truckImages!.add(TruckImages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['truck_user_id'] = truckUserId;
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
    data['vehicle_inspection_report'] = truckNoticeOfAssignment;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    if (truckImages != null) {
      data['truck_images'] = truckImages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TruckImages {
  int? id;
  int? truckId;
  String? truckImage;

  TruckImages({this.id, this.truckId, this.truckImage});

  TruckImages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckId = json['truck_id'];
    truckImage = json['truck_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['truck_id'] = truckId;
    data['truck_image'] = truckImage;
    return data;
  }
}

class DriverDetails {
  int? id;
  int? userId;
  int? is_approved;
  String? driverExperience;
  String? driverDlNumber;
  String? driverDlFrontImage;
  String? driverDlBackImage;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  DriverDetails(
      {this.id,
        this.userId,
        this.driverExperience,
        this.is_approved,
        this.driverDlNumber,
        this.driverDlFrontImage,
        this.driverDlBackImage,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  DriverDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    driverExperience = json['driver_experience'];
    is_approved = json['is_approved'];
    driverDlNumber = json['driver_dl_number'];
    driverDlFrontImage = json['driver_dl_front_image'];
    driverDlBackImage = json['driver_dl_back_image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['is_approved'] = is_approved;
    data['driver_experience'] = driverExperience;
    data['driver_dl_number'] = driverDlNumber;
    data['driver_dl_front_image'] = driverDlFrontImage;
    data['driver_dl_back_image'] = driverDlBackImage;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
